from fastapi import FastAPI
from pydantic import BaseModel


app = FastAPI(title="Bilheteira API", version="0.1.0")


class HealthResponse(BaseModel):
    status: str
    message: str


@app.get("/api/health", response_model=HealthResponse)
def health() -> HealthResponse:
    return HealthResponse(status="ok", message="A API Python está a funcionar.")
