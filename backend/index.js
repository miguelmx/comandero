require('dotenv').config();
const express = require('express');
const bodyParser = require('body-parser');
const mysql = require('mysql2/promise');

const app = express();
app.use(bodyParser.json());

const pool = mysql.createPool({
  host: process.env.DB_HOST || 'mariadb',
  port: process.env.DB_PORT || 3306,
  user: process.env.DB_USER || 'root',
  password: process.env.DB_PASSWORD || 'example',
  database: process.env.DB_NAME || 'comandero',
  waitForConnections: true,
  connectionLimit: 10,
});

app.get('/health', (req, res) => res.json({ status: 'ok' }));

// list users
app.get('/users', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT id, email, name, status, created_at FROM users LIMIT 100');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'db_error' });
  }
});

// list status descriptions
app.get('/status_descriptions', async (req, res) => {
  try {
    const [rows] = await pool.query('SELECT id, `key`, label, description FROM status_descriptions');
    res.json(rows);
  } catch (err) {
    console.error(err);
    res.status(500).json({ error: 'db_error' });
  }
});

// Swagger UI
const swaggerUi = require('swagger-ui-express');
const swaggerDocument = require('./swagger.json');
app.use('/docs', swaggerUi.serve, swaggerUi.setup(swaggerDocument));

const port = process.env.PORT || 3000;
app.listen(port, () => console.log(`Backend started on ${port}`));
