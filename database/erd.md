# KhmerGo Entity-Relationship Diagram

## Entities and Relationships

### users
- **PK**: id
- Fields: name, email, password_hash, phone, role (user/admin), avatar_url, created_at, updated_at
- Relationships:
  - Has many **bookings** (1:N)
  - Has many **reviews** (1:N)
  - Has many **payments** (1:N)

### destinations
- **PK**: id
- Fields: name, description, location, image_url, price_per_person, category, rating, is_active, created_at, updated_at
- Relationships:
  - Has many **bookings** (1:N)
  - Has many **reviews** (1:N)

### bookings
- **PK**: id
- **FK**: user_id → users(id)
- **FK**: destination_id → destinations(id)
- Fields: booking_date, num_guests, status (pending/confirmed/cancelled), total_price, created_at, updated_at
- Relationships:
  - Belongs to one **user** (N:1)
  - Belongs to one **destination** (N:1)
  - Has one **payment** (1:1)

### reviews
- **PK**: id
- **FK**: user_id → users(id)
- **FK**: destination_id → destinations(id)
- Fields: rating (1-5), comment, created_at
- Relationships:
  - Belongs to one **user** (N:1)
  - Belongs to one **destination** (N:1)

### payments
- **PK**: id
- **FK**: booking_id → bookings(id)
- **FK**: user_id → users(id)
- Fields: amount, payment_method, payment_status (pending/completed/failed), transaction_id, created_at
- Relationships:
  - Belongs to one **booking** (N:1)
  - Belongs to one **user** (N:1)

## ERD Text Diagram

```
users ─────────────────┐
  │ 1                  │ 1
  │                    │
  │ N                  │ N
bookings ──────────── payments
  │ N
  │
  │ 1
destinations
  │ 1
  │
  │ N
reviews ────── users
```

## Relationship Summary

| From        | To           | Type | FK                    |
|-------------|--------------|------|-----------------------|
| users       | bookings     | 1:N  | bookings.user_id      |
| destinations| bookings     | 1:N  | bookings.destination_id |
| bookings    | payments     | 1:1  | payments.booking_id   |
| users       | payments     | 1:N  | payments.user_id      |
| users       | reviews      | 1:N  | reviews.user_id       |
| destinations| reviews      | 1:N  | reviews.destination_id |
