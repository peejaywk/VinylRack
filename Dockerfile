FROM python:3.9-slim

# Ensure logs show in docker logs as soon as they happen
ENV PYTHONDONTWRITEBYTECODE=1 PYTHONUNBUFFERED=1
WORKDIR /app

COPY requirements.txt .
RUN pip install --no-cache-dir 'setuptools<70' \
 && pip install --no-cache-dir -r requirements.txt

COPY . .
RUN SECRET_KEY=build-only-not-a-secret python manage.py collectstatic --noinput
RUN useradd --uid 1000 --no-create-home app
USER app

EXPOSE 8000
CMD ["gunicorn", "vinylrack.wsgi:application", "--bind", "0.0.0.0:8000"]
