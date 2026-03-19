const pool = require('../config/db');

// TODO: Implement
exports.findAll = async () => {
  const [rows] = await pool.query('SELECT * FROM users');
  return rows;
};

exports.findById = async (id) => {
  const [rows] = await pool.query('SELECT * FROM users WHERE id = ?', [id]);
  return rows[0];
};

exports.findByEmail = async (email) => {
  const [rows] = await pool.query('SELECT * FROM users WHERE email = ?', [email]);
  return rows[0];
};

exports.create = async (data) => {
  const [result] = await pool.query('INSERT INTO users SET ?', [data]);
  return { id: result.insertId, ...data };
};

exports.update = async (id, data) => {
  await pool.query('UPDATE users SET ? WHERE id = ?', [data, id]);
  return { id, ...data };
};

exports.delete = async (id) => {
  await pool.query('DELETE FROM users WHERE id = ?', [id]);
};
