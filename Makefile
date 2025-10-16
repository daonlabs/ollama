.PHONY: up down restart install-model test

env:
	@cp .env.example .env

up:
	docker compose up -d --build
	make -f ollama.mk install-model

down:
	docker compose down

restart: down up

list-models:
	@make -f ollama.mk list-models

install-model:
	@make -f ollama.mk install-model MODEL=$(MODEL)

test:
	@make -f ollama.mk test

model-list:
	@make -f ollama.mk model-list

installable-models:
	@make -f ollama.mk installable-models

show-model-info:
	@make -f ollama.mk show-model-info MODEL=$(MODEL)
