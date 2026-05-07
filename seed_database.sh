#!/bin/bash

rm db.sqlite3
rm -rf ./Animal_Battlerapi/migrations
python3 manage.py migrate
python3 manage.py makemigrations Animal_Battlerapi
python3 manage.py migrate Animal_Battlerapi
python3 manage.py loaddata users
python3 manage.py loaddata tokens

