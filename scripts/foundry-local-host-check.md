# Foundry Local Host Check

Run this on the host, not inside the container.

## Windows PowerShell

```powershell
foundry --version
foundry service status
```

Copy the actual endpoint into `.env`:

```env
AI_RUNTIME_MODE=foundry-local-host
FOUNDRY_LOCAL_ENDPOINT=http://host.docker.internal:<actual-port>
```

Then run:

```powershell
docker compose up -d
```

From the API container, verify:

```powershell
docker exec -it inclusio-api sh
wget -qO- $FOUNDRY_LOCAL_ENDPOINT/v1/models
```
