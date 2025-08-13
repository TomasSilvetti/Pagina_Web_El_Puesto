from sqlalchemy import Column, Integer, String, Float, Boolean, ForeignKey, Enum
from sqlalchemy.orm import relationship
import enum
from ..core.database import Base

class ProductType(str, enum.Enum):
    UNIT = "unit"
    WEIGHT = "weight"

class Product(Base):
    __tablename__ = "products"

    id = Column(Integer, primary_key=True, index=True)
    name = Column(String, index=True)
    description = Column(String)
    price = Column(Float)
    stock = Column(Float)  # Float para permitir decimales en productos por peso
    product_type = Column(Enum(ProductType))
    category_id = Column(Integer, ForeignKey("categories.id"))
    image_url = Column(String)
    is_active = Column(Boolean, default=True)

    # Relaciones
    category = relationship("Category", back_populates="products")
