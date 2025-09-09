# Use official Python image
FROM python:3.11-slim

# Set working directory
WORKDIR /app

# Copy requirements and app source
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY app.py .

# Expose port and start app
ENV PORT 8080
CMD ["python", "app.py"]
