#!/bin/zsh --no-rcs

# Icon Locations
# /System/Library/ExtensionKit/Extensions
# /System/Library/CoreServices
# /System/Library/CoreServices/CoreTypes.bundle/Contents/Resources/Assets.car

[[ "${appearance}" == "dark" || "${appearance}" == "auto" && $(defaults read -g AppleInterfaceStyle) == "Dark" ]] && mode="dark" || mode="light"

function settings {
    spacer='{
		"title": "",
		"subtitle": "System Settings",
		"valid": false
	},'
    vpn='{
		"title": "VPN",
		"subtitle": "System Settings → VPN",
		"arg": "x-apple.systempreferences:com.apple.NetworkExtensionSettingsUI.NESettingsUIExtension*vpn",
		"icon": { "path": "images/'${mode}'/VPN.png" }
	},'

    [[ $(pmset -g ps) == *"InternalBattery"* ]] && battery="Battery" || battery="Energy"
    [[ $(defaults read com.apple.assistant.backedup "Enable Offline Mode For Apple Intelligence") == "0" ]] && siri="SiriAI" || siri="Siri"
    if [[ $(scutil --nc list | wc -l) -gt 1 ]]; then
        showVPN="${vpn}"
    else
        spacerVPN="${spacer}"
        matchVPN="VPN"
    fi

    cat << EOB
	{
		"title": "Apple ID",
		"subtitle": "System Settings → Apple ID",
		"arg": "x-apple.systempreferences:com.apple.systempreferences.AppleIDSettings*AppleIDSettings",
		"icon": { "path": "images/${mode}/Apple ID.png" }
	},
	{
		"title": "Family",
		"subtitle": "System Settings → Family",
		"arg": "x-apple.systempreferences:com.apple.Family-Settings.extension*Family",
		"icon": { "path": "images/${mode}/Family.png" }
	},
	{
		"title": "Media & Purchases",
		"subtitle": "System Settings → Apple ID → Media & Purchases",
		"arg": "x-apple.systempreferences:com.apple.systempreferences.AppleIDSettings*AppleIDSettings?com.apple.AppleMediaServicesUI.SpyglassPurchases",
		"icon": { "path": "images/${mode}/Media & Purchases.png" },
		"match": "Media & and Purchases Subscriptions"
	},
	$(repeat $(( ( ${gridCols} - 3 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Wi-Fi",
		"subtitle": "System Settings → Wi-Fi",
		"arg": "x-apple.systempreferences:com.apple.wifi-settings-extension",
		"icon": { "path": "images/${mode}/Wi-Fi.png" },
		"match": "Wi-Fi wifi"
	},
	{
		"title": "Bluetooth",
		"subtitle": "System Settings → Bluetooth",
		"arg": "x-apple.systempreferences:com.apple.BluetoothSettings",
		"icon": { "path": "images/${mode}/Bluetooth.png" }
	},
	{
		"title": "Network",
		"subtitle": "System Settings → Network",
		"arg": "x-apple.systempreferences:com.apple.Network-Settings.extension",
		"icon": { "path": "images/${mode}/Network.png" },
		"match": "Network Firewall DNS Locations ${matchVPN} Ethernet Thunderbolt Bridge"
	},
	${showVPN}
	{
		"title": "${battery}",
		"subtitle": "System Settings → ${battery}",
		"arg": "x-apple.systempreferences:com.apple.Battery-Settings.extension*BatteryPreferences",
		"icon": { "path": "images/${mode}/${battery}.png" },
		"match": "Battery Energy Saver Low Power Charge Charging Health Usage"
	},
	${spacerVPN}
	$(repeat $(( ( ${gridCols} - 5 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"uid": "general",
		"title": "General",
		"subtitle": "System Settings → General",
		"arg": "general",
		"icon": { "path": "images/${mode}/General.png" },
		"mods": { "cmd": { "subtitle": "⌘↩ Open Pane in System Settings", "arg": "x-apple.systempreferences:com.apple.systempreferences.GeneralSettings" } }
	},
	{
		"uid": "accessibility",
		"title": "Accessibility",
		"subtitle": "System Settings → Accessibility",
		"arg": "accessibility",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "cmd": { "subtitle": "⌘↩ Open Pane in System Settings", "arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension" } }
	},
	{
		"title": "Appearance",
		"subtitle": "System Settings → Appearance",
		"arg": "x-apple.systempreferences:com.apple.Appearance-Settings.extension",
		"icon": { "path": "images/${mode}/Appearance.png" },
		"match": "Appearance Dark Light Liquid Glass Theme Sidebar Folder Icons Widget Clear Tinted Color Colour Scroll Bars"
	},
	{
		"title": "Menu Bar",
		"subtitle": "System Settings → Menu Bar",
		"arg": "x-apple.systempreferences:com.apple.ControlCenter-Settings.extension*menubar",
		"icon": { "path": "images/${mode}/Menu Bar.png" },
		"match": "Control Center Centre Menu bar Menubar Live Activity Activities"
	},
	{
		"title": "Siri",
		"subtitle": "System Settings → Siri",
		"arg": "x-apple.systempreferences:com.apple.Siri-Settings.extension",
		"icon": { "path": "images/${mode}/${siri}.png" },
		"match": "Apple Intelligence & and Siri AI Language Extensions ChatGPT"
	},
	{
		"title": "Desktop & Dock",
		"subtitle": "System Settings → Desktop & Dock",
		"arg": "x-apple.systempreferences:com.apple.Desktop-Settings.extension",
		"icon": { "path": "images/${mode}/Desktop & Dock.png" },
		"match": "Desktop & and Dock Stage Manager Mission Control Widgets Windows Tiling Default Web Browser Spaces Hot Corners"
	},
	{
		"title": "Displays",
		"subtitle": "System Settings → Displays",
		"arg": "x-apple.systempreferences:com.apple.Displays-Settings.extension",
		"icon": { "path": "images/${mode}/Displays.png" },
		"match": "Displays Universal Control Sidecar Screen"
	},
	{
		"title": "Spotlight",
		"subtitle": "System Settings → Spotlight",
		"arg": "x-apple.systempreferences:com.apple.Spotlight-Settings.extension",
		"icon": { "path": "images/${mode}/Spotlight.png" }
	},
	{
		"title": "Wallpaper",
		"subtitle": "System Settings → Wallpaper",
		"arg": "x-apple.systempreferences:com.apple.Wallpaper-Settings.extension",
		"icon": { "path": "images/${mode}/Wallpaper.png" },
		"match": "Wallpaper Screen Saver Clock"
	},
	$(repeat $(( ( ${gridCols} - 9 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Notifications",
		"subtitle": "System Settings → Notifications",
		"arg": "x-apple.systempreferences:com.apple.Notifications-Settings.extension",
		"icon": { "path": "images/${mode}/Notifications.png" },
		"match": "Notifications iPhone"
	},
	{
		"title": "Sound",
		"subtitle": "System Settings → Sound",
		"arg": "x-apple.systempreferences:com.apple.Sound-Settings.extension",
		"icon": { "path": "images/${mode}/Sound.png" },
		"match": "Sound AirPlay Volume Alerts Effects"
	},
	{
		"title": "Focus",
		"subtitle": "System Settings → Focus",
		"arg": "x-apple.systempreferences:com.apple.Focus-Settings.extension",
		"icon": { "path": "images/${mode}/Focus.png" }
	},
	{
		"title": "Screen Time",
		"subtitle": "System Settings → Screen Time",
		"arg": "x-apple.systempreferences:com.apple.Screen-Time-Settings.extension",
		"icon": { "path": "images/${mode}/Screen Time.png" },
		"match": "Screen Time App Website Communication Usage Limits Distance"
	},
	$(repeat $(( ( ${gridCols} - 4 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Lock Screen",
		"subtitle": "System Settings → Lock Screen",
		"arg": "x-apple.systempreferences:com.apple.Lock-Screen-Settings.extension",
		"icon": { "path": "images/${mode}/Lock Screen.png" }
	},
	{
		"uid": "privacySecurity",
		"title": "Privacy & Security",
		"subtitle": "System Settings → Privacy & Security",
		"arg": "privacySecurity",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "cmd": { "subtitle": "⌘↩ Open Pane in System Settings", "arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension" } },
		"match": "Privacy & and Security"
	},
	{
		"title": "Touch ID & Password",
		"subtitle": "System Settings → Touch ID & Password",
		"arg": "x-apple.systempreferences:com.apple.Touch-ID-Settings.extension*TouchIDPasswordPrefs",
		"icon": { "path": "images/${mode}/Touch ID & Password.png" },
		"match": "Touch ID & and Login Password"
	},
	{
		"title": "Users & Groups",
		"subtitle": "System Settings → Users & Groups",
		"arg": "x-apple.systempreferences:com.apple.Users-Groups-Settings.extension",
		"icon": { "path": "images/${mode}/Users & Groups.png" },
		"match": "Users & and Groups Administrator Account Login Name Password"
	},
	$(repeat $(( ( ${gridCols} - 4 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Internet Accounts",
		"subtitle": "System Settings → Internet Accounts",
		"arg": "x-apple.systempreferences:com.apple.Internet-Accounts-Settings.extension",
		"icon": { "path": "images/${mode}/Internet Accounts.png" }
	},
	{
		"title": "Game Centre",
		"subtitle": "System Settings → Game Centre",
		"arg": "x-apple.systempreferences:com.apple.Game-Center-Settings.extension",
		"icon": { "path": "images/${mode}/Game Centre.png" },
		"match": "Game Center Centre"
	},
	{
		"title": "iCloud",
		"subtitle": "System Settings → iCloud",
		"arg": "x-apple.systempreferences:com.apple.systempreferences.AppleIDSettings?email/prefs/storage?root=APPLE_ACCOUNT&path=ICLOUD_SERVICE",
		"icon": { "path": "images/${mode}/iCloud.png" }
	},
	{
		"title": "Wallet & Apple Pay",
		"subtitle": "System Settings → Wallet & Apple Pay",
		"arg": "x-apple.systempreferences:com.apple.WalletSettingsExtension",
		"icon": { "path": "images/${mode}/Wallet & Apple Pay.png" },
		"match": "Wallet & and Apple Pay Payment"
	},
	$(repeat $(( ( ${gridCols} - 4 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Keyboard",
		"subtitle": "System Settings → Keyboard",
		"arg": "x-apple.systempreferences:com.apple.Keyboard-Settings.extension",
		"icon": { "path": "images/${mode}/Keyboard.png" },
		"match": "Keyboard Shortcuts Dictation Language"
	},
	{
		"title": "Mouse",
		"subtitle": "System Settings → Mouse",
		"arg": "x-apple.systempreferences:com.apple.Mouse-Settings.extension",
		"icon": { "path": "images/${mode}/Mouse.png" }
	},
	{
		"title": "Trackpad",
		"subtitle": "System Settings → Trackpad",
		"arg": "x-apple.systempreferences:com.apple.Trackpad-Settings.extension",
		"icon": { "path": "images/${mode}/Trackpad.png" }
	},
	{
		"title": "Game Controller",
		"subtitle": "System Settings → Game Controller",
		"arg": "x-apple.systempreferences:com.apple.Game-Controller-Settings.extension",
		"icon": { "path": "images/${mode}/Game Controller.png" }
	},
	{
		"title": "Printers & Scanners",
		"subtitle": "System Settings → Printers & Scanners",
		"arg": "x-apple.systempreferences:com.apple.Print-Scan-Settings.extension",
		"icon": { "path": "images/${mode}/Printers & Scanners.png" },
		"match": "Printers & and Scanners"
	},
	$(repeat $(( ( ${gridCols} - 5 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
EOB
}
function general {
    spacer='{
		"title": "",
		"subtitle": "System Settings → General",
		"valid": false,
		"mods": { "shift": { "subtitle": "System Settings", "variables":{"nestedPane":"general"} } }
	},'
    goBack='{
		"title": "Go Back",
		"subtitle": "System Settings",
		"icon": { "path": "images/'${mode}'/Settings.png" },
		"variables": { "nestedPane": "general" }
	},'

    [[ -z "${submenu}" ]] && goBack="${spacer}"

    cat << EOB
	{
		"title": "About",
		"subtitle": "System Settings → General → About",
		"arg": "x-apple.systempreferences:com.apple.SystemProfiler.AboutExtension",
		"icon": { "path": "images/${mode}/About.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "About Serial Number Memory Chip Legal Warranty Software Version Intel Apps"
	},
	{
		"title": "Software Update",
		"subtitle": "System Settings → General → Software Update",
		"arg": "x-apple.systempreferences:com.apple.Software-Update-Settings.extension",
		"icon": { "path": "images/${mode}/Software Update.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } }
	},
	{
		"title": "Storage",
		"subtitle": "System Settings → General → Storage",
		"arg": "x-apple.systempreferences:com.apple.settings.Storage",
		"icon": { "path": "images/${mode}/Storage.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } }
	},
	$(repeat $(( ( ${gridCols} - 3 % ${gridCols} ) % ${gridCols} - 2 )) echo ${spacer})
	{
		"title": "AppleCare & Warranty",
		"subtitle": "System Settings → General → AppleCare & Warranty",
		"arg": "x-apple.systempreferences:com.apple.Coverage-Settings.extension",
		"icon": { "path": "images/${mode}/AppleCare & Warranty.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "AppleCare & and Warranty Coverage Legal"
	},
	{
		"title": "Airdrop & Continuity",
		"subtitle": "System Settings → General → Airdrop & Continuity",
		"arg": "x-apple.systempreferences:com.apple.AirDrop-Handoff-Settings.extension",
		"icon": { "path": "images/${mode}/Airdrop & Handoff.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Airdrop & and Handoff AirPlay Continuity iPhone Mirroring Widgets"
	},
	{
		"title": "Autofill & Passwords",
		"subtitle": "System Settings → General → Autofill & Passwords",
		"arg": "x-apple.systempreferences:com.apple.Passwords-Settings.extension",
		"icon": { "path": "images/${mode}/Autofill & Passwords.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Autofill & and Passwords"
	},
	{
		"title": "Date & Time",
		"subtitle": "System Settings → General → Date & Time",
		"arg": "x-apple.systempreferences:com.apple.Date-Time-Settings.extension",
		"icon": { "path": "images/${mode}/Date & Time.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Date & and Time Clock"
	},
	{
		"title": "Language & Region",
		"subtitle": "System Settings → General → Language & Region",
		"arg": "x-apple.systempreferences:com.apple.Localization-Settings.extension",
		"icon": { "path": "images/${mode}/Language & Region.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Language & and Region"
	},
	{
		"title": "Login Items & Extensions",
		"subtitle": "System Settings → General → Login Items & Extensions",
		"arg": "x-apple.systempreferences:com.apple.LoginItems-Settings.extension",
		"icon": { "path": "images/${mode}/Login Items & Extensions.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Login Items & and Extensions Background App Activity"
	},
	{
		"title": "Sharing",
		"subtitle": "System Settings → General → Storage",
		"arg": "x-apple.systempreferences:com.apple.Sharing-Settings.extension",
		"icon": { "path": "images/${mode}/Sharing.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Sharing SSH SFTP SMB Samba AFP"
	},
	{
		"title": "Startup Disk",
		"subtitle": "System Settings → General → Startup Disk",
		"arg": "x-apple.systempreferences:com.apple.Startup-Disk-Settings.extension",
		"icon": { "path": "images/${mode}/Startup Disk.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } }
	},
	{
		"title": "Time Machine",
		"subtitle": "System Settings → General → Time Machine",
		"arg": "x-apple.systempreferences:com.apple.Time-Machine-Settings.extension",
		"icon": { "path": "images/${mode}/Time Machine.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Time Machine Backup Up Restore"
	},
	$(repeat $(( ( ${gridCols} - 7 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Device Management",
		"subtitle": "System Settings → General → Device Management",
		"arg": "x-apple.systempreferences:com.apple.Profiles-Settings.extension",
		"icon": { "path": "images/${mode}/Device Management.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Device Management Profiles"
	},
	{
		"title": "Transfer or Reset",
		"subtitle": "System Settings → General → Transfer or Reset",
		"arg": "x-apple.systempreferences:com.apple.Transfer-Reset-Settings.extension",
		"icon": { "path": "images/${mode}/Transfer or Reset.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"general"} } },
		"match": "Transfer or Reset Erase"
	},
	$(repeat $(( ( ${gridCols} - 2 % ${gridCols} ) % ${gridCols} - 1 )) echo ${spacer})
	${goBack}
EOB
}
function accessibility {
    spacer='{
		"title": "",
		"subtitle": "System Settings → Accessibility",
		"valid": false,
		"mods": { "shift": { "subtitle": "System Settings", "variables":{"nestedPane":"accessibility"} } }
	},'
    goBack='{
		"title": "Go Back",
		"subtitle": "System Settings",
		"icon": { "path": "images/'${mode}'/Settings.png" },
		"variables": { "nestedPane": "accessibility" }
	},'

    [[ -z "${submenu}" ]] && goBack="${spacer}"

    cat << EOB
	{
		"title": "VoiceOver",
		"subtitle": "System Settings → Accessibility → VoiceOver",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?VoiceOver",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Zoom",
		"subtitle": "System Settings → Accessibility → Zoom",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Zoom",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Hover Text",
		"subtitle": "System Settings → Accessibility → Hover Text",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?hoverText",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Display",
		"subtitle": "System Settings → Accessibility → Display",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Display",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } },
		"match": "Display Vision Text Size Shake Pointer Increase Reduce Contrast Transparency Invert Colours Colors Filters"
	},
	{
		"title": "Motion",
		"subtitle": "System Settings → Accessibility → Display",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Motion",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } },
		"match": "Motion Reduce Vehicle Cues Non-Blinking Cursor"
	},
	{
		"title": "Read & Speak",
		"subtitle": "System Settings → Accessibility → Read & Speak",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?SpokenContent",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } },
		"match": "Spoken Content Read & and Speak Pronunciations Language"
	},
	{
		"title": "Audio Descriptions",
		"subtitle": "System Settings → Accessibility → Audio Descriptions",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Descriptions",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	$(repeat $(( ( ${gridCols} - 7 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Voice Control",
		"subtitle": "System Settings → Accessibility → Voice Control",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?VoiceControl",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Keyboard",
		"subtitle": "System Settings → Accessibility → Keyboard",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Keyboard",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Pointer Control",
		"subtitle": "System Settings → Accessibility → Pointer Control",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?PointerControl",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } },
		"match": "Pointer Control Mouse Trackpad"
	},
	{
		"title": "Switch Control",
		"subtitle": "System Settings → Accessibility → Switch Control",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?SwitchControl",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	$(repeat $(( ( ${gridCols} - 4 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Hearing Devices",
		"subtitle": "System Settings → Accessibility → Hearing Devices",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Hearing",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Audio",
		"subtitle": "System Settings → Accessibility → Audio",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Audio",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } },
		"match": "Audio Background Sounds Headphone"
	},
	{
		"title": "RTT",
		"subtitle": "System Settings → Accessibility → RTT",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?RTT",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Subtitles and Captioning",
		"subtitle": "System Settings → Accessibility → Subtitles and Captioning",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Captions",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Live Captions",
		"subtitle": "System Settings → Accessibility → Live Captions",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?LiveCaptions",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Name Recognition",
		"subtitle": "System Settings → Accessibility → Name Recognition",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?NameRecognition",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	$(repeat $(( ( ${gridCols} - 6 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Live Speech",
		"subtitle": "System Settings → Accessibility → Live Speech",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?LiveSpeech",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Personal Voice",
		"subtitle": "System Settings → Accessibility → Personal Voice",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?PersonalVoice",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Vocal Shortcuts",
		"subtitle": "System Settings → Accessibility → Vocal Shortcuts",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?vocalShortcuts",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	$(repeat $(( ( ${gridCols} - 3 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Siri",
		"subtitle": "System Settings → Accessibility → Siri",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Siri",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	{
		"title": "Shortcut",
		"subtitle": "System Settings → Accessibility → Shortcut",
		"arg": "x-apple.systempreferences:com.apple.Accessibility-Settings.extension?Shortcut",
		"icon": { "path": "images/${mode}/Accessibility.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"accessibility"} } }
	},
	$(repeat $(( ( ${gridCols} - 2 % ${gridCols} ) % ${gridCols} - 1 )) echo ${spacer})
	${goBack}
EOB
}
function privacySecurity {
    # Local Network currently has no URL, Full Disk Access not working in 27.3

    spacer='{
		"title": "",
		"subtitle": "System Settings → Privacy & Security",
		"valid": false,
		"mods": { "shift": { "subtitle": "System Settings", "variables":{"nestedPane":"privacySecurity"} } }
	},'
    goBack='{
		"title": "Go Back",
		"subtitle": "System Settings",
		"icon": { "path": "images/'${mode}'/Settings.png" },
		"variables": { "nestedPane": "privacySecurity" }
	},'

    [[ -z "${submenu}" ]] && goBack="${spacer}"

    cat << EOB
	{
		"title": "Location Services",
		"subtitle": "System Settings → Privacy & Security → Location Services",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_LocationServices",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	$(repeat $(( ( ${gridCols} - 1 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Calendars",
		"subtitle": "System Settings → Privacy & Security → Calendars",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Calendars",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Contacts",
		"subtitle": "System Settings → Privacy & Security → Contacts",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Contacts",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Files and Folders",
		"subtitle": "System Settings → Privacy & Security → Files and Folders",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_FilesAndFolders",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Home",
		"subtitle": "System Settings → Privacy & Security → Home",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_HomeKit",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "HomeKit"
	},
	{
		"title": "Media & Apple Music",
		"subtitle": "System Settings → Privacy & Security → Media & Apple Music",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Media",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "Media & and Apple Music"
	},
	{
		"title": "Passkeys Access for Web Browsers",
		"subtitle": "System Settings → Privacy & Security → Passkeys Access for Web Browsers",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_PasskeyAccess",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Photos",
		"subtitle": "System Settings → Privacy & Security → Photos",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Photos",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Reminders",
		"subtitle": "System Settings → Privacy & Security → Reminders",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Reminders",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	$(repeat $(( ( ${gridCols} - 8 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Accessibility",
		"subtitle": "System Settings → Privacy & Security → Accessibility",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_AccessibilityApps",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "App Management",
		"subtitle": "System Settings → Privacy & Security → App Management",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_AppBundles",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Bluetooth",
		"subtitle": "System Settings → Privacy & Security → Bluetooth",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Bluetooth",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Camera",
		"subtitle": "System Settings → Privacy & Security → Camera",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Camera",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Developer Tools",
		"subtitle": "System Settings → Privacy & Security → Developer Tools",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_DevTools",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Focus",
		"subtitle": "System Settings → Privacy & Security → Focus",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Focus",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Local Network",
		"subtitle": "System Settings → Privacy & Security → Local Network",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Microphone",
		"subtitle": "System Settings → Privacy & Security → Microphone",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Microphone",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Motion & Fitness",
		"subtitle": "System Settings → Privacy & Security → Motion & Fitness",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Motion",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "Motion & and Fitness"
	},
	{
		"title": "Speech Recognition",
		"subtitle": "System Settings → Privacy & Security → Speech Recognition",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_SpeechRecognition",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	$(repeat $(( ( ${gridCols} - 10 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Automation",
		"subtitle": "System Settings → Privacy & Security → Automation",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Automation",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Full Disk Access",
		"subtitle": "System Settings → Privacy & Security → Full Disk Access",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_AllFiles",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Input Monitoring",
		"subtitle": "System Settings → Privacy & Security → Input Monitoring",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_ListenEvent",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Remote Desktop",
		"subtitle": "System Settings → Privacy & Security → Remote Desktop",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_RemoteDesktop",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Screen & System Audio Recording",
		"subtitle": "System Settings → Privacy & Security → Screen & System Audio Recording",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_ScreenCapture",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "Screen & and System Audio Recording"
	},
	{
		"title": "System & App Protection Override",
		"subtitle": "System Settings → Privacy & Security → System & App Protection Override",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Accessibility",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "System & and App Protection Override Device Control and Data Access Accessibility"
	},
	$(repeat $(( ( ${gridCols} - 6 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "Sensitive Content Warning",
		"subtitle": "System Settings → Privacy & Security → Sensitive Content Warning",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_NudityDetection",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Blocked Contacts",
		"subtitle": "System Settings → Privacy & Security → Blocked Contacts",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Blocklist",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Analytics & Improvements",
		"subtitle": "System Settings → Privacy & Security → Analytics & Improvements",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Analytics",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "Analytics & and Improvements"
	},
	{
		"title": "Apple Advertising",
		"subtitle": "System Settings → Privacy & Security → Apple Advertising",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_Advertising",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } },
		"match": "Apple Advertising Ads"
	},
	{
		"title": "Apple Intelligence Report",
		"subtitle": "System Settings → Privacy & Security → Apple Intelligence Report",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Privacy_AppleIntelligenceReport",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	$(repeat $(( ( ${gridCols} - 5 % ${gridCols} ) % ${gridCols} )) echo ${spacer})
	{
		"title": "FileVault",
		"subtitle": "System Settings → Privacy & Security → FileVault",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?FileVault",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Lockdown Mode",
		"subtitle": "System Settings → Privacy & Security → Lockdown Mode",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?LockdownMode",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Accessories",
		"subtitle": "System Settings → Privacy & Security → Accessories",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?Accessories",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	{
		"title": "Background Security Improvements",
		"subtitle": "System Settings → Privacy & Security → Background Security Improvements",
		"arg": "x-apple.systempreferences:com.apple.settings.PrivacySecurity.extension?SecurityImprovements",
		"icon": { "path": "images/${mode}/Privacy & Security.png" },
		"mods": { "shift": { "subtitle": "System Settings", "arg": "", "variables":{"nestedPane":"privacySecurity"} } }
	},
	$(repeat $(( ( ${gridCols} - 4 % ${gridCols} ) % ${gridCols} - 1 )) echo ${spacer})
	${goBack}
EOB
}

echo '{"preselect": "'${nestedPane}'", "items": ['
[[ -z "${submenu}" ]] && settings
[[ (-z "${submenu}" && "${showGeneral}" -eq 1) || "${submenu}" == "general" ]] && general
[[ (-z "${submenu}" && "${showAccessibility}" -eq 1) || "${submenu}" == "accessibility" ]] && accessibility
[[ (-z "${submenu}" && "${showPrivacySecurity}" -eq 1) || "${submenu}" == "privacySecurity" ]] && privacySecurity
echo ']}'
