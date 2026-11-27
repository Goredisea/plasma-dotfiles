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
| `wallpapers/` | `~/Pictures/wallpapers/` (15 imágenes, ~75 MB) |

### Sobre kitty

`~/.config/kitty/` estaba vacío: no existe un `kitty.conf` propio, así que kitty está usando los valores por defecto. En esta carpeta se guarda el esquema de colores `KittyBlack.colors` que sí tengo en el sistema. Si en el futuro aparece un `kitty.conf`, solo hay que añadirlo aquí.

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
cp wallpapers/* ~/Pictures/wallpapers/
```

Después de copiar los archivos de Plasma, cierra la sesión y vuelve a entrar (o reinicia `plasmashell`) para que se apliquen.

## Avisos

- Las configuraciones contienen **rutas absolutas** (`/home/ziima/...`) y algunos identificadores UUID propios de KWin. Si restauras en otro equipo o con otro usuario, revisa `kde/plasma-org.kde.plasma.desktop-appletsrc` (wallpapers) y `kde/kwinrc` (secciones `[Tiling]`).
- Los wallpapers son archivos grandes; por eso el repositorio pesa ~75 MB.
- `konveyor/config.kdl` incluye atajos, gestos y reglas por aplicación; requiere tener instalado el efecto/script de Konveyor para KWin.
