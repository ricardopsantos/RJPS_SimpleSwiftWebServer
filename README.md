# SimpleWebServer

A lightweight Swift-based HTTP server built with **[Swifter](https://github.com/httpswift/swifter)**, providing a basic REST API for managing `Item` objects persisted in a local JSON file.

This project is intentionally simple and self-contained, making it useful for local tooling, API prototyping, and learning server-side Swift with Swifter.

---

## Features

- RESTful CRUD API
- Thread-safe storage using locking and a serial queue
- JSON-based persistence (`storage.json`)
- curl-based test scripts
- Simple start/stop shell script

---

## Tech Stack

- Swift
- Swifter
- Foundation

---

## API

### Endpoints

#### `GET /items`
Returns all stored items.

#### `GET /items/:id`
Returns a single item by ID.

#### `POST /items/:id`
Creates or replaces an item. The URL parameter is the source of truth for the ID.

#### `PUT /items/:id`
Updates an existing item or inserts it if it does not exist.

#### `DELETE /items/:id`
Deletes an item by ID.

---

## Item JSON Format

```json
{
  "id": "idX",
  "value": "some value",
  "unit": "String"
}
```

## Sample Request


`curl -X GET http://localhost:8080/items`

```
curl -X PUT http://localhost:8080/items/idX \
  -H "Content-Type: application/json" \
  -d '{
    "id": "idX",
    "value": "updated value!!",
    "unit": "String"
  }'
```
