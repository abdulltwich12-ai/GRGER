# Live Minimal Deploy Bundle

Questa cartella contiene solo i file necessari per GitHub e deploy VPS.

## Contenuto minimo

- `server/`: backend realtime Ktor + PostgreSQL
- `infra/`: Caddy HTTPS + SRS RTMP/HLS
- `docker-compose.yml`: stack VPS completa
- `deploy.sh`: deploy manuale con `runtime.env`
- `runtime.env.example`: modello env
- `provider-env.txt`: env da incollare nel provider
- `.gitignore`: esclude i file sensibili locali

## Nota importante

La porta RTMP pubblica di default e` `1940` per evitare il conflitto rilevato su `1936`.
Se sul provider vuoi usare un'altra porta libera, cambia `STREAM_RTMP_PORT` e `STREAM_PUBLIC_RTMP_BASE_URL` nelle env.

## Deploy manuale

```bash
cp runtime.env.example runtime.env
nano runtime.env
chmod +x deploy.sh
./deploy.sh
```

## Deploy da GitHub

- carica tutto il contenuto di questa cartella nella root del repository
- nel provider usa `docker-compose.yml`
- imposta le env reali partendo da `provider-env.txt`

## Endpoint attesi

- `https://TUO_DOMINIO/`
- `https://TUO_DOMINIO/stream-config?userId=test`
- `https://TUO_DOMINIO/lives`
- `wss://TUO_DOMINIO/ws`
- `rtmp://TUO_DOMINIO:1940/live`
