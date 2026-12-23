--[[
    Giao-su-Ti Auto Bounty v2.0 (Blox Fruits, Sea 3)
    - Không key, không loader, chạy local 100%
    - v2: tự dò remote + in thông tin chẩn đoán để sửa lỗi
]]

-- ====== CONFIG ======
local CONFIG = {
    DEBUG            = true,    -- in chi tiet de tinh chinh
    HopWhenEmpty     = true,
    MaxDistance      = 5000,
    AttackDelay      = 0.25,
    HealBelowPercent = 40,
    TeleportOffset   = CFrame.new(0, 3, 8),
    PlaceId          = 2753915549,
}

-- ====== SERVICES ======
local Players = game:GetService("Players")
local HttpService = game:GetService("HttpService")
local TeleportService = game:GetService("TeleportService")
local VirtualUser = game:GetService("VirtualUser")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

local function dbg(...)
    if CONFIG.DEBUG then print("[GS-Ti]", ...) end
end

-- ====== CHARACTER HELPERS ======
local function getChar()
    local c = LocalPlayer.Character
    if c and c:FindFirstChild("Humanoid") and c:FindFirstChild("HumanoidRootPart") then
        return c
    end
    return nil
end

-- ====== DEBUG: LIET KE REMOTE (chay 1 lan) ======
task.spawn(function()
    dbg("== SCAN Remotes trong ReplicatedStorage ==")
    for _, obj in ipairs(ReplicatedStorage:GetDescendants()) do
        if obj:IsA("RemoteEvent") or obj:IsA("RemoteFunction") or obj:IsA("UnreliableRemoteEvent") then
            local n = obj.Name:lower()
            if n:find("ken") or n:find("buso") or n:find("haki") or n:find("observ")
               or n:find("combat") or n:find("attack") or n:find("melee") then
                dbg("Remote ung vien:", obj:GetFullName())
            end
        end
    end
    dbg("== PlayerGui keys ==")
    local pg = LocalPlayer:FindFirstChild("PlayerGui")
    if pg then
        for _, g in ipairs(pg:GetChildren()) do dbg("Gui:", g.Name) end
    end
end)

-- ====== HAKI: thu nhieu duong dan ======
local function setHaki(kind, on)
    local done = false
    -- Duong 1: Remotes tuong minh
    pcall(function()
        local rs = ReplicatedStorage
        local paths = {
            rs:FindFirstChild("Remotes"),
            rs:FindFirstChild("Modules") and rs.Modules:FindFirstChild("Net"),
            rs:FindFirstChild("Packages") and rs.Packages:FindFirstChild("Net"),
        }
        for _, root in ipairs(paths) do
            if root then
                local r = root:FindFirstChild(kind)
                if r and (r:IsA("RemoteEvent") or r:IsA("RemoteFunction")) then
                    if r:IsA("RemoteEvent") then r:FireServer(on) else r:InvokeServer(on) end
                    done = true
                    return
                end
            end
        end
    end)
    -- Duong 2: nhan phim M (Ken) / J (Buso) bang VirtualInputManager
    if not done then
        pcall(function()
            local key = (kind == "Ken") and "m" or "j"
            VirtualInputManager:SendKeyEvent(true, key, false, game)
            task.wait(0.05)
            VirtualInputManager:SendKeyEvent(false, key, false, game)
            done = true
        end)
    end
    dbg("setHaki", kind, on, "done =", done)
end

-- ====== ATTACK: nhieu phuong phap ======
local function attack(enemyRoot)
    local cam = workspace.CurrentCamera
    if cam and enemyRoot then
        cam.CFrame = CFrame.lookAt(cam.CFrame.Position, enemyRoot.Position)
    end
    -- Phuong phap 1: click chuot
    pcall(function()
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, true, game, 1)
        task.wait(0.03)
        VirtualInputManager:SendMouseButtonEvent(0, 0, 0, false, game, 1)
    end)
    -- Phuong phap 2: giu phim M1 (dung khi dung laptop/keyboard)
    -- CMT neu click da hoat dong: VirtualUser:ClickPosition(500, 500)
end

-- ====== ENEMIES ======
local function listEnemies()
    local myChar = getChar()
    if not myChar then return {} end
    local myRoot = myChar.HumanoidRootPart
    local out = {}
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer then
            local c = plr.Character
            if c then
                local hum = c:FindFirstChildOfClass("Humanoid")
                local root = c:FindFirstChild("HumanoidRootPart")
                if hum and hum.Health > 0 and root then
                    local dist = (root.Position - myRoot.Position).Magnitude
                    if dist <= CONFIG.MaxDistance then
                        table.insert(out, {plr = plr, dist = dist})
                    end
                end
            end
        end
    end
    table.sort(out, function(a, b) return a.dist < b.dist end)
    return out
end

local function needsHeal()
    local c = getChar()
    if not c then return false end
    local hum = c.Humanoid
    return (hum.Health / hum.MaxHealth) * 100 < CONFIG.HealBelowPercent
end

-- ====== HOP ======
local function hopServer()
    pcall(function()
        local url = ("https://games.roblox.com/v1/games/%d/servers/Public?sortOrder=Asc&limit=100")
            :format(CONFIG.PlaceId)
        local servers = HttpService:JSONDecode(game:HttpGet(url))
        for _, s in ipairs(servers.data) do
            if s.playing < s.maxPlayers and s.id ~= game.JobId then
                dbg("Hop ->", s.id, "players:", s.playing)
                TeleportService:TeleportToPlaceInstance(CONFIG.PlaceId, s.id, LocalPlayer)
                return
            end
        end
    end)
end

-- ====== MAIN ======
print("[GS-Ti] Auto Bounty v2 khoi dong ✅")
setHaki("Ken", true)
setHaki("Buso", true)

task.spawn(function()
    while task.wait(0.1) do
        local ok, err = pcall(function()
            local c = getChar()
            if not c then return end

            if needsHeal() then
                c.Humanoid:Move(Vector3.new(0, 0, -1), true)
                task.wait(1)
                return
            end

            local enemies = listEnemies()
            if #enemies == 0 then
                if CONFIG.HopWhenEmpty then
                    dbg("Khong con player hop le -> hop server")
                    hopServer()
                    task.wait(3)
                end
                return
            end

            local target = enemies[1].plr
            local tChar = target.Character
            local tRoot = tChar and tChar:FindFirstChild("HumanoidRootPart")
            if not tRoot then return end

            dbg("Tan cong:", target.Name, "dist:", math.floor(enemies[1].dist))
            c.HumanoidRootPart.CFrame = tRoot.CFrame * CONFIG.TeleportOffset
            task.wait(0.05)
            attack(tRoot)
        end)
        if not ok then warn("[GS-Ti] Loi loop:", err) task.wait(1) end
    end
end)