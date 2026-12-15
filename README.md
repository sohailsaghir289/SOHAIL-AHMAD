# CI/CD Pipeline: GitHub → Jenkins → SonarQube → Docker

A simple website that is checked by SonarQube and deployed with Docker by Jenkins
every time code is pushed to this repository.

| Server | Role | Port | Instance |
|---|---|---|---|
| Jenkins-Server | Manager: pulls code, runs the job | 8080 | t2.micro |
| SonarQube-Server | Inspector: code quality scan | 9000 | t2.medium |
| Docker-Server | Builder: builds and runs the website | 80 | t2.micro |

## Files
| File | Purpose |
|---|---|
| `index.html`, `style.css` | The website |
| `Dockerfile` | Builds an nginx image with the website |
| `sonar-project.properties` | SonarQube settings (`sonar.projectKey=my-website`) |
| `Jenkinsfile` | Optional pipeline version of the Freestyle job |

## Jenkins job (Freestyle: `My-Website-Deploy`)
- **Source Code Management:** Git → `https://github.com/sohailsaghir289/jenkins-cicd-project.git`, branch `*/main`
- **Build Trigger:** GitHub hook trigger for GITScm polling
- **Build step:** Execute SonarQube Scanner
  ```
  sonar.projectKey=my-website
  sonar.sources=.
  ```
- **Post-build:** Send build artifacts over SSH → `docker-server`, Source files `**/*`, Exec command:
  ```bash
  cd /home/ubuntu
  docker stop my-site || true
  docker rm my-site || true
  docker build -t my-website-image .
  docker run -d -p 80:80 --name my-site my-website-image
  ```

## Webhook
GitHub → Settings → Webhooks → Payload URL `http://<JENKINS_IP>:8080/github-webhook/`, content type `application/json`.

## Result
Open `http://<DOCKER_IP>` to see the website. Every push to `main` rebuilds and redeploys it.
