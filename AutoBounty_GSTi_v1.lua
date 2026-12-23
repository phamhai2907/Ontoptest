--[[
    Giao-su-Ti Auto Bounty v1.0 (Blox Fruits, Sea 3)
    - Không key, không loader, chạy local 100%
    - Tự tìm player gần nhất -> teleport tới -> đánh -> hồi máu -> server hop khi hết người
]]

-- ====== CONFIG ======
local CONFIG = {
    HopWhenEmpty     = true,    -- hết người để farm thì hop server
    MaxDistance      = 5000,    -- bỏ qua player xa hơn
    AutoKen          = true,    -- bật Observation haki
    AutoBuso         = true,    -- bật Armament haki
    UseMelee         = true,    -- đánh tay + combo M1
    AttackDelay      = 0.25,    -- giây giữa các cú đánh
    HealBelowPercent = 40,      -- máu dưới 40% thì né rồi hồi
}

-- ====== SERVICES ======
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local LocalPlayer = Players.LocalPlayer

-- ====== HELPERS ======
local function getChar()
    local c = LocalPlayer.Character
    return (c and c:FindFirstChild("Humanoid") and c:FindFirstChild("HumanoidRootPart")) and c or nil
end

local function isInCombatEnemy(plr)
    local c = plr.Character
    if not c then return false end
    local hum = c:FindFirstChildOfClass("Humanoid")
    return hum and hum.Health > 0 and not c:FindFirstChild("InSafeZone")
end

local function listEnemies()
    local out = {}
    local me = getChar()
    if not me then return out end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and isInCombatEnemy(plr) then
            local c = plr.Character
            local dist = (c.HumanoidRootPart.Position - me.HumanoidRootPart.Position).Magnitude
            if dist <= CONFIG.MaxDistance then
                table.insert(out, {plr = plr, dist = dist})
            end
        end
    end
    table.sort(out, function(a, b) return a.dist < b.dist end)
    return out
end

-- ====== HAKI ======
local function enableKen()
    if not CONFIG.AutoKen then return end
    pcall(function()
        local rem = game:GetService("ReplicatedStorage").Remotes
        local ken = LocalPlayer.Character:FindFirstChild("Observation")
        if ken and not ken.Value then
            rem:FindFirstChild("Ken"):FireServer(true)
        end
    end)
end

local function enableBuso()
    if not CONFIG.AutoBuso then return end
    pcall(function()
        local rem = game:GetService("ReplicatedStorage").Remotes
        local buso = LocalPlayer.Character:FindFirstChild("Armament")
        if buso and not buso.Value then
            rem:FindFirstChild("Buso"):FireServer(true)
        end
    end)
end

-- ====== ATTACK ======
local function attack(enemyRoot)
    -- Đưa camera nhìn về enemy (để M1 đánh trúng)
    local cam = workspace.CurrentCamera
    cam.CFrame = CFrame.lookAt(cam.CFrame.Position, enemyRoot.Position)
    -- Giả lập click chuột trái
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
    task.wait(CONFIG.AttackDelay)
    VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
end

-- ====== HEAL ======
local function needsHeal()
    local c = getChar()
    if not c then return false end
    local hum = c:FindFirstChildOfClass("Humanoid")
    return (hum.Health / hum.MaxHealth) * 100 < CONFIG.HealBelowPercent
end

-- ====== SERVER HOP ======
local function hopServer()
    pcall(function()
        local servers = HttpService:JSONDecode(game:HttpGet(
            "https://games.roblox.com/v1/games/2753915549/servers/Public?sortOrder=Asc&limit=100"
        ))
        for _, s in ipairs(servers.data) do
            if s.playing < s.maxPlayers and s.id ~= game.JobId then
                TeleportService:TeleportToPlaceInstance(2753915549, s.id, LocalPlayer)
                return
            end
        end
    end)
end

-- ====== MAIN LOOP ======
print("[GS-Ti] Auto Bounty khởi động ✅")
spawn(function()
    while task.wait(0.1) do
        local ok, err = pcall(function()
            local c = getChar()
            if not c then return end
            enableKen(); enableBuso()

            if needsHeal() then
                -- chạy ra xa để hồi
                local hum = c:FindFirstChildOfClass("Humanoid")
                hum:Move(Vector3.new(0, 0, -1), true)
                task.wait(1)
                return
            end

            local enemies = listEnemies()
            if #enemies == 0 then
                if CONFIG.HopWhenEmpty then
                    print("[GS-Ti] Không còn player hợp lệ -> hop server 🚀")
                    hopServer()
                    task.wait(3)
                end
                return
            end

            local target = enemies[1].plr
            local tChar = target.Character
            local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
            if not tRoot then return end

            -- Teleport tới gần target (khoảng 8 studs, không dính xác định fly)
            c.HumanoidRootPart.CFrame = tRoot.CFrame * CFrame.new(0, 3, 8)
            task.wait(0.05)
            attack(tRoot)
        end)
        if not ok then warn("[GS-Ti] Lỗi loop:", err) task.wait(1) end
    end
end)
