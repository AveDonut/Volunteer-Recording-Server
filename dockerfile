FROM python:3.13-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app

# Copy the project files so setuptools can read the package version
# and install the application.
COPY . .
RUN pip install --no-cache-dir .

# Run as a non-root user.
RUN useradd --create-home appuser
USER appuser

EXPOSE 3004
CMD ["volunteer_recording_server"]
