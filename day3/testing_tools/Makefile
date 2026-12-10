
build:  
	docker rm -f ft_onion_test
	docker build -t  ft_onion_test .

run:
	docker run --rm --name ft_onion_test ft_onion_test

down:
	docker stop ft_onion_test

ssh:
	@read -r -p "Onion address: " addr; \
	docker exec -it ft_onion_test torsocks ssh -p 4242 "onionuser@$$addr"


.PHONY: build run down 
