# Image for a Compact Anki Sync Server

See https://docs.ankiweb.net/sync-server.html for further instructions.

See https://github.com/ankitects/anki/releases for releases.

## Build

```
ANKI_VERSION=25.09.2 docker build --build-arg ANKI_VERSION=$ANKI_VERSION -t anki-sync-server:$ANKI_VERSION .
```

## Run

```
docker run --rm -it -e SYNC_USER1=user:password anki-sync-server:latest
```

