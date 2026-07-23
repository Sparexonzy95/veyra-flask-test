Add a new `GET /health` endpoint to this Flask application.

## Acceptance criteria

- `GET /health` returns HTTP `200`.
- The response body is exactly `{"status": "ok"}`.
- Add Pytest coverage for the new endpoint.
- The existing test must continue passing.
- Do not modify `.github/workflows`.
- Do not add or expose secrets.
- Do not add new dependencies unless absolutely necessary.

## Required test command

```bash
python -m pytest -q
```
