const adminRepository = require('../repositories/admin.repository');

// TODO: Implement
exports.getDashboardStats = async () => {
  return adminRepository.getDashboardStats();
};

exports.getUsers = async () => {
  return adminRepository.getAllUsers();
};

exports.getBookings = async () => {
  return adminRepository.getAllBookings();
};
