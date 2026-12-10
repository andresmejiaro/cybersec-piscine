
build:  
	docker build -t  ft_onion .

run:
	docker run --rm --name ft_onion -p 8080:80 ft_onion

down:
	docker stop ft_onion

addr:
	docker exec -it ft_onion cat /var/lib/tor/hidden_service/hostname


.PHONY: build run down addr ssh-keys