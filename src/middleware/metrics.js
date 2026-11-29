/**
 * Prometheus Metrics Exporter (Zero-dependency OpenMetrics / Prometheus exposition format)
 */

const os = require('os');
const db = require('../config/db');

// In-memory metric collectors
const metricsData = {
  httpRequestsTotal: {}, // key: "METHOD /path status" -> count
  httpRequestDurationMs: {}, // key: "METHOD /path" -> total ms & count
  startTime: Date.now(),
};

/**
 * Normalizes route path to avoid cardinality explosion
 */
function normalizeRoute(path) {
  if (!path) return '/';
  const clean = path.split('?')[0];
  // Replace numeric IDs with :id
  return clean.replace(/\/\d+/g, '/:id');
}

/**
 * Middleware to intercept request timings and counts
 */
const metricsCollector = (req, res, next) => {
  const start = process.hrtime();
  res.on('finish', () => {
    const route = normalizeRoute(req.baseUrl + (req.route?.path || req.path));
    const status = res.statusCode;
    const method = req.method;

    // Increment request counter
    const counterKey = `${method}|${route}|${status}`;
    metricsData.httpRequestsTotal[counterKey] = (metricsData.httpRequestsTotal[counterKey] || 0) + 1;

    // Record latency
    const diff = process.hrtime(start);
    const durationSeconds = diff[0] + diff[1] / 1e9;
    const latencyKey = `${method}|${route}`;
    if (!metricsData.httpRequestDurationMs[latencyKey]) {
      metricsData.httpRequestDurationMs[latencyKey] = { sum: 0, count: 0 };
    }
    metricsData.httpRequestDurationMs[latencyKey].sum += durationSeconds;
    metricsData.httpRequestDurationMs[latencyKey].count += 1;
  });
  next();
};

/**
 * Generates Prometheus text/plain exposition format
 */
const getMetricsText = async () => {
  const mem = process.memoryUsage();
  const uptimeSeconds = (Date.now() - metricsData.startTime) / 1000;
  const cpu = process.cpuUsage();

  let employeeCount = 0;
  let userCount = 0;
  try {
    const empRes = await db.query('SELECT COUNT(*) as count FROM employees');
    employeeCount = parseInt(empRes.rows[0]?.count || 0, 10);
    const userRes = await db.query('SELECT COUNT(*) as count FROM users');
    userCount = parseInt(userRes.rows[0]?.count || 0, 10);
  } catch (err) {
    // Database may be temporarily unreachable
  }

  const lines = [
    '# HELP process_uptime_seconds Total application process uptime in seconds.',
    '# TYPE process_uptime_seconds gauge',
    `process_uptime_seconds ${uptimeSeconds.toFixed(2)}`,
    '',
    '# HELP process_resident_memory_bytes Resident memory size in bytes.',
    '# TYPE process_resident_memory_bytes gauge',
    `process_resident_memory_bytes ${mem.rss}`,
    '',
    '# HELP nodejs_heap_size_total_bytes Process heap size in bytes.',
    '# TYPE nodejs_heap_size_total_bytes gauge',
    `nodejs_heap_size_total_bytes ${mem.heapTotal}`,
    '',
    '# HELP nodejs_heap_size_used_bytes Process heap size used in bytes.',
    '# TYPE nodejs_heap_size_used_bytes gauge',
    `nodejs_heap_size_used_bytes ${mem.heapUsed}`,
    '',
    '# HELP process_cpu_user_seconds_total Total user CPU time spent in seconds.',
    '# TYPE process_cpu_user_seconds_total counter',
    `process_cpu_user_seconds_total ${(cpu.user / 1e6).toFixed(3)}`,
    '',
    '# HELP process_cpu_system_seconds_total Total system CPU time spent in seconds.',
    '# TYPE process_cpu_system_seconds_total counter',
    `process_cpu_system_seconds_total ${(cpu.system / 1e6).toFixed(3)}`,
    '',
    '# HELP app_employees_total Total number of employees in database.',
    '# TYPE app_employees_total gauge',
    `app_employees_total ${employeeCount}`,
    '',
    '# HELP app_users_total Total number of registered users.',
    '# TYPE app_users_total gauge',
    `app_users_total ${userCount}`,
    '',
    '# HELP app_system_cpus Total system CPUs available.',
    '# TYPE app_system_cpus gauge',
    `app_system_cpus ${os.cpus().length}`,
    '',
    '# HELP app_up Application health status (1 = healthy, 0 = unhealthy).',
    '# TYPE app_up gauge',
    'app_up 1',
    '',
    '# HELP http_requests_total Total number of HTTP requests handled.',
    '# TYPE http_requests_total counter',
  ];

  for (const [key, val] of Object.entries(metricsData.httpRequestsTotal)) {
    const [method, route, status] = key.split('|');
    lines.push(`http_requests_total{method="${method}",route="${route}",status="${status}"} ${val}`);
  }

  lines.push('');
  lines.push('# HELP http_request_duration_seconds Latency of HTTP requests in seconds.');
  lines.push('# TYPE http_request_duration_seconds summary');
  for (const [key, data] of Object.entries(metricsData.httpRequestDurationMs)) {
    const [method, route] = key.split('|');
    lines.push(`http_request_duration_seconds_sum{method="${method}",route="${route}"} ${data.sum.toFixed(4)}`);
    lines.push(`http_request_duration_seconds_count{method="${method}",route="${route}"} ${data.count}`);
  }

  return lines.join('\n') + '\n';
};

module.exports = {
  metricsCollector,
  getMetricsText,
};
