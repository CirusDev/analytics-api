# Build an Analytics API from Scratch
# https://www.youtube.com/watch?v=tiBeLLv5GJo&t=8564s
# 01:31:00

## Docker

- `docker build -t analytics-api -f Dockerfile .`
- `docker run analytics-api`

becomes

- `docker compose up --watch`
- `docker compose down` or `docker compose down -v`
- `docker compose run app /bin/bash` or `docker compose rn app ptython`