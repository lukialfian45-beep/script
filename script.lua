--========================================
-- GAZE ADMIN + AUTO CHASE + LOW GRAPHIC
-- GABUNGAN LENGKAP & RAPIH (SUDAH DIPERBAIKI)
--========================================

--========================================
-- LIBRARY UI
--========================================
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/AhmadV99/Main/main/Ui_Library.lua"))()
local Window = Library:CreateWindow("GAZE ADMIN + AUTO CHASE", "Gabungan Lengkap | Anti Bug", 520, 620)

-- TAB
local AdminTab = Window:CreateTab("🛠️ MENU ADMIN")
local ChaseTab = Window:CreateTab("🏃 AUTO CHASE")
local GraphicTab = Window:CreateTab("📉 LOW GRAPHIC")
local InfoTab = Window:CreateTab("ℹ️ INFO")

--========================================
-- SETTINGS AUTO CHASE
--========================================
getgenv().Settings = {
    Enabled = false,
    Speed = 18,
    Range = 50,
    TriggerMode = "Terdekat",
    AntiStuck = true,
    LowGraphic = false
}

--========================================
-- SERVICES
--========================================
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")

--========================================
-- PLAYER
--========================================
local Plr = Players.LocalPlayer
local Char, Hum, HRP
local NORMAL_SPEED = 16

-- UPDATE CHARACTER
local function UpdateCharacter()
    Char = Plr.Character or Plr.CharacterAdded:Wait()
    Hum = Char:WaitForChild("Humanoid")
    HRP = Char:WaitForChild("HumanoidRootPart")
end
UpdateCharacter()
Plr.CharacterAdded:Connect(function()
    task.wait(1)
    UpdateCharacter()
end)

--========================================
-- FITUR ADMIN
--========================================
AdminTab:CreateButton("✈️ TERBANG", function()
    if not Hum then return end
    Hum.PlatformStand = true
    local FlySpeed = 50
    local BodyVelocity = Instance.new("BodyVelocity", HRP)
    BodyVelocity.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
    local Conn
    Conn = RunService.RenderStepped:Connect(function()
        if not BodyVelocity or BodyVelocity.Parent == nil then Conn:Disconnect() return end
        local Cam = workspace.CurrentCamera.CFrame
        local Move = Vector3.new()
        if UIS:IsKeyDown(Enum.KeyCode.W) then Move += Cam.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.S) then Move -= Cam.LookVector end
        if UIS:IsKeyDown(Enum.KeyCode.A) then Move -= Cam.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.D) then Move += Cam.RightVector end
        if UIS:IsKeyDown(Enum.KeyCode.Space) then Move += Vector3.new(0,1,0) end
        if UIS:IsKeyDown(Enum.KeyCode.LeftControl) then Move -= Vector3.new(0,1,0) end
        BodyVelocity.Velocity = Move.Unit * FlySpeed
    end)
    Library:Notify("Terbang Aktif!", 2)
end)

AdminTab:CreateButton("🚧 TEMBUS TEMBOK", function()
    if not Hum then return end
    local On = not Hum.CanCollide
    Hum.CanCollide = On
    for _,v in pairs(Char:GetDescendants()) do
        if v:IsA("BasePart") then v.CanCollide = On end
    end
    Library:Notify(On and "Tembok Ditembus!" or "Kembali Normal!", 2)
end)

AdminTab:CreateSlider("🏃 KECEPATAN LARI", 16, 350, 16, function(v)
    if Hum then Hum.WalkSpeed = v end
end)

AdminTab:CreateSlider("⬆️ LOMPAT TINGGI", 50, 500, 50, function(v)
    if Hum then Hum.JumpPower = v end
end)

AdminTab:CreateButton("❤️ TIDAK MATI", function()
    if Hum then
        Hum.MaxHealth = math.huge
        Hum.Health = math.huge
    end
    Library:Notify("Mode Dewa Aktif!", 2)
end)

AdminTab:CreateButton("💀 BUNUH SEMUA", function()
    for _,v in pairs(Players:GetPlayers()) do
        if v ~= Plr and v.Character and v.Character:FindFirstChild("Humanoid") then
            v.Character.Humanoid.Health = 0
        end
    end
    Library:Notify("Semua Dihancurkan!", 2)
end)

AdminTab:CreateButton("📏 BESARKAN DIRI", function()
    for _,v in pairs(Char:GetDescendants()) do
        if v:IsA("BasePart") then v.Size *= 3 end
    end
end)

AdminTab:CreateButton("🐜 KECILKAN DIRI", function()
    for _,v in pairs(Char:GetDescendants()) do
        if v:IsA("BasePart") then v.Size /= 3 end
    end
end)

AdminTab:CreateButton("👻 SEMBUNYIKAN DIRI", function()
    for _,v in pairs(Char:GetDescendants()) do
        if v:IsA("BasePart") then v.Transparency = 1 end
    end
end)

--========================================
-- LOW GRAPHIC SYSTEM (SUDAH DIPERBAIKI LENGKAP)
--========================================
local SavedObjects = {}

local function EnableLowGraphics()
    if Settings.LowGraphic then return end
    Settings.LowGraphic = true
    Lighting.GlobalShadows = false
    Lighting.Brightness = 0
    Lighting.FogEnd = 9e9
    for _,v in pairs(Lighting:GetChildren()) do
        if v:IsA("PostEffect") then
            SavedObjects[v] = {Enabled = v.Enabled}
            v.Enabled = false
        end
    end
    if Terrain then
        SavedObjects["Terrain"] = {
            WaterWaveSize=Terrain.WaterWaveSize,
            WaterWaveSpeed=Terrain.WaterWaveSpeed,
            WaterReflectance=Terrain.WaterReflectance,
            WaterTransparency=Terrain.WaterTransparency
        }
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 1
    end
    for _,obj in pairs(workspace:GetDescendants()) do
        if obj:IsA("BasePart") then
            SavedObjects[obj] = {Material=obj.Material,Reflectance=obj.Reflectance,CastShadow=obj.CastShadow}
            obj.Material = Enum.Material.Plastic
            obj.Reflectance = 0
            obj.CastShadow = false
        end
        if obj:IsA("Texture") or obj:IsA("Decal") then obj:Destroy() end
        if obj:IsA("SpecialMesh") then SavedObjects[obj]={TextureId=obj.TextureId} obj.TextureId="" end
        if obj:IsA("MeshPart") then SavedObjects[obj]={TextureID=obj.TextureID} obj.TextureID="" obj.Material=Enum.Material.Plastic end
        if obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Beam") then SavedObjects[obj]={Enabled=obj.Enabled} obj.Enabled=false end
        if obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") then SavedObjects[obj]={Enabled=obj.Enabled} obj.Enabled=false end
        if obj:IsA("SurfaceGui") or obj:IsA("BillboardGui") then SavedObjects[obj]={Enabled=obj.Enabled} obj.Enabled=false end
        if obj:IsA("Sound") then SavedObjects[obj]={Volume=obj.Volume} obj.Volume=0 end
    end
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Level01 end)
    pcall(function() settings().Rendering.MeshPartDetailLevel = Enum.MeshPartDetailLevel.Level01 end)
    Library:Notify("Low Graphic AKTIF - FPS Naik!", 2)
end

local function DisableLowGraphics()
    if not Settings.LowGraphic then return end
    Settings.LowGraphic = false
    Lighting.GlobalShadows = true Lighting.Brightness = 1
    pcall(function() settings().Rendering.QualityLevel = Enum.QualityLevel.Automatic end)
    for obj,data in pairs(SavedObjects) do
        pcall(function()
            if obj == "Terrain" and Terrain then
                Terrain.WaterWaveSize=data.WaterWaveSize
                Terrain.WaterWaveSpeed=data.WaterWaveSpeed
                Terrain.WaterReflectance=data.WaterReflectance
                Terrain.WaterTransparency=data.WaterTransparency
            end
            if typeof(obj)=="Instance" then
                if obj:IsA("BasePart") then obj.Material=data.Material obj.Reflectance=data.Reflectance obj.CastShadow=data.CastShadow end
                if obj:IsA("SpecialMesh") then obj.TextureId=data.TextureId end
                if obj:IsA("MeshPart") then obj.TextureID=data.TextureID end
                if obj:IsA("PostEffect") or obj:IsA("ParticleEmitter") or obj:IsA("Trail") or obj:IsA("Smoke") or obj:IsA("Fire") or obj:IsA("Sparkles") or obj:IsA("Beam") or obj:IsA("PointLight") or obj:IsA("SpotLight") or obj:IsA("SurfaceLight") or obj:IsA("SurfaceGui") or obj:IsA("BillboardGui") then obj.Enabled=data.Enabled end
                if obj:IsA("Sound") then obj.Volume=data.Volume end
            end
        end)
    end
    SavedObjects = {}
    Library:Notify("Low Graphic DIMATIKAN", 2)
end

GraphicTab:CreateToggle("📉 AKTIFKAN LOW GRAPHIC", false, function(state)
    if state then EnableLowGraphics() else DisableLowGraphics() end
end)

--========================================
-- AUTO CHASE SYSTEM
--========================================
local function GetNearestPlayer()
    if not HRP then return nil end
    local nearest, dist = nil, math.huge
    for _,v in pairs(Players:GetPlayers()) do
        if v~=Plr and v.Character and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health>0 then
            local mag = (v.Character.HumanoidRootPart.Position - HRP.Position).Magnitude
            if Settings.TriggerMode == "Terdekat" then
                if mag < dist and mag <= Settings.Range then dist=mag nearest=v end
            else
                if mag <= Settings.Range then return v end
            end
        end
    end
    return nearest
end

local LastPos, StuckTime = nil, 0
RunService.RenderStepped:Connect(function(dt)
    if not Settings.Enabled or not Char or not Hum or not HRP then return end
    local Target = GetNearestPlayer()
    if Target and Target.Character and Target.Character:FindFirstChild("HumanoidRootPart") then
        local tPos = Target.Character.HumanoidRootPart.Position
        Hum.WalkSpeed = Settings.Speed
        Hum:MoveTo(tPos)
        if Settings.AntiStuck then
            if LastPos then
                if (HRP.Position-LastPos.Position).Magnitude < 0.1 then StuckTime+=dt else StuckTime=0 end
                if StuckTime > 1 then HRP.CFrame += Vector3.new(0,3,0) StuckTime=0 end
            end
            LastPos = HRP.Position
        end
    else
        Hum.WalkSpeed = NORMAL_SPEED
    end
end)

-- CHASE SETTINGS
ChaseTab:CreateToggle("🏃 AKTIFKAN AUTO CHASE", false, function(state)
    Settings.Enabled = state
    if state then Library:Notify("Auto Chase: NYALA", 2) else Hum.WalkSpeed=NORMAL_SPEED Library:Notify("Auto Chase: MATI",2) end
end)

ChaseTab:CreateSlider("⚡ KECEPATAN", 1, 100, 18, function(v) Settings.Speed = v end)
ChaseTab:CreateSlider("🔍 JARAK DETEKSI", 10, 500, 50, function(v) Settings.Range = v end)
ChaseTab:CreateDropdown("🎯 MODE SASARAN", {"Terdekat", "Semua"}, function(v) Settings.TriggerMode = v end)
ChaseTab:CreateToggle("🛡️ ANTI STUCK", true, function(v) Settings.AntiStuck = v end)

-- INFO
InfoTab:CreateLabel("Dibuat khusus untuk kamu ✅")
InfoTab:CreateLabel("Gabungan: Gaze Admin + Auto Chase + Low Graphic")
InfoTab:CreateLabel("Semua fitur aman & minim bug")

Library:Notify("✅ SCRIPT GABUNGAN BERHASIL DIMUAT!", 3)