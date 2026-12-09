-- omarchy-setup: user bindings
-- Insert this block once into ~/.config/hypr/bindings.lua.
-- Skip the edit when this marker comment is already in that file.

-- Launcher is Super+D. Super+Space no longer opens the menu.
hl.unbind("SUPER + SPACE")
o.bind("SUPER + D", "Omarchy menu", { menu = "root" })

-- Browser opens on Super+B. Super+Shift+Return still opens it too.
hl.unbind("SUPER + SHIFT + B")
o.bind("SUPER + B", "Browser", { omarchy = "browser" })

-- Dropped with the preinstalled launchers this setup removes.
hl.unbind("SUPER + SHIFT + A") -- ChatGPT
hl.unbind("SUPER + SHIFT + ALT + G") -- WhatsApp
hl.unbind("SUPER + SHIFT + CTRL + G") -- Google Messages
hl.unbind("SUPER + SHIFT + S") -- Google Maps
hl.unbind("SUPER + SHIFT + C") -- HEY calendar

-- Email and the old Google Photos key.
o.rebind("SUPER + SHIFT + E", "Proton Mail", { webapp = "https://mail.proton.me/u/0/inbox" })
o.rebind("SUPER + SHIFT + ALT + E", "New email", { webapp = "https://mail.proton.me/u/0/inbox#mailto=mailto:" })
o.rebind("SUPER + SHIFT + P", "Immich", { webapp = "http://immich.uncleslapnuts.com", focus = true })

-- File manager is Super+E. Super+Shift+F no longer opens it.
hl.unbind("SUPER + SHIFT + F")
o.bind("SUPER + E", "File manager", { omarchy = "files" })
