// TODO: Implement - User model schema definition
const userModel = {
  tableName: 'users',
  fields: {
    id: 'INT AUTO_INCREMENT PRIMARY KEY',
    name: 'VARCHAR(255) NOT NULL',
    email: 'VARCHAR(255) NOT NULL UNIQUE',
    password_hash: 'VARCHAR(255) NOT NULL',
    phone: 'VARCHAR(20)',
    role: "ENUM('user', 'admin') DEFAULT 'user'",
    avatar_url: 'VARCHAR(500)',
    created_at: 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP',
    updated_at: 'TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP',
  },
};

module.exports = userModel;
