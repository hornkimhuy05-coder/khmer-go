# KhmerGo Database

MySQL database schema and migration scripts for the KhmerGo travel platform.

## Getting Started

### Prerequisites
- MySQL 8.0+

### Setup

```bash
# Create database and all tables
mysql -u root -p < schema.sql

# Or run migrations in order (note: destinations must be created before bookings)
mysql -u root -p khmergo < migrations/001_create_users_table.sql
mysql -u root -p khmergo < migrations/003_create_destinations_table.sql
mysql -u root -p khmergo < migrations/002_create_bookings_table.sql
mysql -u root -p khmergo < migrations/004_create_reviews_table.sql
mysql -u root -p khmergo < migrations/005_create_payments_table.sql

# Load sample data
mysql -u root -p khmergo < seeds/seed_users.sql
mysql -u root -p khmergo < seeds/seed_destinations.sql
mysql -u root -p khmergo < seeds/seed_bookings.sql
```

## Tables

| Table        | Description                              |
|--------------|------------------------------------------|
| users        | User accounts (travelers and admins)     |
| destinations | Travel destinations in Cambodia          |
| bookings     | User booking records                     |
| reviews      | User reviews for destinations            |
| payments     | Payment records for bookings             |
