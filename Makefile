NAME = inception
COMPOSE = docker compose -f srcs/docker-compose.yml
DATABASE_FILE = /home/ekrause/data/database
WEBSITE_FILE = /home/ekrause/data/website


all: up

build:
	$(COMPOSE) build
up:
	sudo mkdir -p $(DATABASE_FILE)
	sudo mkdir -p $(WEBSITE_FILE)
	$(COMPOSE) up -d
stop:
	$(COMPOSE) stop
clean:
	$(COMPOSE) down
	docker system prune -af
	docker builder prune -f
	docker volume prune -f

fclean: clean
	sudo rm -rf $(DATABASE_FILE)
	sudo rm -rf $(WEBSITE_FILE)
status:
	docker images
	docker ps
	docker volume ls

re:	fclean all

.PHONY:	all build up stop clean fclean status re



