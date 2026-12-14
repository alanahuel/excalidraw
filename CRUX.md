# Fork de Excalidraw para Crux

Rama `crux`, abierta desde la etiqueta `v0.18.1` de `excalidraw/excalidraw`. Sirve para añadir a la
pizarra libre de Crux piezas que Excalidraw no deja definir desde fuera (tipos de elemento propios).
La app lo consume como un paquete `.tgz` adjunto a una *release* de este repositorio, no desde npm.

## Compilar y publicar una versión

Requisitos: `bun` y Node. El repositorio tiene que estar en una ruta **sin tildes ni espacios**
(el compilador de estilos falla si la ruta lleva caracteres no ASCII).

```sh
bun install
./scripts/crux-release.sh        # compila, genera tipos y deja el .tgz en packages/excalidraw/
```

Después:

1. Sube la versión en `packages/excalidraw/package.json` (`0.18.1-crux.N`) antes de compilar.
2. `git commit` y `git push origin crux`.
3. `gh release create v0.18.1-crux.N --repo alanahuel/excalidraw --target crux packages/excalidraw/excalidraw-excalidraw-0.18.1-crux.N.tgz`
4. En Crux: `pnpm add @excalidraw/excalidraw@https://github.com/alanahuel/excalidraw/releases/download/v0.18.1-crux.N/excalidraw-excalidraw-0.18.1-crux.N.tgz`

## Traer cambios de Excalidraw

`git fetch upstream --tags` y `git rebase` (o `merge`) de `crux` sobre la etiqueta nueva. Cuanto
más pequeños y aislados sean los cambios propios, menos cuesta.

## Cambios respecto a `v0.18.1`

- `components/UserList.scss`: la importación de variables lleva la extensión `.scss` (sin ella no compila con esta instalación).
