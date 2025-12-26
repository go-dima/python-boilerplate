from pydantic import BaseModel, Field


class EchoRequest(BaseModel):
    text: str = Field(..., max_length=10)
    number: int


class EchoResponse(BaseModel):
    result: str
