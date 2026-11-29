const express = require('express');
const cors = require('cors');
const path = require('path');
const authRoutes = require('./routes/authRoutes');
const employeeRoutes = require('./routes/employeeRoutes');
const healthRoutes = require('./routes/healthRoutes');
const { notFoundHandler, globalErrorHandler } = require('./middleware/errorHandler');
const { requestLogger } = require('./middleware/logger');
const { metricsCollector, getMetricsText } = require('./middleware/metrics');

const app = express();

// Standard middleware
app.use(cors());
app.use(express.json());
app.use(express.urlencoded({ extended: true }));

// Observability: Request Logging (Phase 8: Logging)
app.use(requestLogger);

// Observability: Prometheus Metrics Collection (Phase 7: Monitoring)
app.use(metricsCollector);

// Serve static frontend assets
app.use(express.static(path.join(__dirname, '../public')));

// Prometheus Scrape Endpoint
app.get('/metrics', async (req, res) => {
  try {
    const text = await getMetricsText();
    res.set('Content-Type', 'text/plain; version=0.0.4; charset=utf-8');
    res.send(text);
  } catch (err) {
    res.status(500).send('# Error collecting metrics');
  }
});

// API Routes
app.use('/api', healthRoutes);
app.use('/api/auth', authRoutes);
app.use('/api/employees', employeeRoutes);

// Centralized error handling
app.use(notFoundHandler);
app.use(globalErrorHandler);

module.exports = app;
