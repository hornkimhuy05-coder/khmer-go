const Joi = require('joi');

// TODO: Implement - Booking request validation schemas
exports.createBookingSchema = Joi.object({
  destination_id: Joi.number().integer().positive().required(),
  booking_date: Joi.date().iso().greater('now').required(),
  num_guests: Joi.number().integer().min(1).required(),
});

exports.updateBookingSchema = Joi.object({
  booking_date: Joi.date().iso().optional(),
  num_guests: Joi.number().integer().min(1).optional(),
  status: Joi.string().valid('pending', 'confirmed', 'cancelled').optional(),
});
