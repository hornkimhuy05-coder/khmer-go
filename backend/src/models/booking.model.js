// TODO: Implement - Booking model schema definition
const bookingModel = {
  tableName: 'bookings',
  fields: {
    id: 'INT AUTO_INCREMENT PRIMARY KEY',
    user_id: 'INT NOT NULL',
    destination_id: 'INT NOT NULL',
    booking_date: 'DATE NOT NULL',
    num_guests: 'INT NOT NULL',
    status: "ENUM('pending', 'confirmed', 'cancelled') DEFAULT 'pending'",
    total_price: 'DECIMAL(10, 2) NOT NULL',
    created_at: 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP',
    updated_at: 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP',
  },
};

module.exports = bookingModel;
