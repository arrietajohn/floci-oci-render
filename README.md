# Floci-OCI en Render (Backend + Consola Web Open-Source)

Repositorio mínimo para desplegar **[Floci-OCI](https://github.com/floci-io/floci-oci)** (emulador open-source de Oracle Cloud Infrastructure, licencia MIT, basado en Quarkus Native) y su consola web **[Floci UI](https://github.com/floci-io/floci-ui)** en el plan gratuito de Render.

## Archivos incluidos

- **`Dockerfile`**: empaqueta `floci/floci-oci:latest` en modo memoria (`FLOCI_OCI_STORAGE_MODE=memory`), habilitando el modo in-process/mock para servicios que requieren `/var/run/docker.sock` (`loadbalancer`, `streaming`, `functions`, `artifacts`, `oke`, `containerinstances`, `compute`, `psql`, `mysql`, `database`, `redis`) mientras mantiene activos y funcionales los servicios nativos HTTP/REST (IAM/Identity, Object Storage, OCI Queue, NoSQL Database, Vault/KMS/Secrets con criptografía AES/RSA/ECDSA real, Streaming in-process, Notifications, Events, Logging, Monitoring, Networking VCN/Subnets, DNS, API Gateway, entre otros).
- **`render-start.sh`**: conecta las variables dinámicas de Render (`$PORT` y `$RENDER_EXTERNAL_HOSTNAME`) con `QUARKUS_HTTP_PORT`, `FLOCI_OCI_PORT`, `FLOCI_OCI_BASE_URL` y `FLOCI_OCI_HOSTNAME` antes de invocar el entrypoint oficial.
- **`Dockerfile.ui`**: empaqueta `floci/floci-ui:latest` preconfigurado para Oracle Cloud (`FLOCI_CLOUD=oci`), listo para desplegarse en un segundo workspace de Render apuntando a `FLOCI_OCI_ENDPOINT` y `FLOCI_INFO_URL`.

## Endpoints de verificación

- Backend Emulador:
  - `/_floci/health` (salud del emulador)
  - `/_floci/info` (manifiesto y servicios activos)
  - `/n/` (namespace por defecto de Object Storage)
- Consola Web (`Dockerfile.ui`):
  - `/api/health` (salud del servidor de la consola)
