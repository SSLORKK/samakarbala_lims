from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware
from .routers import samples
from .db import init_db
import asyncio

app = FastAPI(title="lab-lims-backend")

app.add_middleware(
    CORSMiddleware,
    allow_origins=["http://localhost:8000", "http://localhost:3000", "http://127.0.0.1:5500", "http://localhost:8080"],
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.on_event("startup")
async def on_startup():
    # create DB tables
    await init_db()


app.include_router(samples.router, prefix="/samples", tags=["samples"])
