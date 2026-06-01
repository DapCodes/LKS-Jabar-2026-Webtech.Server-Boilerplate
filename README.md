# Boilerplate Fullstack - LKS Web Technologies 2026 Jawa Barat

Boilerplate aplikasi Fullstack untuk kebutuhan kompetisi LKS Web Technologies 2026 Jawa Barat.

## Technology Stack

### Backend

* Laravel 11
* Laravel Sanctum
* MySQL / MariaDB
* REST API

### Frontend

* Vue 3
* Vue Router
* Axios
* Vite

---

# Project Structure

```
project-root
│
├── backend/
│   ├── app/
│   ├── routes/
│   ├── database/
│   ├── public/
│   └── ...
│
├── frontend/
│   ├── src/
│   ├── public/
│   └── ...
│
├── db-dump.sql
├── postman_collection.json
└── README.md
```

---

# Requirements

* PHP >= 8.2
* Composer
* Node.js >= 20
* NPM >= 10
* MySQL / MariaDB

---

# Database Setup

Import database dump:

```bash
mysql -u root -p database_name < db-dump.sql
```

atau melalui phpMyAdmin menggunakan file:

```
db-dump.sql
```

---

# Backend Installation

Masuk ke folder backend:

```bash
cd backend
```

Install dependency:

```bash
composer install
```

Copy environment:

```bash
cp .env.example .env
```

Generate key:

```bash
php artisan key:generate
```

Konfigurasi database pada file `.env`

```env
DB_CONNECTION=mysql
DB_HOST=127.0.0.1
DB_PORT=3306
DB_DATABASE=lks2026
DB_USERNAME=root
DB_PASSWORD=
```

Jalankan migration apabila diperlukan:

```bash
php artisan migrate
```

Jalankan server:

```bash
php artisan serve
```

Backend berjalan pada:

```text
http://127.0.0.1:8000
```

---

# Sanctum Configuration

Install Sanctum:

```bash
composer require laravel/sanctum
```

Publish configuration:

```bash
php artisan vendor:publish --provider="Laravel\Sanctum\SanctumServiceProvider"
```

Migration:

```bash
php artisan migrate
```

Generate token saat login:

```php
$token = $user->createToken('auth-token')->plainTextToken;
```

Protected Route:

```php
Route::middleware('auth:sanctum')->group(function () {

});
```

Authorization Header:

```http
Authorization: Bearer {token}
```

---

# Frontend Installation

Masuk ke folder frontend:

```bash
cd frontend
```

Install dependency:

```bash
npm install
```

Jalankan development server:

```bash
npm run dev
```

Frontend berjalan pada:

```text
http://localhost:5173
```

---

# Axios Configuration

Buat file:

```text
src/services/api.js
```

Contoh:

```javascript
import axios from "axios";

export default axios.create({
    baseURL: "http://127.0.0.1:8000/api",
    headers: {
        "Content-Type": "application/json"
    }
});
```

---

# Vue Router Configuration

Contoh:

```javascript
import { createRouter, createWebHistory } from "vue-router";

const routes = [];

const router = createRouter({
    history: createWebHistory(),
    routes
});

export default router;
```

---

# API Authentication Flow

### Login

Request:

```http
POST /api/login
```

Response:

```json
{
    "token": "token_generated_here"
}
```

### Access Protected Route

Request Header:

```http
Authorization: Bearer token_generated_here
```

---

# Postman Collection

File Postman tersedia pada:

```text
postman_collection.json
```

Import ke Postman:

1. Open Postman
2. Click Import
3. Select `postman_collection.json`
4. Start testing API

---

# API Base URL

```text
http://127.0.0.1:8000/api
```

---

# Build Frontend

```bash
npm run build
```

Output build:

```text
frontend/dist
```

---

# Development Commands

Backend:

```bash
php artisan serve
```

```bash
php artisan migrate
```

```bash
php artisan db:seed
```

Frontend:

```bash
npm install
```

```bash
npm run dev
```

```bash
npm run build
```

---

# Deliverables

Peserta akan menerima:

```text
backend/
frontend/
db-dump.sql
postman_collection.json
README.md
```

---

# Notes

* Gunakan Laravel Sanctum untuk autentikasi API.
* Semua endpoint harus menggunakan format JSON.
* Password wajib disimpan menggunakan hashing Laravel.
* Ikuti struktur REST API yang konsisten.
* Gunakan Vue Router untuk navigasi frontend.
* Gunakan Axios untuk komunikasi dengan backend.

---

© LKS Web Technologies 2026 Jawa Barat

