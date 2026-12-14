# Lab 04 - Linux, Nginx Website Deployment & Docker
**Student:** Sohail Saghir

```
website/             static site for host Nginx (Tasks 7-9)
nginx/cloudsite.conf Nginx server block (Task 8)
docker-site/         Dockerised Nginx website (Tasks 11-14)
cloudportal/         3-page CloudPortal site + Dockerfile + server block (Task 17)
setup_nginx.sh       installs Nginx and deploys website/ and cloudportal/
run_docker.sh        builds and runs both Docker images
```

## Preview in VS Code
Right-click any `.html` file -> **Open with Live Server**.

## Run on Ubuntu
```bash
bash setup_nginx.sh      # host Nginx on port 80
bash run_docker.sh       # Docker on ports 8080 and 8081
```
On Windows with Docker Desktop you can run the Docker part directly in the VS Code terminal:
```powershell
cd docker-site; docker build -t cloudlab04-nginx .; docker run -d --name cloudlab04-web -p 8080:80 cloudlab04-nginx
```
Then open http://localhost:8080
