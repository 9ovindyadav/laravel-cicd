# Full CI/CD pipeline of Laravel application with GitOps

## Why CI/CD is essential ?

## Stack Overview
- Laravel
- Docker
- Gitlab (For Repository)
- Gitlab CI/CD
- Gitlab Container registry
- Kubernetes (K3S distribution)
- ArgoCD
- Hetzner Server (4GB RAM / 2 CPU cores) (Price 5$)
- Debian OS
- Cloudflare and 1 domain
- Portainer (For container management)

## Our Goal
- Containerize the Laravel application for consistent environments across development and production.
- Deploy and manage the application on a lightweight Kubernetes cluster (K3s) running on a low-cost Hetzner VPS.
- Automate the entire container image build, test, and deployment process on every code push.
- Automate deployment via ArgoCD.
- Custom domain with HTTPS using Cloudflare DNS and SSL.
- Infrastructure visibility using Portainer and ArgoCD dashboard.

## Project structure
```bash
├── docker
    └── README.md
├── kubernetes/
    ├── apps
    │   └── README.md
    ├── argocd
    │   └── README.md
    ├── gateway-api
    │   └── README.md
    ├── portainer
    │   └── README.md
    └── README.md
├── laravel-app
└── README.md
```
- Every folder in this project contains it's own `README.md` file.
- `laravel-app` this folder contains our application which we are going to deploy.
- `docker` this folder contains all the configurations of our container.
- `.gitlab-ci.yml` this file contains our entire CI pipeline code for build, test and deploy.
- `kubernetes` this folder contains all the kubernetes configuration needed for deployment.

## About application
- Web application built using `laravel 12`
- Login and Register option
- Need following dependecies to run
    1. PHP and Composer
    2. Nginx
    3. Node and npm
    4. Mysql
    5. Redis

## App containerization
- nginx container (nginx.conf)
- php-fpm container (php.ini)
- job container
- scheduler container
- redis container (redis.conf)
- mysql container (mysql.conf)
- `.env` secret
- Building the image using Dockerfile

## Container registry
- Gitlab Container registry
- Docker Login to registry
- Building image with registry tag
- pushing the image

## Server and DNS setup
- Hetzner Server creation and firewall setup
- ssh key and Debian OS update
- Changing the Nameserver of domain to Cloudflare
- DNS entry for wildcard
- Getting wildcard TLS certificates from `Let's Encrypt`

## Kubernetes Deployment
- K3S Cluster creation
- GatewayAPI with TLS setup
- `demo-nginx` app for testing the cluster setup
- `argo-cd` and `portainer` setup
- `mysql` instance setup
- details about all the config files
- `laravel-app` create using helm chart

## Deployment Flow

## CI Pipeline

## ArgoCD integration

## Demo

## Resources

## Closing thoughts and Future work

