const pool = require('../config/db');

// TODO: Implement
exports.findAll = async () => {
  const [rows] = await pool.query('SELECT * FROM bookings');
  return rows;
};

exports.findById = async (id) => {
  const [rows] = await pool.query('SELECT * FROM bookings WHERE id = ?', [id]);
  return rows[0];
};

exports.create = async (data) => {
  const [result] = await pool.query('INSERT INTO bookings SET ?', [data]);
  return { id: result.insertId, ...data };
};

exports.update = async (id, data) => {
  await pool.query('UPDATE bookings SET ? WHERE id = ?', [data, id]);
  return { id, ...data };
};

exports.delete = async (id) => {
  await pool.query('DELETE FROM bookings WHERE id = ?', [id]);
};
