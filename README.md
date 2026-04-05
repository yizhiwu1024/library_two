# Library Management System (Phase 2)

Rails web + JSON API project for course Phase 2.

## Tech Stack

- Ruby on Rails 8
- PostgreSQL
- Devise authentication
- Active Storage (local image files)
- Action Mailer (subscription confirmation email)

## Setup

```powershell
bundle install
bin/rails db:create
bin/rails db:migrate
bin/rails db:seed
bin/rails server
```

### SMTP Setup for Subscription Emails

Use your QQ Mail SMTP credentials before starting the server. Recommended port is `465` for SSL; if your account requires STARTTLS, use `587`.

```powershell
$env:SMTP_ADDRESS="smtp.qq.com"
$env:SMTP_PORT="465"
$env:SMTP_DOMAIN="qq.com"
$env:SMTP_USERNAME="your_qq_email@qq.com"
$env:SMTP_PASSWORD="your_qq_smtp_auth_code"
$env:MAIL_FROM="your_qq_email@qq.com"
```

## Test

```powershell
bin/rails test
```

## Demo Accounts

- Admin: `admin@library.com` / `123456`
- Member: `user@library.com` / `123456`

## API Endpoints

- `POST /api/v1/auth/sign_up`
- `POST /api/v1/auth/sign_in`
- `DELETE /api/v1/auth/sign_out`
- `GET /api/v1/books`
- `GET /api/v1/books/:id`
- `GET /api/v1/borrowings`
- `POST /api/v1/books/:book_id/borrowings`
- `PATCH /api/v1/borrowings/:id/renew`
- `PATCH /api/v1/borrowings/:id/return_book`
- `POST /api/v1/subscriptions`

## Bonus Features

- Book cover upload via Active Storage (local storage).
- Subscription confirmation email on `POST /api/v1/subscriptions` via QQ SMTP.
