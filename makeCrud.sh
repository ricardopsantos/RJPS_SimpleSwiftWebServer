#!/bin/bash

clear

echo -e '# GET (Initial) ####################\n'
curl -X GET http://localhost:8080/items
echo -e '\n'

echo -e '# POST ####################\n'
curl -X POST http://localhost:8080/items \
  -H "Content-Type: application/json" \
  -d '{
    "id": "idX",
    "value": "first value",
    "unit": "String"
  }'
echo -e '\n'

echo -e '# GET (After POST) ####################\n'
curl -X GET http://localhost:8080/items
echo -e '\n'

echo -e '# PUT ####################\n'
curl -X PUT http://localhost:8080/items/idX \
  -H "Content-Type: application/json" \
  -d '{
    "id": "idX",
    "value": "updated value!!",
    "unit": "String"
  }'
echo -e '\n'

echo -e '# GET (After PUT) ####################\n'
curl -X GET http://localhost:8080/items
echo -e '\n'

echo -e '# DELETE ####################\n'
curl -X DELETE http://localhost:8080/items/idX
echo -e '\n'

echo -e '# GET (After DELETE) ####################\n'
curl -X GET http://localhost:8080/items
echo -e '\n'
