Environment variables:
POSTGRES_PASSWORD

Run postgres:
docker compose up -d

Test postgres:
psql -U postgres -p 5432 -h 127.0.0.1

Remove postgres:
docker compose down
