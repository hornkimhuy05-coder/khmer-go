# KhmerGo Backend

Node.js + Express REST API for the KhmerGo travel platform.

## Tech Stack

- **Runtime**: Node.js 18+
- **Framework**: Express.js
- **Database**: MySQL (via mysql2)
- **Auth**: JWT + bcryptjs
- **Validation**: Joi

## Getting Started

```bash
# Install dependencies
npm install

# Copy environment variables
cp .env.example .env

# Edit .env with your database credentials

# Start development server
npm run dev
```

## Project Structure

```
src/
├── config/       # DB, env, CORS configuration
├── routes/       # Express route definitions
├── controllers/  # Request handlers
├── services/     # Business logic
├── repositories/ # Database queries
├── models/       # Schema definitions
├── middleware/   # Auth, error, validation
├── utils/        # Logger, response helpers, hash
└── validators/   # Joi validation schemas
```

## API Endpoints

| Method | Path               | Description        |
|--------|--------------------|--------------------|
| POST   | /api/auth/register | Register user      |
| POST   | /api/auth/login    | Login user         |
| GET    | /api/users         | Get all users      |
| GET    | /api/bookings      | Get all bookings   |
| POST   | /api/bookings      | Create booking     |
| GET    | /api/admin/dashboard | Dashboard stats  |
