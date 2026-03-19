const userRepository = require('../repositories/user.repository');
const { hashPassword, comparePassword } = require('../utils/hash');
const jwt = require('jsonwebtoken');
const { JWT_SECRET } = require('../config/env');

// TODO: Implement
exports.register = async (data) => {
  // TODO: Validate, hash password, save user
  const hashedPassword = await hashPassword(data.password);
  const user = await userRepository.create({ ...data, password_hash: hashedPassword });
  return user;
};

exports.login = async ({ email, password }) => {
  // TODO: Find user, compare password, generate token
  const user = await userRepository.findByEmail(email);
  if (!user) throw new Error('Invalid credentials');
  const isValid = await comparePassword(password, user.password_hash);
  if (!isValid) throw new Error('Invalid credentials');
  const token = jwt.sign({ id: user.id, role: user.role }, JWT_SECRET, { expiresIn: '7d' });
  return { token, user };
};
