FROM python:3.11-slim
ARG DEBIAN_FRONTEND=noninteractive

# Set the working directory
WORKDIR /app

# Copy all files from your repo into the container
COPY . .

# Install dependencies
RUN pip install --no-cache-dir -r requirements.txt

# Run the maze (Ensure this matches your main file name!)
CMD ["python", "cloud_test.py"]