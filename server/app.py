from fastapi import FastAPI

from api.v1.router import router as v1_router
from shared.exceptions import AppException, app_exception_handler

app = FastAPI(title="Python Boilerplate API")

app.add_exception_handler(AppException, app_exception_handler)

app.include_router(v1_router, prefix="/api/v1")
