from fastapi import APIRouter

from api.v1.echo.router import router as echo_router
from api.v1.health.router import router as health_router

router = APIRouter()

router.include_router(health_router, tags=["health"])
router.include_router(echo_router, tags=["echo"])
