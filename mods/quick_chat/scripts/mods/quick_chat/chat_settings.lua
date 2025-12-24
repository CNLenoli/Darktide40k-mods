--[[
    You can add your custom chat messages by editing this file.
    Each setting must follow the template below.

    {
        id = "<id>",
        title = "<title>",
        message = "<message>"
    },

    id      -- Unique string that does not duplicate others. Use "_" (underscore) instead of " " (space) .
    title   -- Text that appears on the option menu.
    message -- Text that you want to send. If you use a table (array), a message is randomly selected from it.

    You can use "[name]" as a place holder.
    It will be replaced by the character name of the player who triggered the event.
]]

-- The following settings are just examples. Feel free to remove or edit them.

return {
    {
        id = "alert_daemonhost",
        title = "Daemonhost",
        message = {
            "恶魔宿主 不要打醒 |Daemonhost!do not wake it",
            "I sense a Daemonhost!",
            "I think I hear a Daemonhost?",
            "Oh hel… It's a Daemonhost!",
            "Stay alert! A Daemonhost!",
            "Throne… It's a fragging Daemonhost!",
        }
    },
    {
        id = "alert_need_help",
        title = "Need Help",
        message = "麻烦帮一把感谢 |I need help!"
    },
    {
        id = "alert_stay_together",
        title = "Stay Together",
        message = "抱团吧 | Close up! Stay together!"
    },
    {
        id = "greeting_good_game",
        title = "Good Game",
        message = "ggwp"
    },
    {
        id = "greeting_player_joined",
        title = "Greeting",
        message = "欢迎[name] |Hi [name]"
    },
    {
        id = "response_yes",
        title = "Yes",
        message = "Yes",
    },
    {
        id = "response_no",
        title = "No",
        message = "No"
    },
    {
        id = "response_sorry",
        title = "Sorry",
        message = "Sorry"
    },
    {
        id = "deploy_med_self",
        title = "Deploy Med (self)",
        message = "医疗包交了记得吃 | Medi-pack downed"
    },
    {
        id = "deploy_med_others",
        title = "Deploy Med (others)",
        message = "[name]放了医疗包记得吃 | [name] deployed a medi-pack"
    },
    {
        id = "deploy_ammo_self",
        title = "Deploy Ammo (self)",
        message = "弹药包交了记得吃 |Ammo crate downed"
    },
    {
        id = "deploy_ammo_others",
        title = "Deploy Ammo (others)",
        message = "[name]放了弹药包记得吃 | [name] deployed an ammo crate"
    },
}