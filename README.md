# plasma-dotfiles

Copia de seguridad de mi configuración de KDE Plasma, el tiling de **Konveyor**, **kitty** y **fastfetch**, junto con mis wallpapers.

Repositorio privado. Los archivos se copiaron tal cual desde mi equipo (`/home/ziima`), sin modificar los originales.

## Contenido

| Ruta | Origen |
| --- | --- |
| `kde/` | `~/.config/` (KWin, Plasma, atajos, bloqueo de pantalla, etc.) |
| `konveyor/` | `~/.config/konveyor/` (configuración de tiling, gestos, reglas y atajos) |
| `kitty/` | `~/.local/share/color-schemes/KittyBlack.colors` |
| `fastfetch/` | `~/.config/fastfetch/` (config + logo ASCII) |
| `wallpapers/` | `~/Pictures/wallpapers/` (15 imágenes, ~75 MB) + `thumbs/` para la galería |

### Sobre kitty

`~/.config/kitty/` estaba vacío: no existe un `kitty.conf` propio, así que kitty está usando los valores por defecto. En esta carpeta se guarda el esquema de colores `KittyBlack.colors` que sí tengo en el sistema. Si en el futuro aparece un `kitty.conf`, solo hay que añadirlo aquí.

## Wallpapers

Las miniaturas (`wallpapers/thumbs/`, ~340 KB en total) sirven para ver la galería sin descargar los originales. Haz clic en cualquiera para abrir la imagen a tamaño completo. Los 6 restantes están dentro de **Ver más**.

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

## Restauración

```bash
# KDE Plasma
cp kde/* ~/.config/

# Konveyor (requiere el script de KWin instalado)
mkdir -p ~/.config/konveyor
cp konveyor/* ~/.config/konveyor/

# fastfetch
mkdir -p ~/.config/fastfetch/ascii
cp fastfetch/config.jsonc ~/.config/fastfetch/
cp fastfetch/ascii/logo.txt ~/.config/fastfetch/ascii/

# Esquema de colores de kitty
mkdir -p ~/.local/share/color-schemes
cp kitty/KittyBlack.colors ~/.local/share/color-schemes/

# Wallpapers
mkdir -p ~/Pictures/wallpapers
cp wallpapers/*.jpg wallpapers/*.png ~/Pictures/wallpapers/
```

Después de copiar los archivos de Plasma, cierra la sesión y vuelve a entrar (o reinicia `plasmashell`) para que se apliquen.

## Avisos

- Las configuraciones contienen **rutas absolutas** (`/home/ziima/...`) y algunos identificadores UUID propios de KWin. Si restauras en otro equipo o con otro usuario, revisa `kde/plasma-org.kde.plasma.desktop-appletsrc` (wallpapers) y `kde/kwinrc` (secciones `[Tiling]`).
- Los wallpapers son archivos grandes; por eso el repositorio pesa ~75 MB.
- `konveyor/config.kdl` incluye atajos, gestos y reglas por aplicación; requiere tener instalado el efecto/script de Konveyor para KWin.
