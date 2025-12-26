from fastapi import APIRouter

from api.v1.echo.models import EchoRequest, EchoResponse

router = APIRouter()


@router.post("/echo")
async def echo(request: EchoRequest) -> EchoResponse:
    return EchoResponse(result=f"{request.text}-{request.number}")
