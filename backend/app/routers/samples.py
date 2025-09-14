from fastapi import APIRouter, Depends, HTTPException
from typing import List
from sqlmodel import select
from sqlmodel.ext.asyncio.session import AsyncSession
from ..schemas import SampleCreate, Sample
from ..db import get_session, init_db
from ..models import Sample as SampleModel
import json


router = APIRouter()


@router.get("/", response_model=List[Sample])
async def list_samples(session: AsyncSession = Depends(get_session)):
    results = await session.exec(select(SampleModel))
    items = results.all()
    out = []
    for it in items:
        d = it.dict()
        # convert tests string back to dict
        d["tests"] = json.loads(it.tests) if it.tests else None
        out.append(d)
    return out


@router.post("/", response_model=Sample, status_code=201)
async def create_sample(sample: SampleCreate, session: AsyncSession = Depends(get_session)):
    existing = await session.get(SampleModel, sample.id)
    if existing:
        raise HTTPException(status_code=400, detail="Sample with this id already exists")
    obj = SampleModel(**sample.dict())
    # dump tests to json string for storage
    obj.tests = json.dumps(sample.tests) if sample.tests else None
    session.add(obj)
    await session.commit()
    await session.refresh(obj)
    d = obj.dict()
    d["tests"] = json.loads(obj.tests) if obj.tests else None
    return d


@router.get("/{sample_id}", response_model=Sample)
async def get_sample(sample_id: str, session: AsyncSession = Depends(get_session)):
    obj = await session.get(SampleModel, sample_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Not found")
    d = obj.dict()
    d["tests"] = json.loads(obj.tests) if obj.tests else None
    return d


@router.put("/{sample_id}", response_model=Sample)
async def update_sample(sample_id: str, sample: SampleCreate, session: AsyncSession = Depends(get_session)):
    obj = await session.get(SampleModel, sample_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Not found")
    for k, v in sample.dict().items():
        if k == "tests":
            setattr(obj, "tests", json.dumps(v) if v else None)
        else:
            setattr(obj, k, v)
    session.add(obj)
    await session.commit()
    await session.refresh(obj)
    d = obj.dict()
    d["tests"] = json.loads(obj.tests) if obj.tests else None
    return d


@router.delete("/{sample_id}", status_code=204)
async def delete_sample(sample_id: str, session: AsyncSession = Depends(get_session)):
    obj = await session.get(SampleModel, sample_id)
    if not obj:
        raise HTTPException(status_code=404, detail="Not found")
    await session.delete(obj)
    await session.commit()
    return None
