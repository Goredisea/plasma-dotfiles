# Autosync diario (systemd)

El timer ejecuta `Tools/autosync.sh` todos los días a las 23:30 (±10 min) y hace
commit + push **solo si la configuración cambió de verdad**. Si no cambió nada,
no hay commit: nada de commits vacíos.

## Instalar

```bash
cd ~/Projects/plasma-dotfiles
mkdir -p ~/.config/systemd/user
cp systemd/plasma-dotfiles-sync.* ~/.config/systemd/user/
systemctl --user daemon-reload
systemctl --user enable --now plasma-dotfiles-sync.timer
```

## Comprobar

```bash
systemctl --user list-timers plasma-dotfiles-sync.timer
systemctl --user start plasma-dotfiles-sync.service   # forzar una pasada
tail -n 20 ~/.local/state/plasma-dotfiles/sync.log
```

## Desinstalar

```bash
systemctl --user disable --now plasma-dotfiles-sync.timer
rm ~/.config/systemd/user/plasma-dotfiles-sync.*
systemctl --user daemon-reload
```

## Notas

- El servicio solo toca `kde/`, `konveyor/`, `kitty/` y `fastfetch/`.
  Los wallpapers no se sincronizan para no subir 75 MB cada vez.
- Si el push falla (sin red, remoto cambiado), reintenta con `git pull --rebase`
  hasta 3 veces y lo deja anotado en el log.
- `Persistent=true` hace que, si el equipo estaba apagado a las 23:30, se ejecute
  al siguiente arranque.
