# Use a lightweight official Python 3.10 base image
FROM python:3.10-slim

#Prevents Python from creating .pyc files and __pycache__ directories inside the container
ENV PYTHONDONTWRITEBYTECODE=1

#Forces Python to send logs directly to stdout and stderr without buffering.
ENV PYTHONUNBUFFERED=1

#Set the working directory inside the container
WORKDIR /app

#Copy the requirements file into the container at /app
COPY requirements.txt /app/

#install python dependencies
RUN pip install --no-cache-dir -r requirements.txt

#copy the entire project source code into the container at /app
COPY . /app/