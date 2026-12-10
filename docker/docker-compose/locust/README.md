# Locust

Herramienta de pruebas de carga y rendimiento basada en Python.


## Referencias

- https://locust.io
- https://github.com/locustio/locust/releases

# Arquitectura

## Modo standalone

Ejecuta Locust en un único proceso.

```bash
locust -f locustfile.py
```

En este modo, el mismo proceso se encarga de:

- Interfaz web (UI)
- Generación de usuarios virtuales
- Ejecución de tareas
- Recolección de estadísticas



## Modo distribuido (master + workers)
```text
           +-----------+
           |  MASTER   |
           +-----------+
                 |
      ---------------------
      |         |         |
+-----------+ +-----------+ +-----------+
| WORKER 1  | | WORKER 2  | | WORKER 3  |
+-----------+ +-----------+ +-----------+
```

### Master:
- Muestra la interfaz web (`:8089`)
- Recibe la configuración de la prueba
- Consolidar métricas y estadísticas
- Coordina los workers

### Workers:
- Generan las peticiones HTTP
- Ejecutar las tareas definidas en los scripts
- Reportan métricas al master

---

# Configuración

Las variables de configuración se encuentran en el archivo:

```bash
cat .env
```

Desde allí se puede modificar:

- Versión de Locust
- Script a ejecutar
- Host objetivo (`TARGET_HOST`)

# Docker e Interfaz Web

Una vez iniciado el entorno, acceder a:

* http://localhost:8089

```bash
# start
docker compose up -d
docker compose --env-file .env up

# Escalar workers
docker compose up --scale worker=2 -d

# stop
docker compose down

# logs
docker compose logs -f --tail 10
docker logs locust_master logs -f --tail 10
docker logs locust_worker logs -f --tail 10

# Download report
wget "http://localhost:8089/stats/report?download=1&theme=dark" -O reporte_locust_$(date +"%Y-%m-%d_%H-%M").html

```

