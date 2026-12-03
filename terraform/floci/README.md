# Floci con Terraform

Laboratorio para aprovisionamiento de recursos utilizando **Floci** y **Terraform**, simulando servicios cloud localmente.

## Descargas de Floci
- Floci AWS: https://github.com/floci-io/floci/releases
- Floci Azure: https://github.com/floci-io/floci-az/releases
- Floci GCP: https://github.com/floci-io/floci-gcp/releases
- Floci OCI: https://github.com/floci-io/floci-oci/releases
- Floci UI: https://github.com/floci-io/floci-ui/releases

---

## Configuración del certificado

Para que Terraform confíe en el certificado autofirmado utilizado por Floci Azure, copie el certificado al almacén de confianza del sistema:

**Fuente:** https://floci.io/floci-az/terraform


* Download CA cert
```bash
curl -sf http://localhost:4577/_floci/tls-cert -o floci-az-selfsigned-ca.crt
```

* Linux
```bash
# Debian / Ubuntu
cp data/tls/floci-az-selfsigned-ca.crt /usr/local/share/ca-certificates/ 
update-ca-certificates

# Other distributions
cp data/tls/floci-az-selfsigned-ca.crt /etc/pki/ca-trust/source/anchors/
update-ca-trust 
```

* Windows
```powershell
# Windows
certutil -addstore -f ROOT floci-az-selfsigned-ca.crt
```


# Iniciar servicios con docker-compose

## Iniciar con docker-compose:

```bash
# Start
docker compose up -d

# Stop
docker compose down

# Status
docker ps -a

# Logs
docker compose logs -f
```

## UI Web
- floci-ui: http://localhost:4500  

# Check services Azure
```bash
# Check all services
curl -k https://localhost:4577/subscriptions/00000000-0000-0000-0000-000000000001/providers -s | jq
curl -k https://localhost:4577/subscriptions/00000000-0000-0000-0000-000000000001/providers -s | jq -r '.value[].namespace'

# Check specific services
curl -k https://localhost:4577/subscriptions/00000000-0000-0000-0000-000000000001/providers/Microsoft.Storage -s | jq

```

---

# Referencias

## Video
- Kevo Rojas - *Azure gratis en tu computadora: probé Floci con Terraform*
  - https://youtu.be/W1Nyz5SuKgM

## Repositorio de ejemplo
- https://github.com/kevorojas/floci-azure-terraform
