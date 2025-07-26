
`sudo apt update
`sudo apt upgrade -y

`sudo apt install -y \
	`ca-certificate \
	`curl \
	`gnupg \
	`lsb-release`

`echo \
	`"deb [arch=$(dpkg --print-architecture) \
	`signed-by=/etc/apt/keyrings/docker.gpg] \
	`https://download.docker.com/linux/ubuntu \
	`$(lsb_release -cs) stable" | \
	`sudo tee /etc/apt/sources.list.d/docker.list > /dev/null`

`sudo apt update
`sudo apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

`docker --version`


`docker ps
`sudo usermod -aG docker $USER`
`groups
`newgrp docker`
`docker ps`
``