# Omarchy setup

Follow this file from top to bottom on a machine that already has Omarchy installed and a logged-in desktop session. The person signs in to websites and accounts. Do not ask for, store, or type their passwords.

This matches one desktop as of Omarchy 4.6. Prefer the `omarchy` command named in each step. If a command's arguments have changed, read `omarchy <group> --help` and the Omarchy skill, then produce the same result. Edit files under `~/.config` and `~/.local`. Do not edit `/usr/share/omarchy`.

Run the whole setup again safely. Each step checks what is already done.

Paths below are relative to this repository. Set `REPO` to the absolute path of the clone before the web app steps.

## Leave these alone

Do not install, remove, configure, or sign in to any of these:

- Spotify, the Spotify web app, and cliamp. Leave the music key `Super+Shift+M` as Omarchy set it. Leave `cliamp` in the dock if Omarchy pinned it, and do not pin it if Omarchy did not.
- OpenCode, the AirPods `pods` package, and `superwhisper.pods`.
- Monitors, scaling, keyboard layout, touchpad, fingerprint, GPU packages, and firmware.
- Git name and email, SSH keys, Wi-Fi, Bluetooth pairings, browser profiles, and Superwhisper history or vocabulary.
- The font. JetBrains Mono is already Omarchy's default.
- The terminal. foot stays the default.
- Netflix, YouTube, X, Herdr, Game Vibes, and Activity Monitor.
- `Super+Shift+Alt+A`, which already opens Grok. `Super+Ctrl+Z`, which zooms in. `Super+Shift+Return`, which also opens the browser.

Do not run `omarchy remove preinstalls`. That removes apps this setup keeps.

## 1. Default programs

Zen is the browser for links. Google Chrome stays installed because Omarchy web apps launch in Chrome.

```bash
omarchy default browser --install zen
omarchy default editor nvim
omarchy default dictation superwhisper
```

Confirm Chrome is still installed (`pacman -Q google-chrome`). If it is missing, install it again with `omarchy install browser chrome` and leave Zen as the default browser.

Install Grok and select it without opening a session:

```bash
omarchy install ai cli grok
omarchy default agent --select grok
```

`omarchy install ai cli grok` installs the `grok-cli` package. On a local desktop session, `omarchy-pkg-add-curated grok-cli` is the passwordless form of that install. Do not launch Grok and do not sign in.

## 2. Remove unused preinstalled launchers

Omarchy recopies these launchers whenever applications are refreshed, so removal has to stick:

```bash
bash "$REPO/scripts/remove-unwanted-launchers"
omarchy hook install post-boot "$REPO/scripts/remove-unwanted-launchers"
omarchy hook install post-update "$REPO/scripts/remove-unwanted-launchers"
```

That removes Basecamp, ChatGPT, Discord, Google Contacts, Google Maps, Google Messages, Google Photos, HEY, WhatsApp, and Zoom. It also keeps HEY from reclaiming `mailto:` and Zoom from reclaiming `zoommtg:` and `zoomus:`.

## 3. Keybindings

If `~/.config/hypr/bindings.lua` already contains the comment `omarchy-setup: user bindings`, do not insert the block again. When that block does not already unbind `SUPER + SHIFT + F` and bind `SUPER + E` to the file manager, add these lines inside it:

```lua
-- File manager is Super+E. Super+Shift+F no longer opens it.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + E", "File manager", { omarchy = "files" })
```

Otherwise insert the contents of `config/bindings.lua` once, after the opening comment and before the "See current bindings" comment. Do not add the block a second time.

Then reload and require a clean result:

```bash
hyprctl reload
hyprctl configerrors
```

Fix any error that command reports before continuing. The bindings this adds:

| Keys | Action |
| --- | --- |
| Super+D | Omarchy menu. Super+Space no longer opens it. |
| Super+B | Default browser. Super+Shift+B no longer does. |
| Super+E | File manager. Super+Shift+F no longer opens it. |
| Super+Shift+E | Proton Mail inbox |
| Super+Shift+Alt+E | New Proton Mail message |
| Super+Shift+P | Immich |
| Super+Shift+A, Super+Shift+Alt+G, Super+Shift+Ctrl+G, Super+Shift+S, Super+Shift+C | Unbound. They belonged to ChatGPT, WhatsApp, Google Messages, Google Maps, and the HEY calendar. |

## 4. Web apps

Copy the mail opener into place, then install the launchers. Icons are the files in `icons/`.

```bash
install -d "$HOME/.local/bin"
install -m 0755 "$REPO/scripts/proton-mail-open" "$HOME/.local/bin/proton-mail-open"

omarchy webapp install "Proton Mail" "https://mail.proton.me/u/0/inbox" \
  "$REPO/icons/proton-mail.png" \
  "$HOME/.local/bin/proton-mail-open %u" \
  "x-scheme-handler/mailto"
xdg-mime default "Proton Mail.desktop" x-scheme-handler/mailto

omarchy webapp install "Proton Drive" "https://drive.proton.me" "$REPO/icons/proton-drive.png"
omarchy webapp install "Immich" "http://immich.uncleslapnuts.com" "$REPO/icons/immich.png"
omarchy webapp install "Jellyfin" "http://jellyfin.uncleslapnuts.com" "$REPO/icons/jellyfin.png"
omarchy webapp install "Seer" "http://seer.uncleslapnuts.com" "$REPO/icons/seer.png"
omarchy webapp install "Nextcloud" "https://192.168.0.83" "$REPO/icons/nextcloud.png"
omarchy webapp install "Grok Chat" "https://grok.com" "$REPO/icons/grok-chat.png"
```

Keep the `http://` scheme on Immich, Jellyfin, and Seer. Nextcloud is the server at `192.168.0.83` on this LAN. The Proton inbox path `/u/0/` is the first Proton account. Do not open any of these sites.

## 5. Theme, bar, and dock

Set the Hackerman theme only when it is not already current. Applying it again changes the wallpaper.

```bash
test "$(cat "$HOME/.local/state/omarchy/current/theme.name" 2>/dev/null)" = "hackerman" \
  || omarchy theme set hackerman
```

World clocks, in this order: New York, London, Dubai, Tokyo, Los Angeles.

```bash
omarchy bar set omarchy.elsewhen cities '[{"name":"New York","zone":"America/New_York"},{"name":"London","zone":"Europe/London"},{"name":"Dubai","zone":"Asia/Dubai"},{"name":"Tokyo","zone":"Asia/Tokyo"},{"name":"Los Angeles","zone":"America/Los_Angeles"}]' --json
```

Put the Superwhisper panel in the bar tray when it is not already on the bar:

```bash
jq -e '[.bar.layout[]?[]?.id] | index("superwhisper.panel")' "$HOME/.config/omarchy/shell.json" \
  >/dev/null || omarchy plugin enable superwhisper.panel --section tray
```

Take Omawrite off the dock. Leave every other pinned app where it is, including cliamp.

```bash
omarchy dock unpin omawrite
```

## 6. Tailscale

Do this after the earlier steps. The installer needs a visible terminal: it asks for sudo, then waits while the person signs in.

```bash
omarchy launch floating terminal with presentation "omarchy install service tailscale"
```

That installs Tailscale, enables `tailscaled`, runs `tailscale up --accept-routes`, lets this user manage Tailscale, receives Taildrop files in `~/Downloads`, adds the Tailscale bar widget, and adds the Tailscale admin web app.

When the terminal prints a Tailscale login URL, give that URL to the person and wait until the installer finishes. Do not pass an auth key and do not type their password.

## 7. Check

Confirm all of these before you finish:

- `omarchy default browser` prints `zen`.
- `omarchy default editor` prints `nvim`.
- `omarchy default agent` prints `grok`.
- `pacman -Q google-chrome` and `pacman -Q grok-cli` succeed.
- `~/.local/share/applications/` has Proton Mail, Proton Drive, Immich, Jellyfin, Seer, Nextcloud, and Grok Chat, and does not have Discord, HEY, Zoom, ChatGPT, WhatsApp, Basecamp, or the Google Contacts, Maps, Messages, or Photos launchers.
- `xdg-mime query default x-scheme-handler/mailto` prints `Proton Mail.desktop`.
- `hyprctl configerrors` prints nothing.
- `omarchy menu keybindings --print` shows `SUPER + E` as File manager and does not show `SUPER SHIFT + F` as File manager.
- `omarchy bar get omarchy.elsewhen cities` lists the five cities above.
- The theme name file is `hackerman`.
- `pacman -Q tailscale` succeeds, `systemctl is-enabled tailscaled` prints `enabled`, and the Tailscale admin launcher exists.
- Spotify and cliamp were not installed, removed, or configured.

## 8. Hand back the logins

Tell the person the desktop is ready and that these sign-ins are still theirs: Zen, Google Chrome if a web app asks, Proton Mail, Grok, Tailscale if the installer is still waiting, and Superwhisper if it asks. Immich, Jellyfin, and Seer open when those servers are reachable. Nextcloud opens on the LAN where `192.168.0.83` is that server. Do not start those sign-ins.
