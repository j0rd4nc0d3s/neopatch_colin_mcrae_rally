# neopatches

**A repository of patches that make classic PC video games run properly on modern PCs.**

Each game lives in its own folder under [`games/`](games/) with everything it needs: a one-click Windows tool, plain-text patch definitions and step-by-step instructions written for people with no technical knowledge.

| Game | What you get |
|---|---|
| [Colin McRae Rally (1998)](games/colin_mcrae_rally/README.md) ([espa&ntilde;ol](games/colin_mcrae_rally/README.es.md)) | Modern Windows fix and 1920x1080 widescreen (50 Hz physics as an experimental option) |

## Principles

- **No game files, ever.** Only the bytes that change are stored, as readable text. You need your own copy of each game.
- **No copy-protection removal by default.** Patches leave the game's disc check as it is. The only exception is an optional, off-by-default **No-CD** question for old games whose disc you can no longer use on a PC without a CD drive; you need your own legitimate copy of the game.
- **Safe by design.** Tools verify the SHA-256 of your file before and after patching, and always keep a backup of your original.
- **Everything readable.** Open any file with Notepad and see exactly what it does.

## Contributing

Nobody can push to `main` directly, not even the maintainer: every change goes through a pull request. If you want a change:

1. **Open an issue** describing the problem or the idea (include your Windows version and graphics card for bug reports), or
2. **Open a pull request** from your own fork. Nothing is merged without the maintainer's approval.

Please do not include game files (`.exe`, `.dll`, archives) in issues or pull requests.

## License

The files in this repository are released under the [MIT License](LICENSE). The license covers these files only; it grants no rights over any game, which belongs to its respective owners. This is an unofficial hobby project, not affiliated with any game developer or publisher.

## En espa&ntilde;ol

Repositorio de parches para que videojuegos clásicos de PC funcionen bien en un PC moderno. Cada juego tiene su carpeta en [`games/`](games/) con su herramienta para Windows, los parches en texto plano y las instrucciones paso a paso (ver la tabla de arriba). No incluye ficheros de los juegos ni elimina protecciones. Para pedir cambios, abre un *issue* o una *pull request*: nadie puede subir directamente a `main`, ni siquiera el mantenedor, y nada se acepta sin su aprobación.
