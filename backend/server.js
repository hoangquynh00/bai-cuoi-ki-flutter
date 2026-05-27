const express = require('express');
const cors = require('cors');
const dotenv = require('dotenv');
const connectDB = require('./src/config/db');

dotenv.config();

const app = express();

app.use(cors());
app.use(express.json());

app.use('/api/auth', require('./src/routes/auth'));
app.use('/api/meals', require('./src/routes/meal'));
app.use('/api/books', require('./src/routes/book'));
app.use('/api/waters', require('./src/routes/water'));
app.use('/api/notes', require('./src/routes/note'));

app.get('/', (req, res) => {
  res.json({
    message: 'HealthyVegan backend is running',
    time: new Date().toISOString(),
  });
});

const PORT = process.env.PORT || 5000;

const startServer = async () => {
  await connectDB();
  app.listen(PORT, () => {
    console.log(`Server running on port ${PORT}`);
  });
};

startServer();