APP_NAME=next-dev
PORT=3000

.PHONY: build run

build:
	docker build -t $(APP_NAME) -f Dockerfile.dev .

run:
	docker run --rm -it \
		-v $(PWD):/app \
		-w /app \
		-p $(PORT):3000 \
		$(APP_NAME)
