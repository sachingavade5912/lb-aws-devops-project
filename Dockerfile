# Using python:3.12-slim as the base image
FROM python:3.12-slim

# Setting the working directory for our app
WORKDIR /app

# Copy requirements.txt
COPY requirements.txt .

# Installing the dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Copy all the files
COPY . .

# Expose port 5000 on which the app will run
EXPOSE 5000

# Run the app
CMD ["python", "main.py"]