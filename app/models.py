from sqlalchemy import Column, Integer, String, Boolean, Date
from .database import Base

class Task(Base):
    __tablename__ = "tasks"
    id = Column(Integer, primary_key=True, index=True)
    game_name = Column(String)
    task_name = Column(String)
    reset_hour = Column(Integer)
    is_done = Column(Boolean, default=False)
    last_updated = Column(Date)