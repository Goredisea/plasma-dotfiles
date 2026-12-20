# 🎛️ plasma-dotfiles

### Mi escritorio de KDE Plasma, con más personalidad que mi historial de bash.

> Plasma **6.8.3** + **Konveyor** + **kitty** + **fastfetch** y 15 wallpapers para
> procrastinar con estilo. Tiling que no pelea contigo, partículas cuando escribes
> y un logo ASCII que no cabe en un tweet.

![KDE Plasma](https://img.shields.io/badge/KDE_Plasma-6.8.3-1d99f3?logo=kde&logoColor=white)
![Arch Linux](https://img.shields.io/badge/Arch_Linux-1793d1?logo=archlinux&logoColor=white)
![Konveyor](https://img.shields.io/badge/tiling-Konveyor-8a2be2)
![kitty](https://img.shields.io/badge/terminal-kitty-000000?logo=kitty)
![fastfetch](https://img.shields.io/badge/rice-fastfetch-ff69b4)
![Estado](https://img.shields.io/badge/estado-funciona_en_mi_m%C3%A1quina-success)

---

## ✨ La idea

No es un rice de vitrina. Es **mi escritorio real**, el que uso todos los días:
ventanas que se acomodan solas con Konveyor, atajos en los dedos y un esquema de
colores oscuro que no me quema los ojos a las 3 de la mañana.

Si algo de aquí te sirve, cópialo. Si algo te rompe KDE… bueno, para eso están
los avisos del final. 😅

## 🧩 El stack

| Pieza | Qué aporta |
| --- | --- |
| **KDE Plasma 6.8.3** | El escritorio. Breeze Dark + esquema de color `Wer`. |
| **Konveyor** | Tiling manual con 2 escritorios, gaps de 7 px y efectos de partículas. |
| **kitty** | Terminal ligera; aquí vive el esquema `KittyBlack`. |
| **fastfetch** | La tarjeta de presentación al abrir terminal, con logo propio. |
| **Wallpapers** | 15 imágenes: Miku, Asuka, Konata, un Fawkes y algo de arte digital. |

## 🗂️ Qué hay dentro

| Ruta | Origen en el sistema |
| --- | --- |
| `kde/` | `~/.config/` (KWin, Plasma, atajos, bloqueo de pantalla, notificaciones…) |
| `konveyor/` | `~/.config/konveyor/` (tiling, gestos, reglas y atajos) |
| `kitty/` | `~/.local/share/color-schemes/KittyBlack.colors` y `~/.config/kitty/kitty.conf` |
| `fastfetch/` | `~/.config/fastfetch/` (config + logo ASCII) |
| `wallpapers/` | `~/Pictures/wallpapers/` (~75 MB) + `thumbs/` para la galería |

### Lo que hace especial a esta config

- **Konveyor con carácter**: 2 escritorios fijos que hacen *wrap*, columnas al
  25/50/75/100 %, `gaps 7`, memoria de tamaños y posiciones, y las ventanas de una
  misma app agrupadas al lado (`group-app-windows "beside"`, máx. 3 filas).
- **Efectos que se notan**: partículas al hacer clic o teclear, `Focus-Fade` y
  `Scroll-Flare`, más un overlay de monitor con atajo propio (`Mod+Grave`).
- **Reglas por aplicación** en `kde/kwinrulesrc`: algunas apps abren donde y como
  deben, sin tocar nada a mano.
- **Atajos pensados**: lo que KDE ya hace bien (Alt+F4, Meta+L, capturas, Meta+V)
  se queda intacto; lo demás vive en `kde/kglobalshortcutsrc`.

### Nota sobre kitty

En `kitty/` viven el esquema de colores `KittyBlack.colors` y `kitty.conf`, con
fondo negro y la transparencia al 30 % aplicada a toda la ventana (barra de
título incluida) mediante una regla de KWin.

## 🖼️ Galería de wallpapers

15 imágenes, ~75 MB en originales. Las miniaturas de `wallpapers/thumbs/`
(~340 KB en total) cargan la galería sin descargar nada pesado: haz clic en
cualquiera para abrirla a tamaño completo.

| | | |
| --- | --- | --- |
| [![1053832](wallpapers/thumbs/1053832.jpg)](wallpapers/1053832.jpg)<br><sub>1053832</sub> | [![1076714](wallpapers/thumbs/1076714.jpg)](wallpapers/1076714.jpg)<br><sub>1076714</sub> | [![1313942](wallpapers/thumbs/1313942.jpg)](wallpapers/1313942.png)<br><sub>1313942</sub> |
| [![1405847](wallpapers/thumbs/1405847.jpg)](wallpapers/1405847.png)<br><sub>1405847</sub> | [![1416275](wallpapers/thumbs/1416275.jpg)](wallpapers/1416275.png)<br><sub>1416275</sub> | [![215588](wallpapers/thumbs/215588.jpg)](wallpapers/215588.jpg)<br><sub>215588</sub> |
| [![643897](wallpapers/thumbs/643897.jpg)](wallpapers/643897.png)<br><sub>643897</sub> | [![evangelion-asuka](wallpapers/thumbs/evangelion-asuka.jpg)](wallpapers/evangelion-asuka.jpg)<br><sub>evangelion-asuka</sub> | [![guy-fawkes-mask-3840x2160-27357](wallpapers/thumbs/guy-fawkes-mask-3840x2160-27357.jpg)](wallpapers/guy-fawkes-mask-3840x2160-27357.jpg)<br><sub>guy-fawkes-mask-3840x2160-27357</sub> |

<details>
<summary>Ver más (6 wallpapers)</summary>

| | | |
| --- | --- | --- |
| [![hatsune-miku-3840x2160-25942](wallpapers/thumbs/hatsune-miku-3840x2160-25942.jpg)](wallpapers/hatsune-miku-3840x2160-25942.jpg)<br><sub>hatsune-miku-3840x2160-25942</sub> | [![hatsune-miku-walking](wallpapers/thumbs/hatsune-miku-walking.jpg)](wallpapers/hatsune-miku-walking.jpg)<br><sub>hatsune-miku-walking</sub> | [![kawaii-cat-girl-3840x2160-26545](wallpapers/thumbs/kawaii-cat-girl-3840x2160-26545.jpg)](wallpapers/kawaii-cat-girl-3840x2160-26545.png)<br><sub>kawaii-cat-girl-3840x2160-26545</sub> |
| [![konataa](wallpapers/thumbs/konataa.jpg)](wallpapers/konataa.png)<br><sub>konataa</sub> | [![konata-izumi-qe](wallpapers/thumbs/konata-izumi-qe.jpg)](wallpapers/konata-izumi-qe.jpg)<br><sub>konata-izumi-qe</sub> | [![zhuang-fangyi-5k-3840x2160-26452](wallpapers/thumbs/zhuang-fangyi-5k-3840x2160-26452.jpg)](wallpapers/zhuang-fangyi-5k-3840x2160-26452.jpg)<br><sub>zhuang-fangyi-5k-3840x2160-26452</sub> |

</details>

## 🚀 Restaurar (modo express)

```bash
git clone https://github.com/Goredisea/plasma-dotfiles.git
cd plasma-dotfiles

# KDE Plasma
cp kde/* ~/.config/

# Konveyor (necesita el script de KWin instalado)
mkdir -p ~/.config/konveyor
cp konveyor/* ~/.config/konveyor/

# fastfetch
mkdir -p ~/.config/fastfetch/ascii
cp fastfetch/config.jsonc ~/.config/fastfetch/
cp fastfetch/ascii/logo.txt ~/.config/fastfetch/ascii/

# Esquema de colores y configuración de kitty
mkdir -p ~/.local/share/color-schemes ~/.config/kitty
cp kitty/KittyBlack.colors ~/.local/share/color-schemes/
cp kitty/kitty.conf ~/.config/kitty/

# Wallpapers
mkdir -p ~/Pictures/wallpapers
cp wallpapers/*.jpg wallpapers/*.png ~/Pictures/wallpapers/
```

Cierra sesión y vuelve a entrar (o reinicia `plasmashell`) para ver los cambios.
Si tu usuario no es `ziima`, sustituye las rutas absolutas antes de copiar:

```bash
grep -rl "/home/ziima" kde konveyor | xargs sed -i "s|/home/ziima|$HOME|g"
```

## ⚠️ Avisos honestos

- Las configs llevan **rutas absolutas** (`/home/ziima/...`) y **UUIDs de KWin**.
  En otro equipo revisa `kde/plasma-org.kde.plasma.desktop-appletsrc` (wallpapers)
  y `kde/kwinrc` (sección `[Tiling]`).
- `konveyor/config.kdl` da por hecho que tienes **Konveyor** instalado; sin él,
  los atajos y gestos no hacen nada.
- Los wallpapers pesan: el repo ronda los **150 MB** contando historial de Git
  (~75 MB son solo las imágenes).
- Repositorio **privado**: si lo comparto algún día, será limpiando antes los UUIDs
  y las rutas personales.

## 🧡 Créditos

Configurado por **ziima** en Arch Linux, entre demasiadas pestañas de kitty y una
taza de café. Si te sirve de inspiración, ya ha valido la pena.
