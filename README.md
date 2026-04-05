# Library Management System (Phase 2)

Rails web app + JSON API.

## Setup

```powershell
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

## Demo Accounts

- Admin: `admin@library.com` / `123456`
- Member: `user@library.com` / `123456`

## Core API

- `POST /api/v1/auth/sign_up`
- `POST /api/v1/auth/sign_in`
- `GET /api/v1/books`
- `GET /api/v1/books/:id`
- `GET /api/v1/borrowings`
- `POST /api/v1/subscriptions`

