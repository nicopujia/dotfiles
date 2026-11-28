# Dotfiles

My computer setup, installed with `./install.sh`. It includes apps, CLIs, and settings.

The following is not tracked here, so set up by hand on each machine:

- `~/.env`: API keys and tokens, loaded by `shell.sh`.
- Syncthing: each machine has its own device ID. Run `brew services start syncthing`, open http://127.0.0.1:8384, and add the other machines as remote devices (their IDs are under Actions → Show ID).
