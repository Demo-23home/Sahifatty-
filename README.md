# Sahifatty - Project Base API

A Django REST Framework-based kickstart project designed for rapid API development with user authentication, profiles management, and JWT-based security. This is a reusable project template to save time and ensure consistency across projects.

**Version:** 1.0.0  
**Last Updated:** June 2026  
**Python Version:** 3.12  
**License:** MIT

---

## Table of Contents

- [Overview](#overview)
- [Project Structure](#project-structure)
- [Tech Stack](#tech-stack)
- [Installation & Setup](#installation--setup)
- [API Documentation](#api-documentation)
- [Database Models](#database-models)
- [Configuration](#configuration)
- [Development](#development)
- [Deployment](#deployment)

---

## Overview

**Sahifatty** is a production-ready Django API template that provides:

- ✅ Custom User model with email-based authentication
- ✅ JWT token-based authentication with cookie support
- ✅ Social authentication integration (OAuth providers)
- ✅ User profiles with gender and birth date tracking
- ✅ RESTful API endpoints with pagination and filtering
- ✅ Admin panel with full management capabilities
- ✅ Swagger/ReDoc API documentation
- ✅ PostgreSQL database integration
- ✅ Environment-based configuration (local, production)

---

## Project Structure

```
Sahifatty-/
├── config/                      # Django configuration
│   ├── settings/
│   │   ├── base.py             # Base settings (shared)
│   │   ├── local.py            # Local development settings
│   │   └── production.py        # Production settings
│   ├── urls.py                 # URL routing
│   ├── wsgi.py                 # WSGI application
│   └── asgi.py                 # ASGI application
│
├── core_apps/                   # Main application modules
│   ├── users/                  # User management & authentication
│   │   ├── models.py           # Custom User model (email-based)
│   │   ├── views.py            # Authentication views & JWT handlers
│   │   ├── serializers.py      # User serializers
│   │   ├── urls.py             # Auth endpoints
│   │   ├── managers.py         # Custom user manager
│   │   └── forms.py            # Django forms
│   │
│   ├── profiles/               # User profiles
│   │   ├── models.py           # Profile model (gender, birth date)
│   │   ├── views.py            # Profile API views
│   │   ├── serializers.py      # Profile serializers
│   │   ├── urls.py             # Profile endpoints
│   │   ├── signals.py          # Django signals
│   │   └── pipeline.py         # Social auth pipeline
│   │
│   └── common/                 # Shared utilities
│       ├── models.py           # Base models (TimeStampedModel)
│       ├── renderers.py        # Custom JSON renderers
│       └── utilities.py        # Helper functions
│
├── requirements/               # Dependencies
│   ├── base.txt               # Core dependencies
│   ├── local.txt              # Local development dependencies
│   └── production.txt         # Production dependencies
│
├── .envs/                      # Environment configuration
│   └── .env.local             # Local environment variables (gitignored)
│
├── Pipfile                     # Pipenv dependencies
├── Pipfile.lock               # Locked dependency versions
├── manage.py                  # Django management script
├── Makefile                   # Common commands
└── .gitignore                # Git ignore rules
```

---

## Tech Stack

### Backend Framework
- **Django** 4.2.11 - Web framework
- **Django REST Framework** 3.15.0 - API framework
- **Python** 3.12 - Programming language

### Authentication & Security
- **djangorestframework-simplejwt** - JWT tokens (via Djoser)
- **Djoser** 2.2.2 - User authentication endpoints
- **django-social-auth** - OAuth social authentication
- **argon2-cffi** 23.1.0 - Password hashing
- **python-dotenv** 1.0.1 - Environment variables

### Database & ORM
- **PostgreSQL** - Database (psycopg2-binary 2.9.9)
- **Django ORM** - Object-relational mapping

### API Features
- **drf-yasg** 1.21.15 - Swagger/OpenAPI documentation
- **django-filter** 24.1 - API filtering
- **django-extensions** - Management command extensions

### Data & Validation
- **django-autoslug** 1.9.9 - Auto-generating slugs
- **django-countries** 7.5.1 - Country field choices
- **django-phonenumber-field** 7.3.0 - Phone number validation
- **phonenumbers** 8.13.32 - Phone number formatting
- **django-taggit** 5.0.1 - Tagging system
- **Pillow** 10.2.0 - Image processing

### Development Tools
- **Django Extensions** - Enhanced management commands
- **IPython** - Interactive Python shell
- **debugpy** - Python debugging
- **watchfiles** 0.21.0 - File watching
- **black** 24.3.0 - Code formatting
- **colorlog** - Colored logging

### Deployment
- **WSGI** - Production web server interface
- **ASGI** - Async web server interface

---

## Installation & Setup

### Prerequisites
- Python 3.12
- PostgreSQL 12+
- Pipenv or pip

### 1. Clone the Repository

```bash
git clone <repository-url>
cd Sahifatty-
```

### 2. Install Dependencies

Using Pipenv (recommended):
```bash
pipenv install
pipenv shell
```

Or using pip:
```bash
pip install -r requirements/local.txt
```

### 3. Environment Configuration

Create `.envs/.env.local` file:

```env
# Database
POSTGRES_DB=sahifatty_db
POSTGRES_USER=postgres
POSTGRES_PASSWORD=your_password
POSTGRES_HOST=localhost
POSTGRES_PORT=5432

# Django
DEBUG=True
SECRET_KEY=your-secret-key-here
ALLOWED_HOSTS=localhost,127.0.0.1

# JWT Settings
SIMPLE_JWT_ACCESS_TOKEN_LIFETIME=5m
SIMPLE_JWT_REFRESH_TOKEN_LIFETIME=1d

# Cookies
COOKIE_SECURE=False
COOKIE_HTTPONLY=True
COOKIE_SAMESITE=Lax
COOKIE_PATH=/

# Social Auth (Optional)
SOCIAL_AUTH_GOOGLE_OAUTH2_KEY=your_google_key
SOCIAL_AUTH_GOOGLE_OAUTH2_SECRET=your_google_secret
```

### 4. Run Migrations

```bash
make migrate
```

Or manually:
```bash
python manage.py migrate
```

### 5. Create Superuser

```bash
make superuser
```

Or:
```bash
python manage.py createsuperuser
```

### 6. Run Development Server

```bash
make run
```

Server will be available at: `http://localhost:8000`

---

## API Documentation

### Base URL
```
http://localhost:8000/api/v1/
```

### Interactive Documentation
- **ReDoc**: `http://localhost:8000/redoc/`
- **Swagger**: Available in admin panel

---

### Authentication Endpoints

#### 1. User Registration
```http
POST /api/v1/auth/users/
```
**Request:**
```json
{
  "email": "user@example.com",
  "password": "securepassword123",
  "first_name": "John",
  "last_name": "Doe"
}
```
**Response:** `201 Created`
```json
{
  "id": "uuid-string",
  "email": "user@example.com",
  "first_name": "John",
  "last_name": "Doe"
}
```

#### 2. Login (Token Obtain)
```http
POST /api/v1/auth/login/
```
**Request:**
```json
{
  "email": "user@example.com",
  "password": "securepassword123"
}
```
**Response:** `200 OK`
```json
{
  "message": "Logged in Successfully"
}
```
**Cookies Set:**
- `access` - JWT access token (5 minutes)
- `refresh` - JWT refresh token (1 day)
- `logged_in` - Boolean flag

#### 3. Token Refresh
```http
POST /api/v1/auth/refresh/
```
**Cookies Required:** `refresh` token
**Response:** `200 OK`
```json
{
  "message": "Token Refreshed Successfully"
}
```

#### 4. Logout
```http
POST /api/v1/auth/logout/
```
**Cookies Cleared:**
- `access`
- `refresh`
- `logged_in`

**Response:** `204 No Content`

#### 5. Social Authentication (OAuth)
```http
POST /api/v1/auth/o/{provider}/
```
**Supported Providers:** Google, GitHub, Facebook, etc.
**Request:**
```json
{
  "access_token": "provider_access_token"
}
```

---

### Profile Endpoints

#### 1. List All Profiles
```http
GET /api/v1/profiles/all/
```
**Query Parameters:**
- `page` - Page number (default: 1)
- `page_size` - Items per page (default: 9, max: 100)
- `search` - Search by first_name, last_name, or username
- `gender` - Filter by gender (male/female)

**Response:** `200 OK`
```json
{
  "count": 42,
  "next": "http://localhost:8000/api/v1/profiles/all/?page=2",
  "previous": null,
  "results": [
    {
      "id": "uuid-string",
      "user": {
        "id": "uuid-string",
        "email": "user@example.com",
        "first_name": "John",
        "last_name": "Doe"
      },
      "gender": "male",
      "birth_date": "1990-01-15",
      "created_at": "2026-06-11T10:30:00Z",
      "updated_at": "2026-06-11T10:30:00Z"
    }
  ]
}
```

#### 2. Get Own Profile
```http
GET /api/v1/profiles/user/my-profile/
```
**Authentication:** Required (JWT)
**Response:** `200 OK`
```json
{
  "id": "uuid-string",
  "user": {
    "id": "uuid-string",
    "email": "user@example.com",
    "first_name": "John",
    "last_name": "Doe"
  },
  "gender": "male",
  "birth_date": "1990-01-15",
  "created_at": "2026-06-11T10:30:00Z",
  "updated_at": "2026-06-11T10:30:00Z"
}
```

#### 3. Update Own Profile
```http
PATCH /api/v1/profiles/user/update/
```
**Authentication:** Required (JWT)
**Request:**
```json
{
  "gender": "female",
  "birth_date": "1992-05-20"
}
```
**Response:** `200 OK`
```json
{
  "id": "uuid-string",
  "gender": "female",
  "birth_date": "1992-05-20",
  "created_at": "2026-06-11T10:30:00Z",
  "updated_at": "2026-06-11T11:45:00Z"
}
```

---

### Status Codes

| Code | Meaning |
|------|---------|
| 200 | OK - Request successful |
| 201 | Created - Resource created |
| 204 | No Content - Request successful, no data |
| 400 | Bad Request - Invalid input |
| 401 | Unauthorized - Missing/invalid authentication |
| 403 | Forbidden - Insufficient permissions |
| 404 | Not Found - Resource doesn't exist |
| 500 | Server Error - Internal error |

---

## Database Models

### User Model
```python
class User(AbstractUser):
    pkid = BigAutoField (Primary Key)
    id = UUIDField (Unique identifier)
    email = EmailField (Unique, used as USERNAME_FIELD)
    first_name = CharField (max_length: 50)
    last_name = CharField (max_length: 50)
    username = None (Disabled in favor of email)
    
    Meta:
        ordering = ["-date_joined"]
```

### Profile Model
```python
class Profile(TimeStampedModel):
    user = OneToOneField(User) # Cascade delete
    gender = CharField (Choices: male, female)
    birth_date = DateField (Optional, nullable)
    created_at = DateTimeField (Auto-set)
    updated_at = DateTimeField (Auto-updated)
```

### TimeStampedModel (Base Model)
```python
class TimeStampedModel(models.Model):
    created_at = DateTimeField (Auto-set on creation)
    updated_at = DateTimeField (Auto-update on save)
    
    Meta:
        abstract = True
```

---

## Configuration

### Environment-Based Settings

#### Local Development (`config/settings/local.py`)
- `DEBUG = True`
- Database: PostgreSQL (local)
- Email backend: Console
- CORS enabled for localhost

#### Production (`config/settings/production.py`)
- `DEBUG = False`
- Database: PostgreSQL (remote)
- HTTPS enforced
- Security headers enabled
- Email backend: SMTP

### Key Settings

```python
# Authentication
AUTH_USER_MODEL = "users.User"
AUTHENTICATION_BACKENDS = [
    'social_django.backends.pipeline.auth.SocialAuthenticationBackend',
    'django.contrib.auth.backends.ModelBackend',
]

# REST Framework
REST_FRAMEWORK = {
    'DEFAULT_AUTHENTICATION_CLASSES': [
        'rest_framework_simplejwt.authentication.JWTAuthentication',
    ],
    'DEFAULT_PAGINATION_CLASS': 'rest_framework.pagination.PageNumberPagination',
    'DEFAULT_FILTER_BACKENDS': [
        'django_filters.rest_framework.DjangoFilterBackend',
        'rest_framework.filters.SearchFilter',
    ],
}

# JWT
SIMPLE_JWT = {
    'ACCESS_TOKEN_LIFETIME': timedelta(minutes=5),
    'REFRESH_TOKEN_LIFETIME': timedelta(days=1),
    'ALGORITHM': 'HS256',
}

# Database
DATABASES = {
    'default': {
        'ENGINE': 'django.db.backends.postgresql',
        'NAME': os.getenv('POSTGRES_DB'),
        'USER': os.getenv('POSTGRES_USER'),
        'PASSWORD': os.getenv('POSTGRES_PASSWORD'),
        'HOST': os.getenv('POSTGRES_HOST'),
        'PORT': os.getenv('POSTGRES_PORT'),
    }
}

# Timezone
TIME_ZONE = 'Africa/Cairo'
USE_TZ = True
```

---

## Development

### Common Commands

```bash
# Run development server
make run

# Create migrations
make makemigrations

# Apply migrations
make migrate

# Create superuser
make superuser

# Interactive shell
make shell

# Generate secure token
make generate_token

# Format code with black
black .

# Run tests (add as needed)
python manage.py test
```

### Project Structure Notes

1. **Custom User Model**: Uses email as primary authentication field instead of username
2. **JWT with Cookies**: Tokens stored in HTTP-only, Secure cookies for XSS protection
3. **Pagination**: Default page size of 9 items, configurable up to 100
4. **Filtering**: Combined search and filter backends on list endpoints
5. **Signals**: Auto-create Profile when User is created
6. **Social Auth**: Extensible pipeline for OAuth provider integration

### File Organization Best Practices

- `models.py` - Database schema
- `serializers.py` - DRF serializers (validation & representation)
- `views.py` - API views & business logic
- `urls.py` - Endpoint routing
- `managers.py` - Custom query managers
- `signals.py` - Django signals for side effects
- `pipeline.py` - Social auth customization

---

## Deployment

### Prerequisites
- PostgreSQL database hosted/accessible
- Environment variables configured
- Static files collected

### Deployment Steps

```bash
# 1. Install dependencies
pipenv install --deploy

# 2. Set environment to production
export DJANGO_SETTINGS_MODULE=config.settings.production

# 3. Run migrations
python manage.py migrate

# 4. Collect static files
make collectstatic

# 5. Start WSGI server (using gunicorn, uWSGI, etc.)
gunicorn config.wsgi:application --bind 0.0.0.0:8000
```

### Production Checklist

- [ ] Set `DEBUG = False`
- [ ] Update `SECRET_KEY` with unique value
- [ ] Configure `ALLOWED_HOSTS`
- [ ] Enable HTTPS with `SECURE_SSL_REDIRECT = True`
- [ ] Set `SESSION_COOKIE_SECURE = True`
- [ ] Set `CSRF_COOKIE_SECURE = True`
- [ ] Configure database backups
- [ ] Set up error monitoring (Sentry, etc.)
- [ ] Enable rate limiting on API endpoints
- [ ] Configure CORS for allowed origins
- [ ] Set up email backend for notifications

---

## Version History

| Version | Date | Changes |
|---------|------|---------|
| 1.0.0 | June 2026 | Initial release with user auth, profiles, and JWT |

---

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit changes (`git commit -m 'Add AmazingFeature'`)
4. Push to branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

---

## Contact

**Project Maintainer:** zeyadslama23@gmail.com  
**License:** MIT License

---

## Support & Resources

- **Documentation**: See `/redoc/` for interactive API docs
- **Admin Panel**: `http://localhost:8000/admin/`
- **GitHub**: [Project Repository]
- **Issues**: Report bugs on GitHub Issues

---

**Happy coding! 🚀**
