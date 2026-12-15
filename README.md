# Wonderful API

A simple reading list API built with Elixir and Phoenix.

## Setup

```bash
mix deps.get
mix ecto.setup
mix phx.server
```

The API runs at http://localhost:4000.

Run the tests with:

```bash
mix test
```

## Authentication

Reading endpoints are public. Creating, updating and deleting books require a token in the `Authorization` header:

```
Authorization: Bearer <token>
```

In development the token is `dev-secret-token`. In production it comes from the `API_TOKEN` environment variable.

## Endpoints

| Method | Path | Auth | Description |
|--------|------|------|-------------|
| GET | /api/health | no | Health check |
| GET | /api/books | no | List books |
| GET | /api/books/:id | no | Show a book |
| POST | /api/books | yes | Create a book |
| PATCH | /api/books/:id | yes | Update a book |
| DELETE | /api/books/:id | yes | Delete a book |

### Listing books

Query params:

- `status`: `to_read`, `reading` or `read`
- `page`: page number (default `1`)
- `per_page`: items per page (default `20`, max `100`)

```bash
curl "http://localhost:4000/api/books?status=reading&page=1&per_page=10"
```

### Creating a book

```bash
curl -X POST http://localhost:4000/api/books \
  -H "Authorization: Bearer dev-secret-token" \
  -H "Content-Type: application/json" \
  -d '{"book": {"title": "Emma", "author": "Jane Austen"}}'
```

### Responses

| Status | Meaning |
|--------|---------|
| 200 | Success |
| 201 | Book created |
| 204 | Book deleted |
| 401 | Missing or invalid token |
| 404 | Book not found |
| 422 | Validation errors |
