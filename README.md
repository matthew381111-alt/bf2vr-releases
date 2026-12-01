# BF2VR & Death Star: Outbreak — 1-Click Installer & Auto-Updater

Play **Star Wars Battlefront II Classic (2005)** in VR, 2-Player Local Splitscreen, or **Online / LAN Co-Op Zombies (*Death Star: Outbreak*)** — no Git, no GitHub login, and no manual folder hunting required.

## Quick Install (1 Click)

1. **[Download `BF2VR-Updater.bat`](https://github.com/matthew381111-alt/bf2vr-releases/releases/latest/download/BF2VR-Updater.bat)** (2 KB).
2. Double-click **`BF2VR-Updater.bat`** (if Windows SmartScreen asks, click **More info → Run anyway**).
3. The updater automatically:
   - Finds your **Star Wars Battlefront II Classic** folder (Steam or GOG).
   - Downloads all required mod packs (`dinput8.dll`, `addon\ZOM`, models, sounds, custom Imperial UI, and VR assets) with SHA-256 verification.
   - Installs `BF2VR\update-mod.bat` inside your game folder for 1-click future updates (future patches only download what changed!).
   - Backs up replaced files to `GameData\bf2vr_backups\` and keeps your personal settings untouched.
   - Automatically enables the **4 GB Large Address Aware** patch on `BattlefrontII.exe` (with a `BattlefrontII.exe.bak` backup).

## How to Play Multiplayer Co-Op Zombies

1. Make sure every player has run **`BF2VR\update-mod.bat`** so everyone is on the same version.
2. **Host:** Launch the game → **Multiplayer → Create** (Online or LAN) → select **Death Star: Outbreak** → spawn on **Team 1 (Empire)**.
3. **Friends:** Join the Host's lobby and spawn on **Team 1 (Empire)** — rounds, zombies, bosses, doors, Mystery Box, power-ups, and revives sync automatically (works in both flat screen and VR).

## Updating or Uninstalling
- **Update later:** Double-click **`BF2VR\update-mod.bat`** in your game folder.
- **Offline ZIP import:** Drag and drop any mod `.zip` pack onto **`BF2VR\update-mod.bat`**.
- **Return to stock game:** Run **`BF2VR\uninstall.bat`** or **`BF2VR\launch-stock.bat`**.

