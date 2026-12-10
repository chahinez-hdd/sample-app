
#!/bin/bash
set -e

# Create the temporary application directory
mkdir -p tempdir/templates
mkdir -p tempdir/static

# Copy the application files
cp sample_app.py tempdir/
cp -r templates/. tempdir/templates/
cp -r static/. tempdir/static/

# Create the Dockerfile
cat > tempdir/Dockerfile <<'EOF'
FROM python:3.12-slim

WORKDIR /home/myapp

RUN pip install --no-cache-dir --progress-bar off flask

COPY ./static /home/myapp/static/
COPY ./templates /home/myapp/templates/
COPY sample_app.py /home/myapp/sample_app.py

EXPOSE 8080

CMD ["python", "/home/myapp/sample_app.py"]
EOF

# Build the Docker image
docker build -t sampleapp tempdir

# Remove the previous container if it exists
docker rm -f samplerunning 2>/dev/null || true

# Run the application
docker run -d \
  -p 5050:8080 \
  --name samplerunning \
  sampleapp

# Display the running container
docker ps
