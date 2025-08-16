# Use lightweight Python image
FROM python:3.11-slim

# Set working dir
WORKDIR /app

# Install Python dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy app source
COPY app.py .

# App listens on port 5000
EXPOSE 5000

# Run the app
CMD ["python", "app.py"]
