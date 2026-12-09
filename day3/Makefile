
build: ssh-keys 
	docker build -t  ft_onion .

run:
	docker run --rm --name ft_onion -p 8080:80 ft_onion

down:
	docker stop ft_onion

addr:
	docker exec -it ft_onion cat /var/lib/tor/hidden_service/hostname

ssh-keys:
	test -f ~/.ssh/ft_onion || ssh-keygen -t ed25519 -f ~/.ssh/ft_onion -N ""
	cp ~/.ssh/ft_onion.pub .

.PHONY: build run down addr ssh-keys