Required environment variables:
POSTGRES_PASSWORD

Run postgres:
docker compose up -d

Test postgres:
psql -U postgres -p 5432 -h 127.0.0.1

Remove postgres:
docker compose down

Create a user:
User.create!(first_name: 'Joe', email_address: 'joe@example.com', password: 'password')
