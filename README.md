# HHH-player

Your **player sandbox** for the HHH game. You drive the shared MG400 through the
game-master's relay, as either the **purple** or **green** side. This is *your*
copy — edit it freely during setup and the game.

Machines it hosts:

| Machine | Role |
|---|---|
| `game-link` | Pick your **team** (purple/green) and the **game-master host**; shows live relay status (do you hold the arm?). |
| `joint-angles-test` | Drive the arm by joint angles (J1–J4) via the relay. |
| `cartesian-xyz-test` | Drive the arm by Cartesian pose (X/Y/Z/R) via the relay. |
| `playfield-areas` | Design your own playfield zones. |

## Before the game: get your own copy

**Fork** this repo on GitHub (so you can push your changes later), then clone your fork:

```bash
git clone https://github.com/<you>/HHH-player.git
cd HHH-player
pip install -r requirements.txt
```

## Run (pick your port)

```bash
./run.sh 8001          # or any free port; default is 8001
```

Open `http://localhost:8001`:

1. Go to **Game Link** → choose your team (Purple/Green) and set the game-master host (e.g. `http://<gamemaster-ip>:8000`). The panel shows whether the relay is reachable and who holds the arm.
2. Open **Joint Angles** or **Cartesian** — the relay **Host** and **Side** are already pre-filled from Game Link. Make sure **Link** is set to **Relay**, then Connect and drive. Only one side holds the arm at a time; the other waits.

(Direct mode still exists in the controllers if you ever connect straight to an arm IP, but in the game you use Relay.)

## After the game: keep your changes

Anything you changed during setup/testing is just files in this repo — commit and push to your fork:

```bash
git add -A
git commit -m "my setup + game tweaks"
git push
```

## Updating the engine

The hub engine in `hub/` is vendored from Manual Override. To pull a newer one
without touching the machines:

```bash
python hub/upgrade.py --check
python hub/upgrade.py
```
