# 🚀 Laravel DevOps Blog Platform (Docker Setup)

This project provides a complete **Laravel 9 blog platform** environment
using Docker.\
It allows you to quickly set up the application by pulling pre-built
images from Docker Hub and running them locally.

------------------------------------------------------------------------

## 📦 Tech Stack

-   Laravel 9 (Backend)
-   Nginx (Web Server)
-   MySQL 8 (Database)
-   phpMyAdmin (DB Management)
-   Docker & Docker Compose

------------------------------------------------------------------------

## ⚡ Prerequisites

Make sure you have installed:

-   Docker
-   Docker Compose
-   Git
-   Make (optional but recommended)

------------------------------------------------------------------------

## 📥 Installation & Setup

### 1. Clone the Repository

``` bash
git clone <your-repo-url>
cd laravel-9-blog-devops-platform-dh-local-setup
```

------------------------------------------------------------------------

### 2. Start the Project

``` bash
make setup
```

👉 This will: - Pull Docker images from Docker Hub - Create containers -
Start all services

------------------------------------------------------------------------

### 3. Install Composer Dependencies

``` bash
make composer
```

------------------------------------------------------------------------

### 4. Run Migrations (if needed)

``` bash
docker exec -it laravel_app_container_dh php artisan migrate
```

------------------------------------------------------------------------

### 5. Access the Application

  Service       URL
  ------------- -----------------------
  Laravel App   http://localhost:8010
  phpMyAdmin    http://localhost:8081

------------------------------------------------------------------------

## 🗄️ Database Credentials

Host: db\
Port: 3306\
Database: laravel\
Username: laravel_user\
Password: secret\
Root Password: root

------------------------------------------------------------------------

## 🐳 Docker Services

-   **app** → Laravel application container\
-   **web** → Nginx server\
-   **db** → MySQL database\
-   **phpmyadmin** → Database UI

------------------------------------------------------------------------

## 📂 Useful Commands

### Start Containers

``` bash
make up
```

### Stop Containers

``` bash
make down
```

### Rebuild Containers

``` bash
make build
```

### Access App Container

``` bash
docker exec -it laravel_app_container_dh bash
```

------------------------------------------------------------------------

## ⚠️ Common Issues & Fixes

### Docker Permission Issue

``` bash
sudo usermod -aG docker $USER
newgrp docker
```

### Slow Image Download / Network Error

Run again:

``` bash
make setup
```

### Composer Error Fix

``` bash
docker exec -it laravel_app_container_dh composer install
```

------------------------------------------------------------------------

## 🧠 Project Purpose

-   Dockerized Laravel setup\
-   DevOps-friendly local environment\
-   Prebuilt images usage from Docker Hub\
-   Multi-container architecture

------------------------------------------------------------------------

## 📌 Notes

-   First-time setup may take time due to large Docker images\
-   Subsequent runs will be faster (cached images)\
-   No need to install PHP, MySQL, or Composer locally

------------------------------------------------------------------------

## 🤝 Contribution

Feel free to fork and improve the project.

------------------------------------------------------------------------

## 📄 License

This project is open-source and available under the MIT License.