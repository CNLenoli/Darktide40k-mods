return {
    -- Mod Details
    mod_name = {
        en = "StickyFingers",
        ["zh-cn"] = "自动交互",
      },
    mod_description = {
        en = "TOOK ALL THE AMMO! AGAIN!",
        ["zh-cn"] = "当你附近有可交互目标时，自动帮你进行交互动作",
      },
    
    -- ================ 交互设置 ================

        EnableAuto = {
            en = "Auto-Interact",
            ["zh-cn"] = "自动交互",
        },
        AutoGroup = {
            en = "Auto-Interact Options",
            ["zh-cn"] = "自动交互选项",
        },
        EnableAutoTooltip = {
            en = "Initiates interactions when in range, regardless of key inputs.",
            ["zh-cn"] = "进入交互范围时自动触发，无需按键操作。",
        },
        
        -- 医疗站配置
        MedStation = {
            en = "Medicae Stations",
            ["zh-cn"] = "自动使用医疗站",
        },
        MedThreshold = {
            en = "Maximum Health for Medicae Auto-Interact (%%)",  
            ["zh-cn"] = "自动医疗阈值", 
        },
        
        -- 交互类型分类
        Teammate = {
            en = "Teammate Actions",
            ["zh-cn"] = "自动救起队友",
    },
    TeammateRevive = {
        en = "倒下的队友",
    },
    TeammateRescue = {
        en = "捆着的队友",
    },
    TeammateLedge = {
        en = "坠崖的队友",
    },
    TeammateNet = {
        en = "被网的队友",
        },
        Mission = {
            en = "Mission Interactions",
            ["zh-cn"] = "自动进行任务相关交互（慎用）",
        },
        Mission_desc = {
            en = "Initiates interactions when in range, regardless of key inputs.",
            ["zh-cn"] = "当你附近有可交互的任务目标时，自动为你进行互动，包括自动拾取能量电池、真空罐之类的搬运罐子，所以谨慎开启此功能。",
        },
        Door = {
            en = "Doors",
            ["zh-cn"] = "自动开门",
        },
        DoorTooltip = {
            en = "Applies only to standard toggleable doors not required for mission progression.",
            ["zh-cn"] = "仅适用于非任务必需的普通开关门。",
        },
        DoorType = {
             en = "Allowed Door Actions",
     		 ["zh-cn"] = "允许与门互动",
        },
         Open = {
             en = "Open Only",
             ["zh-cn"] = "仅开门",
    },
    Close = {
        en = "Close Only",
		["zh-cn"] = "仅关门",
    },
    OpenClose = {
        en = "Open and Close",
		["zh-cn"] = "开门和关门",
    },
    Minigame = {
        en = "Hacking Minigames",
        ["zh-cn"] = "自动开始黑客小游戏",
    },
    MinigameTooltip = {
        en = "Applies only to entering the minigame after it has been planted.",
        ["zh-cn"] = "仅限已部署的黑客小游戏进入阶段。",
    },
    Luggable = {
        en = "Luggables",
        ["zh-cn"] = "自动拾取搬运物（抱桶减速、慎用）",
    }
 }