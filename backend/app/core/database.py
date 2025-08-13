from sqlalchemy import create_engine
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker
from .config import settings

# Creamos el motor de SQLAlchemy
engine = create_engine(settings.DATABASE_URL)

# Creamos la clase SessionLocal
SessionLocal = sessionmaker(autocommit=False, autoflush=False, bind=engine)

# Creamos la clase Base para los modelos
Base = declarative_base()

# Función para obtener la db
def get_db():
    db = SessionLocal()
    try:
        yield db
    finally:
        db.close()
