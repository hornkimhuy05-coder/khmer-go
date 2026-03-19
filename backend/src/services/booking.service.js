const bookingRepository = require('../repositories/booking.repository');

// TODO: Implement
exports.createBooking = async (data) => {
  return bookingRepository.create(data);
};

exports.getAllBookings = async () => {
  return bookingRepository.findAll();
};

exports.getBookingById = async (id) => {
  return bookingRepository.findById(id);
};

exports.updateBooking = async (id, data) => {
  return bookingRepository.update(id, data);
};

exports.deleteBooking = async (id) => {
  return bookingRepository.delete(id);
};
