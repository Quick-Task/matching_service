# Matching Service

## Descripción

Servicio encargado de generar coincidencias entre usuarios y tareas.

## Tecnologías utilizadas

-   Ruby on Rails
-   SQL Server
-   gRPC

## Arquitectura

Este servicio forma parte de una arquitectura de microservicios. Se
comunica con otros servicios mediante HTTP (REST) y gRPC según el caso,
y se encuentra desacoplado del resto de componentes.

## Despliegue

### Requisitos

-   Docker instalado
-   Red Docker creada:

``` bash
docker network create micro_net
```

### Construcción de la imagen

``` bash
docker build -t matching_service .
```

### Ejecución del contenedor

``` bash
docker run -d --name matching_service --network micro_net -p 3002:3000 matching_service
```

## Endpoints

-   POST /matches

## Ejemplos de uso

``` bash
curl -X POST http://localhost:4001/matches -H "Content-Type: application/json" -d '{"user_id":1,"task_id":1}'
```

## Flujo dentro del sistema

Valida tareas mediante gRPC y genera automáticamente un chat tras crear
el match.
