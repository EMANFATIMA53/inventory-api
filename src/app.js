const express = require('express');
const { calculateRemainingStock } = require('./stock');

const app = express();
app.use(express.json());

// [HEALTH ENDPOINT]
app.get('/health', (req, res) => {
  res.status(200).json({ status: 'ok', message: 'Inventory API is running' });
});

// [STOCK ENDPOINT]
app.post('/stock', (req, res) => {
  const { quantity, sold } = req.body ?? {};
  try {
    const remaining = calculateRemainingStock(quantity, sold);
    res.status(200).json({ quantity, sold, remaining });
  } catch (error) {
    if (error instanceof RangeError) {
      return res.status(400).json({ error: error.message });
    }
    throw error;
  }
});

// [ERROR HANDLER] Malformed JSON also returns HTTP 400.
app.use((err, req, res, next) => {
  if (err.type === 'entity.parse.failed') {
    return res.status(400).json({ error: 'request body must be valid JSON' });
  }
  next(err);
});

module.exports = app;
