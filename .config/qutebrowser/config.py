config.load_autoconfig(False)

config.set("content.cookies.accept", "all", "chrome-devtools://*")

config.set("content.cookies.accept", "all", "devtools://*")

config.set("content.headers.accept_language", "", "https://matchmaker.krunker.io/*")

config.set(
    "content.headers.user_agent",
    "Mozilla/5.0 ({os_info}; rv:136.0) Gecko/20100101 Firefox/139.0",
    "https://accounts.google.com/*",
)

config.set("content.images", True, "chrome-devtools://*")

config.set("content.images", True, "devtools://*")

config.set("content.javascript.enabled", True, "chrome-devtools://*")

config.set("content.javascript.enabled", True, "devtools://*")

config.set("content.javascript.enabled", True, "chrome://*/*")

config.set("content.javascript.enabled", True, "qute://*/*")

config.set(
    "content.local_content_can_access_remote_urls",
    True,
    "file:///home/bob/.local/share/qutebrowser/userscripts/*",
)

config.set(
    "content.local_content_can_access_file_urls",
    False,
    "file:///home/bob/.local/share/qutebrowser/userscripts/*",
)

c.auto_save.session = True

config.bind("m", "spawn open {url}")

config.bind("M", "hint links spawn open {hint-url}")

config.set("colors.webpage.darkmode.enabled", False, "*://*.youtube.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.youtube-nocookie.com/*")
print("Webpage dark mode for YouTube: DISABLED (use YouTube's native dark theme)")

config.set("colors.webpage.darkmode.enabled", False, "*://github.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.github.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://github.dev/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.github.dev/*")
config.set("colors.webpage.darkmode.enabled", False, "*://github.io/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.github.io/*")
config.set("colors.webpage.darkmode.enabled", False, "*://githubusercontent.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.githubusercontent.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://githubassets.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.githubassets.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://githubapp.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.githubapp.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://githubstatus.com/*")
config.set("colors.webpage.darkmode.enabled", False, "*://*.githubstatus.com/*")
print("Webpage dark mode for GitHub: DISABLED (use GitHub's native theme)")

# --- File handler ---
config.set("fileselect.handler", "default")

# Toggle dark mode and reload the page automatically
config.bind("td", "config-cycle colors.webpage.darkmode.enabled true false ;; reload")
