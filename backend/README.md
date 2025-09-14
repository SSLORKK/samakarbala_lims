Backend FastAPI scaffold for lab-lims

Run instructions (PowerShell):

```powershell
cd backend
python -m venv .venv
.\.venv\Scripts\Activate.ps1
pip install -r requirements.txt
uvicorn app.main:app --reload --port 8000
```

API endpoints:
- GET  /samples
- POST /samples
- GET  /samples/{id}
- PUT  /samples/{id}
- DELETE /samples/{id}

Note: This scaffold uses an in-memory store; switch to a persistent DB (SQLModel/SQLite/Postgres) for production.
