run:
	pipenv run python manage.py runserver

makemigrations:
	pipenv run python manage.py makemigrations

migrate:
	pipenv run python manage.py migrate

collectstatic:
	pipenv run python manage.py collectstatic --no-input --clear

superuser:
	pipenv run python manage.py createsuperuser

shell:
	pipenv run python manage.py shell_plus

generate_token:
	python -c "import secrets; print(secrets.token_urlsafe(38))"
