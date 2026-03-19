const app = require('./app');
const { PORT } = require('./config/env');

const port = PORT || 3000;

app.listen(port, () => {
  console.log(`KhmerGo server running on port ${port}`);
});
