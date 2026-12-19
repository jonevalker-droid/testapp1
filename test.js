const assert = require('assert');
const http = require('http');
const server = require('./server');

server.listen(0, () => {
  const { port } = server.address();
  http.get(`http://localhost:${port}/`, (res) => {
    let body = '';
    res.on('data', (c) => (body += c));
    res.on('end', () => {
      assert.strictEqual(res.statusCode, 200);
      assert.ok(body.includes('<h1>hello</h1>'), 'page should say hello');
      console.log('ok - page says hello');
      server.close();
    });
  });
});
