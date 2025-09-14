from typing import Optional, Dict
from sqlmodel import SQLModel, Field
from datetime import datetime


class Sample(SQLModel, table=True):
    id: str = Field(primary_key=True)
    unit_id: Optional[str] = None
    department: Optional[str] = None
    received_date: Optional[datetime] = None
    company: Optional[str] = None
    farm: Optional[str] = None
    cycle: Optional[str] = None
    flock: Optional[str] = None
    source: Optional[str] = None
    house: Optional[str] = None
    age: Optional[str] = None
    sample_type: Optional[str] = None
    extraction: Optional[str] = None
    detection: Optional[str] = None
    technician: Optional[str] = None
    # store tests as JSON text
    tests: Optional[str] = None
