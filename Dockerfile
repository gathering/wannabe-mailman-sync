FROM python:3.15-alpine

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

COPY *.py ./

RUN addgroup --system --gid 1001 app-user && \
    adduser --system --uid 1001 --ingroup app-user app-user
USER 1001

CMD ["python", "main.py"]
