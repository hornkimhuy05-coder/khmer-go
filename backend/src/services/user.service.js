const userRepository = require('../repositories/user.repository');

// TODO: Implement
exports.getAllUsers = async () => {
  return userRepository.findAll();
};

exports.getUserById = async (id) => {
  return userRepository.findById(id);
};

exports.updateUser = async (id, data) => {
  return userRepository.update(id, data);
};

exports.deleteUser = async (id) => {
  return userRepository.delete(id);
};
