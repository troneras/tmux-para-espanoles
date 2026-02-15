# tmux para españoles

Configuracion de tmux que usa la tecla `ñ` como prefix. Sin conflictos con `Ctrl+b` ni `Ctrl+a`. La `ñ` no se usa en ningun atajo de terminal, asi que es perfecta como prefix.

## Instalacion

```bash
git clone https://github.com/troneras/tmux-para-espanoles.git
cd tmux-para-espanoles
./install.sh
```

El script crea un symlink de `.tmux.conf` a tu `~/.tmux.conf`. Si ya tienes uno, lo guarda como `.tmux.conf.bak`.

## Atajos

| Atajo | Accion |
|-------|--------|
| `ñ v` | Split vertical |
| `ñ s` | Split horizontal |
| `ñ c` | Nueva ventana |
| `ñ h/j/k/l` | Navegar paneles (vim) |
| `ñ H/J/K/L` | Redimensionar paneles |
| `ñ Enter` | Modo copia (vi) |
| `ñ r` | Recargar config |

## Por que ñ?

En un teclado español, `ñ` esta siempre a mano y no colisiona con ningun atajo de terminal, editor o shell. Es una tecla que solo existe en nuestro layout — aprovechala.
