# Colin McRae Rally (1998) - modern PC patches

Patcher for the **European 1.5** `Rally.exe` of Colin McRae Rally: modern Windows fix, 1920x1080 widescreen and optional extras. Unzip, double-click `neopatches.bat`, follow the questions. Full instructions in `README.md` (English) and `README.es.md` (Spanish).

## Before you start

- You need **your own copy of the game, updated to 1.5 European**. No game files are included.
- **dgVoodoo2 must be set up in the game.** On modern PCs the game needs this DirectDraw/Direct3D wrapper to display correctly. It is **not included**: download it from <https://github.com/dege-diosg/dgVoodoo2/releases> (official site: <https://dege.freeweb.hu/dgVoodoo2/>). This package also shares my `dgVoodoo.conf` (in `dgvoodoo/`).
- **Optional, Xbox Series X controller with force feedback:** this uses Xidi, which is **not included**: <https://github.com/samuelgr/Xidi>. This package also shares my `Xidi.ini` (in `xidi/`).

## New in 1.1.0

All three options are off by default.

The optional `xbox-menu` patch installs the Xidi profile and filters vertical joystick input in menus so the triggers can stay on the pedal axis. The D-pad sends arrow keys even during races. See `README.md` for setup.

The optional `rumble` patch raises DirectInput effect gain by 3.1% up to the original maximum. It also affects wheels.

The experimental `hud300` option extends the classic rolling speedometer to 300 using digits and colours from the game. It leaves the digital HUD and car physics unchanged.

## What is in the zip

| File / folder | What it is |
|---|---|
| `neopatches.bat`, `neopatches.ps1` | The patcher (double-click the `.bat`) |
| `game.txt`, `patches/`, `profiles/`, `options/` | Plain-text definitions of the changes |
| `dgvoodoo/dgVoodoo.conf` | Shared dgVoodoo2 configuration |
| `xidi/Xidi.ini` | Shared Xidi configuration |
| `README.md`, `README.es.md`, `LICENSE` | Documentation and license |

---

# Colin McRae Rally (1998) - parches para PC moderno

Parcheador para el `Rally.exe` **europeo 1.5** de Colin McRae Rally: arreglo para Windows moderno, widescreen 1920x1080 y extras opcionales. Descomprime, haz doble clic en `neopatches.bat` y responde a las preguntas. Instrucciones completas en `README.es.md` (castellano) y `README.md` (inglés).

## Antes de empezar

- Necesitas **tu propia copia del juego, actualizada a 1.5 europea**. No se incluye ningún archivo del juego.
- **Hace falta tener dgVoodoo2 configurado en el juego.** En PCs modernos el juego necesita este wrapper DirectDraw/Direct3D para verse bien. **No está incluido**: descárgalo de <https://github.com/dege-diosg/dgVoodoo2/releases> (web oficial: <https://dege.freeweb.hu/dgVoodoo2/>). Este paquete comparte además mi `dgVoodoo.conf` (en `dgvoodoo/`).
- **Opcional, mando de Xbox Series X con force feedback:** usa Xidi, que **no está incluido**: <https://github.com/samuelgr/Xidi>. Este paquete comparte además mi `Xidi.ini` (en `xidi/`).

## Novedades de la versión 1.1.0

Las tres opciones están desactivadas por defecto.

El parche opcional `xbox-menu` instala el perfil de Xidi y filtra el movimiento vertical del mando en los menús para mantener los gatillos en el eje de pedales. La cruceta envía flechas también en carrera. Consulta `README.es.md` para instalarlo.

El parche opcional `rumble` sube la ganancia de los efectos de DirectInput un 3,1 % sin superar el máximo original. También afecta a volantes.

La opción experimental `hud300` amplía el velocímetro de rueda clásico hasta 300 con las cifras y los colores del juego. Mantiene intactos el HUD digital y la física del coche.

## Qué contiene el zip

| Archivo / carpeta | Qué es |
|---|---|
| `neopatches.bat`, `neopatches.ps1` | El parcheador (doble clic en el `.bat`) |
| `game.txt`, `patches/`, `profiles/`, `options/` | Definiciones en texto plano de los cambios |
| `dgvoodoo/dgVoodoo.conf` | Configuración compartida de dgVoodoo2 |
| `xidi/Xidi.ini` | Configuración compartida de Xidi |
| `README.md`, `README.es.md`, `LICENSE` | Documentación y licencia |
