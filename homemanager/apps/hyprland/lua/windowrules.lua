hl.window_rule({ match = { class = "com.rtosta.zapzap" }, workspace = "6" })
hl.window_rule({ match = { class = "thunderbird" }, workspace = "3" })
hl.window_rule({ match = { class = "firefox" }, workspace = "2" })
hl.window_rule({ match = { class = "org.kde.okular" }, workspace = "4" })

hl.window_rule({ match = { class = "firefox" }, opacity = "1.0 override 1.0 override" })
hl.window_rule({ match = { class = "discord" }, opacity = "1.0 override 1.0 override" })
hl.window_rule({ match = { class = "org.kde.okular" }, opacity = "1.0 override 1.0 override" })
hl.window_rule({ match = { class = "darktable" }, opacity = "1.0 override 1.0 override" })

hl.window_rule({
    name = "firefox-pip",
    match = { class = "firefox", title = "Picture-in-Picture" },
    float = true,
    size = { "monitor_w*0.3", "monitor_h*0.3" },
    move = { "monitor_w*0.69", "monitor_h*0.69" },
})
