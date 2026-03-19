const pool = require('../config/db');

// TODO: Implement
exports.getDashboardStats = async () => {
  const [[userCount]] = await pool.query('SELECT COUNT(*) as count FROM users');
  const [[bookingCount]] = await pool.query('SELECT COUNT(*) as count FROM bookings');
  return {
    totalUsers: userCount.count,
    totalBookings: bookingCount.count,
  };
};

exports.getAllUsers = async () => {
  const [rows] = await pool.query('SELECT * FROM users');
  return rows;
};

exports.getAllBookings = async () => {
  const [rows] = await pool.query('SELECT * FROM bookings');
  return rows;
};
