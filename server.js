const http = require('http');

const PORT = process.env.PORT || 3000;

const server = http.createServer((req, res) => {
  res.writeHead(200, { 'Content-Type': 'text/html; charset=utf-8' });
  res.end('<!DOCTYPE html><html><head><title>hello</title></head><body><h1>hello</h1></body></html>');
});

if (require.main === module) {
  server.listen(PORT, () => console.log(`Listening on http://localhost:${PORT}`));
}

module.exports = server;
