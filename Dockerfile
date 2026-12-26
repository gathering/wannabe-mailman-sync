FROM python:3.15-alpine

ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

WORKDIR /app

# Fixes to Alpine's packages that are newer than the base image.
RUN apk upgrade --no-cache

# pip is only needed for the install, so it is removed after.
COPY requirements.txt ./
RUN pip install --no-cache-dir --root-user-action=ignore -r requirements.txt && \
    pip uninstall --yes --root-user-action=ignore pip

COPY *.py ./

RUN addgroup --system --gid 1001 app-user && \
    adduser --system --uid 1001 --ingroup app-user app-user
USER 1001

CMD ["python", "main.py"]
