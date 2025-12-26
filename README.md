# Python Boilerplate

FastAPI boilerplate with Pydantic modeling and DevContainer support.

## Project Structure

```
python-boilerplate/
├── .devcontainer/          # DevContainer configuration
├── api/v1/                 # API endpoints
│   ├── health/             # Health check endpoint
│   └── echo/               # Echo endpoint
├── server/                 # FastAPI app setup
└── shared/                 # Shared models and exceptions
```

## Getting Started

### Using DevContainer (Recommended)

1. Open in VS Code
2. Click "Reopen in Container" when prompted
3. Run the server:
   ```bash
   python -m server.main
   ```

### Local Development

```bash
# Install dependencies
uv sync

# Run the server
uv run python -m server.main
```

### Docker

```bash
# Build production image
docker build --target app -t python-boilerplate .

# Run container
docker run -p 8000:8000 python-boilerplate

# Run tests
docker build --target tester -t python-boilerplate-test .
```

## API Endpoints

| Method | Path | Description |
|--------|------|-------------|
| GET | `/api/v1/health` | Health check - returns `{"status": "ok"}` |
| POST | `/api/v1/echo` | Echo service - accepts `{text, number}` |

### Echo Endpoint

**Request:**
```json
{
  "text": "hello",
  "number": 42
}
```

**Response:**
```json
{
  "result": "hello-42"
}
```

**Validation:** `text` must be 10 characters or less (returns HTTP 422 if exceeded).

## Documentation

Once running, access the API docs at:
- Swagger UI: http://localhost:8000/docs
- ReDoc: http://localhost:8000/redoc
