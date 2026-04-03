# Makefile for Laravel Docker project (Docker Hub images)

# Compose file path
COMPOSE_FILE=docker-compose.yml

# App container name
APP_CONTAINER=laravel_app_container_dh

# Wait time for MySQL & artisan commands
WAIT=10

# ------------------------
# Docker Compose commands
# ------------------------
up:
	docker compose -f $(COMPOSE_FILE) pull
	docker compose -f $(COMPOSE_FILE) up -d --build

down:
	docker compose -f $(COMPOSE_FILE) down -v

logs:
	docker compose -f $(COMPOSE_FILE) logs -f

# ------------------------
# Artisan / Bash commands
# ------------------------
bash:
	docker exec -it $(APP_CONTAINER) bash

composer:
	docker exec -it $(APP_CONTAINER) bash composer install --no-dev --optimize-autoloader

npm-install:
	docker exec -it $(APP_CONTAINER) bash -c "apt-get update && apt-get install -y nodejs npm && npm install && npm run build"

# env:
# 	docker exec -it $(APP_CONTAINER) cp .env.example .env

# key:
# 	docker exec -it $(APP_CONTAINER) php artisan key:generate

migrate:
	docker exec -it $(APP_CONTAINER) bash -c "sleep $(WAIT) && php artisan migrate"

fresh:
	docker exec -it $(APP_CONTAINER) bash -c "sleep $(WAIT) && php artisan migrate:fresh --seed"

seed-highlight:
	docker exec -it $(APP_CONTAINER) bash -c "sleep $(WAIT) && php artisan db:seed --class=HighlightPostSeeder"

permissions:
	docker exec -it $(APP_CONTAINER) bash chmod -R 777 storage bootstrap/cache

# ------------------------
# Full project setup
# ------------------------
setup: up permissions composer migrate seed-highlight npm-install
	@echo "✅ Laravel Docker project setup completed!"