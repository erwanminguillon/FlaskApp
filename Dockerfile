FROM python:3.12-slim

WORKDIR /app

# Install the Flask dependencies
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# Copy the application code into the container
COPY . .

# Port on which the Flask application listens
EXPOSE 5000

# Run the Flask application
CMD ["python", "app.py"]
