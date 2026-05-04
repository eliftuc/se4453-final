#!/bin/bash
service ssh start
exec gunicorn --bind=0.0.0.0:5000 --timeout 600 app:app
