from pydantic_settings import BaseSettings
from typing import Optional

class Settings(BaseSettings):
    # Database settings
    DATABASE_URL: str = "postgresql://user:password@localhost:5432/elpuesto"
    
    # API Settings
    API_V1_STR: str = "/api/v1"
    PROJECT_NAME: str = "El Puesto API"
    
    # Security
    SECRET_KEY: str = "your-secret-key-here"  # Cambiar en producción
    ACCESS_TOKEN_EXPIRE_MINUTES: int = 60 * 24 * 8  # 8 días
    
    class Config:
        case_sensitive = True
        env_file = ".env"

settings = Settings()
