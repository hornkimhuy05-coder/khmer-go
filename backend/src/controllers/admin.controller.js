const adminService = require('../services/admin.service');

// TODO: Implement
exports.getDashboardStats = async (req, res, next) => {
  try {
    const stats = await adminService.getDashboardStats();
    res.status(200).json(stats);
  } catch (error) {
    next(error);
  }
};

exports.getUsers = async (req, res, next) => {
  try {
    const users = await adminService.getUsers();
    res.status(200).json(users);
  } catch (error) {
    next(error);
  }
};

exports.getBookings = async (req, res, next) => {
  try {
    const bookings = await adminService.getBookings();
    res.status(200).json(bookings);
  } catch (error) {
    next(error);
  }
};
