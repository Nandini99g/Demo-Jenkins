# Use official Python base image
FROM python:3.12.2-slim

# Set working directory inside container
WORKDIR /app

# Copy requirements first (if you have requirements.txt)
COPY requirements.txt .

# Install dependencies (skip this if you don’t have any)
RUN pip install --no-cache-dir -r requirements.txt

# Copy your application code
COPY . .

# Run your Python script
CMD ["python", "demo.py"]
