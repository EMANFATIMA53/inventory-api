const app = require('./app');

const PORT = 3000;

const server = app.listen(PORT, () => {
  console.log(`Inventory API listening on port ${PORT}`);
});

// [GRACEFUL SHUTDOWN] Lets "docker stop" finish immediately.
process.on('SIGTERM', () => server.close(() => process.exit(0)));
