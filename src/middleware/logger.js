/**
 * Structured JSON Logger for Centralized Logging (ELK / Fluentd)
 */

function formatLog(level, message, meta = {}) {
  return JSON.stringify({
    timestamp: new Date().toISOString(),
    level,
    message,
    service: 'employee-management-app',
    environment: process.env.NODE_ENV || 'production',
    ...meta,
  });
}

const logger = {
  info: (msg, meta) => console.log(formatLog('info', msg, meta)),
  warn: (msg, meta) => console.warn(formatLog('warn', msg, meta)),
  error: (msg, meta) => console.error(formatLog('error', msg, meta)),
  debug: (msg, meta) => {
    if (process.env.NODE_ENV !== 'production') {
      console.log(formatLog('debug', msg, meta));
    }
  },
};

const requestLogger = (req, res, next) => {
  const start = Date.now();
  res.on('finish', () => {
    const duration = Date.now() - start;
    const logData = {
      method: req.method,
      path: req.originalUrl || req.url,
      statusCode: res.statusCode,
      durationMs: duration,
      ip: req.ip || req.connection.remoteAddress,
      userAgent: req.get('user-agent') || 'unknown',
    };

    if (res.statusCode >= 500) {
      logger.error(`HTTP ${req.method} ${req.url} failed with status ${res.statusCode}`, logData);
    } else if (res.statusCode >= 400) {
      logger.warn(`HTTP ${req.method} ${req.url} client warning ${res.statusCode}`, logData);
    } else {
      logger.info(`HTTP ${req.method} ${req.url} completed`, logData);
    }
  });
  next();
};

module.exports = {
  logger,
  requestLogger,
};
