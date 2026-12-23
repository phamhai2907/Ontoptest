-- [nokey] key line removed — copy giống 100% nguyên bản, chỉ bỏ getgenv().script_key
getgenv().Script = "Auto Bounty"
getgenv().autoexec = true
getgenv().Config = {
    ["UsePortalTP"] = false,
    ["GravityTP"] = false,
    ["infRange"] = true,
    ["ResetCD"] = true,
    ["Hop API"] = true,
    ["EquipItem"] = "Pilot Helmet",
    ["AutoOptimizeSpeed"] = true,
    ["BlingDistance"] = 60,
    ["SpinDistance"] = 10,
    ["yHightDistance"] = 0,
    ["SkyHopHeight"] = 2000,
    ["SafeCoolDown"] = {
        ["Enabled"] = false,
        ["HightDistance"] = 500,
    },
    ["WaitForAllSkillCD"] = false,
    ["FastAttack"] = true,
    ["transform"] = false,
    ["FruitM1"] = false,
    ["FruitInstantKill"] = false,
    ["ModeGhost"] = false,
    ["GunAim"] = true,
    ["AutoShoot"] = true,
    ["PredictionAim"] = false,
    ["SpinLock"] = "Body",
    ["SoruDame"] = true,
    ["autoEnableV3"] = true,
    ["Custom Health"] = true,
    ["Health"] = 9999999999,
    ["TurnOnV4"] = true,
    ["Observation"] = true,
    ["Select Sea"] = "Sea 3",
    ["HopRegion"] = "singapore",
    ["Bounty Find"] = "30000000",
    ["HopServerLowPing"] = {
        ["Enabled"] = false,
        ["PingMs"] = 250
    },
    ["avoidPlayerV4"] = {
        ["Enabled"] = false,
        ["TransformRace"] = {"Shark", "Cyborg", "Draco"}
    },
    ["avoidRace"] = {
        ["Enabled"] = false,
        ["Race"] = {"Shark"}
    },
    ["SinglePlayer"] = {
        ["Enabled"] = false,
        ["TargetName"] = ""
    },
    ["SkipIfUse"] = { 
        ["Kitsune-Kitsune"] = true,
        ["Buddha-Buddha"]   = true,
        ["Yeti-Yeti"]   = true,
        ["Gas-Gas"]   = true

    },
    ["HideUI"] = true,
    ["BoostFps"] = false,
    ["RemoveSkillEffects"] = false,
    ["BlackScreen"] = false,
    ["Webhook"] = {
        ["Enabled"] = true,
        ["Url"] = ""
    },
    ["Message"] = {
        ["Enabled"] = true,
        ["Delay"] = 30,
        ["PriorityList"] = {
            "Meyy Hub Best Auto Bounty",
            "Better luck next round!",
            "Meyy Hub on top!"
        }
    },
    ["Melee"] = {
        ["Enable"] = true,
        ["Z"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0, ["Priority"] = 2, ["Count"] = 30, ["CountInterval"] = 0.005},
        ["X"] = {["Enable"] = false, ["HoldTime"] = 0, ["DelayChange"] = 0.5, ["Priority"] = 7, ["Count"] = 30, ["CountInterval"] = 0.005},
        ["C"] = {["Enable"] = false, ["HoldTime"] = 0, ["DelayChange"] = 1.25, ["Priority"] = 8, ["Count"] = 30, ["CountInterval"] = 0.005}
    },
    ["Sword"] = {
        ["Enable"] = true,
        ["Z"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0.2, ["Priority"] = 1, ["Count"] = 20, ["CountInterval"] = 0.005},
        ["X"] = {["Enable"] = false, ["HoldTime"] = 0, ["DelayChange"] = 0, ["Priority"] = 9, ["Count"] = 20, ["CountInterval"] = 0.005}
    },
    ["Gun"] = {
        ["Enable"] = false,
        ["GunMode"] = false,
        ["Z"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0, ["Priority"] = 11, ["Count"] = 20, ["CountInterval"] = 0.005},
        ["X"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0, ["Priority"] = 10, ["Count"] = 20, ["CountInterval"] = 0.005}
    },
    ["Fruit"] = {
        ["Enable"] = false,
        ["Z"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0.2, ["Priority"] = 5, ["Count"] = 20, ["CountInterval"] = 0.005},
        ["X"] = {["Enable"] = true, ["HoldTime"] = 0.5, ["DelayChange"] = 0.2, ["Priority"] = 2, ["Count"] = 20, ["CountInterval"] = 0.005},
        ["C"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0.1, ["Priority"] = 6, ["Count"] = 20, ["CountInterval"] = 0.005},
        ["V"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0.3, ["Priority"] = 0, ["Count"] = 10, ["CountInterval"] = 0.005},
        ["F"] = {["Enable"] = true, ["HoldTime"] = 0, ["DelayChange"] = 0.1, ["Priority"] = 4, ["Count"] = 20, ["CountInterval"] = 0.005}
    }
}
getgenv().Team = "Pirates"
loadstring(game:HttpGet("http://naa.meyy.site/loader"))()