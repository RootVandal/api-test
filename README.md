# users-api

Небольшой REST сервис на Go для управления списком пользователей. Писал чтобы разобраться как связать net/http, PostgreSQL и Docker в одном проекте.

## Что умеет

* CRUD по пользователям (создать, получить список, получить по id, удалить)
* хранит все в PostgreSQL через pgx
* поднимается одной командой в докере

## Запуск

Нужен Docker и docker compose.

```
git clone https://github.com/ВАШ_НИК/users-api.git
cd users-api
docker compose up --build
```

Сервер будет доступен на http://localhost:8080

## Примеры запросов

Создать пользователя:

```
curl -X POST http://localhost:8080/users \
  -H "Content-Type: application/json" \
  -d '{"name": "Timur", "email": "timur@example.com"}'
```

Получить всех:

```
curl http://localhost:8080/users
```

Получить одного:

```
curl http://localhost:8080/users/1
```

Удалить:

```
curl -X DELETE http://localhost:8080/users/1
```

Проверка что сервис и база живы:

```
curl http://localhost:8080/health
```

## Запуск без докера

Понадобится локальный постгрес. Строка подключения берется из переменной DATABASE_URL, по умолчанию postgres://postgres:postgres@localhost:5432/usersdb

```
go run .
```

## Стек

* Go 1.22, стандартный net/http (роутинг через новые паттерны в ServeMux)
* PostgreSQL 16
* pgx как драйвер
* Docker, multi-stage сборка чтобы образ был маленький

## Что можно доделать

* миграции через golang-migrate вместо CREATE TABLE в коде
* обновление пользователя (PUT/PATCH)
* тесты на хендлеры
