https://www.youtube.com/watch?v=DQdB7wFEygo&t=48s
#### Ubuntu container

`docker pull ubuntu`
`docker run -it ubuntu`
	To test:
		`apt update
		`apt install curl

To make any changes to containers, you cannot be in the container. You have to be on the host machine

To remote into container from windows command line
- `docker exec -it` container_name_or_id `bash`
- `docker exec -it 31b3fa448a55 bash`

To rename docker container
- `docker rename` old_name_or_id `new_name
- `docker rename 31b3fa448a55 my-ubuntu
- `docker ps -a`

#### Kali container
- `docker pull kalilinux/kali-running
- `docker run -t --name` whatever the ID is (check docker desktop) `kalilinux/kali-rolling /bin/bash`
	- Test the image:
		- `apt update
		- `apt install nmap netcat metasploit-framework -y
	- Rename container:
		- `docker rename 69982e051d0d my-kali`
	- `exit
	- Start container again:
		- `docker start -ait my-kali
		- docker ps -a`

#### Wazuh tool Container (security incident and event management tool (SIEM))

- https://documentation.wazuh.com/current/deployment-options/docker/wazuh-container.html
- Go to git terminal
- `git clone https://github.com/wazuh/wazuh-docker.git -b v4.12.0`
- `docker-compose -f generate-indexer-certs.yml run --rm generator
- `docker-compose up -d
- Then go to `https://localhost/` on your web browser and accept the risk
- Username and Password:
	- admin
	- SecretPassword