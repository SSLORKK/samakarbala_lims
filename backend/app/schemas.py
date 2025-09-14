from typing import Optional, Dict
from pydantic import BaseModel
from datetime import datetime


class SampleBase(BaseModel):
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
    tests: Optional[Dict[str, Optional[str]]] = None


class SampleCreate(SampleBase):
    id: str


class Sample(SampleBase):
    id: str

    class Config:
        orm_mode = True
