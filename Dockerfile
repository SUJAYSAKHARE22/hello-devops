# simple lightweight base
FROM python:3.11-slim

# set workdir
WORKDIR /app

# copy requirements and install
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# copy app
COPY app/ ./app

# expose port
EXPOSE 5000

# set env
ENV FLASK_APP=app/app.py

# start the app
CMD ["python", "app/app.py"]
