const express = require('express');
const router = express.Router();
const adminController = require('../controllers/admin.controller');
const authMiddleware = require('../middleware/auth.middleware');

// TODO: Implement - Add admin role check middleware
router.get('/dashboard', authMiddleware, adminController.getDashboardStats);
router.get('/users', authMiddleware, adminController.getUsers);
router.get('/bookings', authMiddleware, adminController.getBookings);

module.exports = router;
