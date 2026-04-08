const { spawn } = require('child_process');
const path = require('path');
const open = require('open');

// Start the Express server
const serverPath = path.join(__dirname, 'server/index.js');
const server = spawn('node', [serverPath], {
  detached: true,
  stdio: 'ignore'
});

server.unref();

console.log('Starting NMCPOS Server...');

// Wait a moment for the server to start, then open the browser
setTimeout(async () => {
  console.log('Opening NMCPOS in your browser...');
  await open('http://localhost:5000');
  process.exit(0);
}, 2000);