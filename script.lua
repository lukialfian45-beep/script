-- ========================================
-- GAZE ADMIN + AUTO CHASE + LOW GRAPHIC
-- MENU TAB DI SEBELAH KIRI | MINI KECIL
-- ========================================

-- LIBRARY DENGAN MENU KIRI (DIPERKECIL)
local Library = {}
function Library:CreateWindow(Judul,Info,Lebar,Tinggi)
    local ScreenGui = Instance.new("ScreenGui")
    ScreenGui.ResetOnSpawn = false
    ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
    ScreenGui.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    -- WINDOW UTAMA (DIPERKECIL)
    local Main = Instance.new("Frame")
    Main.Size = UDim2.new(0,Lebar,0,Tinggi)
    Main.Position = UDim2.new(0.5,-Lebar/2,0.5,-Tinggi/2)
    Main.BackgroundColor3 = Color3.fromRGB(245, 245, 245)
    Main.BorderSizePixel = 2
    Main.BorderColor3 = Color3.fromRGB(40, 120, 255)
    Main.Parent = ScreenGui
    
    -- JUDUL (KECIL)
    local JudulFr = Instance.new("TextLabel")
    JudulFr.Size = UDim2.new(1,0,0,24)
    JudulFr.BackgroundColor3 = Color3.fromRGB(40, 120, 255)
    JudulFr.Text = Judul
    JudulFr.Font = Enum.Font.GothamBold
    JudulFr.TextSize = 12
    JudulFr.TextColor3 = Color3.new(1,1,1)
    JudulFr.Parent = Main
    
    -- INFO
    local InfoFr = Instance.new("TextLabel")
    InfoFr.Size = UDim2.new(1,0,0,16)
    InfoFr.Position = UDim2.new(0,0,0,24)
    InfoFr.BackgroundTransparency = 1
    InfoFr.Text = Info
    InfoFr.Font = Enum.Font.Gotham
    InfoFr.TextSize = 9
    InfoFr.TextColor3 = Color3.fromRGB(60,60,60)
    InfoFr.Parent = Main
    
    -- ========================================
    -- MENU TAB DI SEBELAH KIRI (LEBIH KECIL)
    -- ========================================
    local SideBar = Instance.new("Frame")
    SideBar.Size = UDim2.new(0,80,1,-40) -- Lebar sidebar diperkecil jadi 80px
    SideBar.Position = UDim2.new(0,3,0,40)
    SideBar.BackgroundColor3 = Color3.fromRGB(220,220,220)
    SideBar.Parent = Main
    
    -- AREA ISI MENU (DISESUAIKAN)
    local Content = Instance.new("Frame")
    Content.Size = UDim2.new(1,-90,1,-48)
    Content.Position = UDim2.new(0,85,0,42)
    Content.BackgroundColor3 = Color3.fromRGB(230,230,230)
    Content.Parent = Main
    
    local Windows = {Tabs={},Content=Content,SideBar=SideBar}
    function Windows:CreateTab(Nama)
        -- TOMBOL TAB DI SIDEBAR KIRI (KECIL)
        local Btn = Instance.new("TextButton")
        Btn.Size = UDim2.new(0.92,0,0,30)
        Btn.Position = UDim2.new(0.04,0,0,#Windows.Tabs*32,0)
        Btn.BackgroundColor3 = Color3.fromRGB(200,200,200)
        Btn.Text = Nama
        Btn.Font = Enum.Font.GothamBold
        Btn.TextSize = 10
        Btn.TextColor3 = Color3.new(0,0,0)
        Btn.AutoButtonColor = false
        Btn.TextWrapped = true
        Btn.Parent = Windows.SideBar
        
        -- KOTAK ISI FITUR
        local TabCont = Instance.new("Frame")
        TabCont.Size = UDim2.new(1,0,1,0)
        TabCont.BackgroundTransparency = 1
        TabCont.Visible = false
        TabCont.Parent = Windows.Content
        
        -- GANTI MENU SAAT DI KLIK
        Btn.MouseButton1Click:Connect(function()
            for _,t in pairs(Windows.Tabs) do 
                t.Cont.Visible=false 
                t.Btn.BackgroundColor3=Color3.fromRGB(200,200,200) 
            end
            TabCont.Visible=true
            Btn.BackgroundColor3=Color3.fromRGB(40,120,255)
        end)
        
        -- TAB PERTAMA LANGSUNG TAMPIL
        if #Windows.Tabs==0 then 
            TabCont.Visible=true 
            Btn.BackgroundColor3=Color3.fromRGB(40,120,255) 
        end
        
        table.insert(Windows.Tabs,{Btn=Btn,Cont=TabCont})
        
        -- FUNGSI TOMBOL & SLIDER (SEMUA DIPERKECIL)
        local Tab = {}
        function Tab:CreateButton(Teks,Fungsi)
            local B = Instance.new("TextButton")
            B.Size = UDim2.new(0.96,0,0,28)
            B.Position = UDim2.new(0.02,0,0,#TabCont:GetChildren()*30)
            B.BackgroundColor3 = Color3.fromRGB(40,120,255)
            B.Text = Teks
            B.Font = Enum.Font.GothamBold
            B.TextSize = 11
            B.TextColor3 = Color3.new(1,1,1)
            B.AutoButtonColor = false
            B.TextWrapped = true
            B.Parent = TabCont
            B.MouseButton1Click:Connect(Fungsi)
        end
        function Tab:CreateSlider(Teks,Min,Mul,Awal,Fungsi)
            local L = Instance.new("TextLabel")
            L.Size = UDim2.new(0.96,0,0,18)
            L.Position = UDim2.new(0.02,0,0,#TabCont:GetChildren()*30)
            L.BackgroundTransparency = 1
            L.Text = Teks.." : "..Awal
            L.Font = Enum.Font.Gotham
            L.TextSize = 10
            L.TextColor3 = Color3.new(0,0,0)
            L.TextXAlignment = Enum.TextXAlignment.Left
            L.TextWrapped = true
            L.Parent = TabCont
            
            local B = Instance.new("Frame")
            B.Size = UDim2.new(0.96,0,0,22)
            B.Position = UDim2.new(0.02,0,0,#TabCont:GetChildren()*30+18)
            B.BackgroundColor3 = Color3.fromRGB(200,200,200)
            B.Text = ""
            B.AutoButtonColor = false
            B.Parent = TabCont
            
            local Isi = Instance.new("Frame")
            Isi.Size = UDim2.new((Awal-Min)/(Mul-Min),0,1,0)
            Isi.BackgroundColor3 = Color3.fromRGB(40,120,255)
            Isi.Parent = B
            
            B.InputBegan:Connect(function(i)
                if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
                    local Con; Con = game:GetService("RunService").RenderStepped:Connect(function()
                        local Pos = game:GetService("UserInputService"):GetMouseLocation().X - B.AbsolutePosition.X
                        local Nilai = math.floor(math.clamp(Min + (Pos/B.AbsoluteSize.X)*(Mul-Min),Min,Mul))
                        L.Text = Teks.." : "..Nilai
                        Isi.Size = UDim2.new((Nilai-Min)/(Mul-Min),0,1,0)
                        Fungsi(Nilai)
                    end)
                    game:GetService("UserInputService").InputEnded:Connect(function(i)
                        if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then Con:Disconnect() end
                    end)
                end
            end)
        end
        function Tab:CreateToggle(Teks,Awal,Fungsi)
            local B = Instance.new("TextButton")
            B.Size = UDim2.new(0.96,0,0,28)
            B.Position = UDim2.new(0.02,0,0,#TabCont:GetChildren()*30)
            B.BackgroundColor3 = Awal and Color3.fromRGB(30,160,30) or Color3.fromRGB(200,200,200)
            B.Text = Teks.." : "..(Awal and "NYALA" or "MATI")
            B.Font = Enum.Font.GothamBold
            B.TextSize = 11
            B.TextColor3 = Color3.new(0,0,0)
            B.AutoButtonColor = false
            B.TextWrapped = true
            B.Parent = TabCont
            local Nyala = Awal
            B.MouseButton1Click:Connect(function()
                Nyala = not Nyala
                B.BackgroundColor3 = Nyala and Color3.fromRGB(30,160,30) or Color3.fromRGB(200,200,200)
                B.Text = Teks.." : "..(Nyala and "NYALA" or "MATI")
                Fungsi(Nyala)
            end)
        end
        return Tab
    end
    return Windows
end
function Library:Notify(Teks,Waktu)
    local Notif = Instance.new("Frame")
    Notif.Size = UDim2.new(0,200,0,36)
    Notif.Position = UDim2.new(1,-220,1,-50)
    Notif.BackgroundColor3 = Color3.fromRGB(245,245,245)
    Notif.BorderSizePixel = 2
    Notif.BorderColor3 = Color3.fromRGB(40,120,255)
    Notif.Parent = game:GetService("CoreGui") or game:GetService("Players").LocalPlayer:WaitForChild("PlayerGui")
    
    local T = Instance.new("TextLabel")
    T.Size = UDim2.new(1,0,1,0)
    T.BackgroundTransparency = 1
    T.Text = Teks
    T.Font = Enum.Font.GothamBold
    T.TextSize = 10
    T.TextColor3 = Color3.new(0,0,0)
    T.TextWrapped = true
    T.Parent = Notif
    game:GetService("TweenService"):Create(Notif,TweenInfo.new(Waktu or 2),{Position=UDim2.new(1,-220,1,10)}):Play()
    game.Debris:AddItem(Notif,(Waktu or 2)+0.5)
end

-- ========================================
-- MULAI SCRIPT UTAMA (UKURAN MINI)
-- ========================================
local Window = Library:CreateWindow("GAZE ADMIN + AUTO CHASE", "✅ MINI | MENU KIRI | LENGKAP", 340, 420) -- UKURAN JENDELA DIPERKECIL JADI 340x420
local AdminTab = Window:CreateTab("🛠️\nADMIN")
local ChaseTab = Window:CreateTab("🏃\nAUTO\nCHASE")
local GraphicTab = Window:CreateTab("📉\nLOW\nGRAPHIC")

-- VARIABEL UTAMA
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")
local Terrain = workspace:FindFirstChildOfClass("Terrain")
local Plr = Players.LocalPlayer
local Char, Hum, HRP
local NORMAL_SPEED = 16

-- PENGATURAN
getgenv().Settings = {
    EnabledChase = false,
    Speed = 20,
    Range = 60,
    TriggerMode = "Terdekat",
    AntiStuck = true,
    LowGraphic = false
}

-- PERBARUI KARAKTER
local function UpdChar()
    Char = Plr.Character or Plr.CharacterAdded:Wait()
    Hum = Char:WaitForChild("Humanoid")
    HRP = Char:WaitForChild("HumanoidRootPart")
end
UpdChar()
Plr.CharacterAdded:Connect(function() task.wait(1) UpdChar() end)

-- ========================================
-- FITUR ADMIN
-- ========================================
AdminTab:CreateButton("✈️ TERBANG", function()
    if not Hum then return end
    Hum.PlatformStand = true
    local BV = Instance.new("BodyVelocity", HRP)
    BV.MaxForce = Vector3.new(1e9,1e9,1e9)
    local Con; Con = RunService.RenderStepped:Connect(function()
        if not BV or not HRP then Con:Disconnect() return end
        local Cam = workspace.CurrentCamera.CFrame
        local M = Vector3.new()
        if UIS:IsKeyDown("W") then M+=Cam.LookVector end
        if UIS:IsKeyDown("S") then M-=Cam.LookVector end
        if UIS:IsKeyDown("A") then M-=Cam.RightVector end
        if UIS:IsKeyDown("D") then M+=Cam.RightVector end
        if UIS:IsKeyDown("Space") then M+=Vector3.new(0,1,0) end
        BV.Velocity = M.Unit * 50
    end)
    Library:Notify("✅ Terbang Aktif!",2)
end)

AdminTab:CreateButton("🚧 TEMBUS TEMBOK", function()
    if not Hum then return end
    local On = not Hum.CanCollide
    Hum.CanCollide = On
    for _,v in pairs(Char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide=On end end
    Library:Notify(On and "✅ Bisa Tembus Tembok!" or "✅ Kembali Normal!",2)
end)

AdminTab:CreateSlider("🏃 KECEPATAN LARI", 16, 350, 16, function(v) if Hum then Hum.WalkSpeed=v end end)
AdminTab:CreateSlider("⬆️ LOMPAT TINGGI", 50, 500, 50, function(v) if Hum then Hum.JumpPower=v end end)
AdminTab:CreateButton("❤️ TIDAK MATI / MODE DEWA", function() if Hum then Hum.MaxHealth=1e9 Hum.Health=1e9 end Library:Notify("✅ Mode Dewa Aktif!",2) end)
AdminTab:CreateButton("💀 BUNUH SEMUA MUSUH", function() for _,v in pairs(Players:GetPlayers()) do if v~=Plr and v.Character and v.Character:FindFirstChild("Humanoid") then v.Character.Humanoid.Health=0 end end Library:Notify("✅ Semua Musuh Dihancurkan!",2) end)
AdminTab:CreateButton("📏 BESARKAN DIRI", function() for _,v in pairs(Char:GetDescendants()) do if v:IsA("BasePart") then v.Size *=2 end end Library:Notify("✅ Ukuran Dibesarkan!",2) end)
AdminTab:CreateButton("🐜 KECILKAN DIRI", function() for _,v in pairs(Char:GetDescendants()) do if v:IsA("BasePart") then v.Size /=2 end end Library:Notify("✅ Ukuran Dikecilkan!",2) end)

-- ========================================
-- AUTO CHASE (MENU TERPISAH & LENGKAP)
-- ========================================
local function GetTarget()
    if not HRP then return nil end
    local Target, Jarak = nil, math.huge
    for _,v in pairs(Players:GetPlayers()) do
        if v~=Plr and v.Character and v.Character:FindFirstChild("Humanoid") and v.Character.Humanoid.Health>0 then
            local J = (v.Character.HumanoidRootPart.Position - HRP.Position).Magnitude
            if Settings.TriggerMode == "Terdekat" then
                if J < Jarak and J <= Settings.Range then Jarak=J Target=v end
            else
                if J <= Settings.Range then return v end
            end
        end
    end
    return Target
end

local PosAkhir, Macet = nil, 0
RunService.RenderStepped:Connect(function(dt)
    if not Settings.EnabledChase or not Hum or not HRP then if Hum then Hum.WalkSpeed=NORMAL_SPEED end return end
    local T = GetTarget()
    if T and T.Character then
        Hum.WalkSpeed = Settings.Speed
        Hum:MoveTo(T.Character.HumanoidRootPart.Position)
        if Settings.AntiStuck then
            if PosAkhir then if (HRP.Position-PosAkhir.Position).Magnitude<0.1 then Macet+=dt else Macet=0 end if Macet>1 then HRP.CFrame+=Vector3.new(0,3,0) Macet=0 end end
            PosAkhir=HRP.Position
        end
    else Hum.WalkSpeed=NORMAL_SPEED end
end)

-- FITUR AUTO CHASE DI MENU SENDIRI
ChaseTab:CreateToggle("🏃 AKTIFKAN AUTO CHASE", false, function(v) Settings.EnabledChase=v Library:Notify(v and "✅ Auto Chase: NYALA" or "✅ Auto Chase: MATI",2) end)
ChaseTab:CreateSlider("⚡ KECEPATAN MENGEJAR", 1, 100, 20, function(v) Settings.Speed=v end)
ChaseTab:CreateSlider("🔍 JARAK DETEKSI MUSUH", 10, 800, 60, function(v) Settings.Range=v end)
ChaseTab:CreateToggle("🛡️ ANTI MACET / ANTI STUCK", true, function(v) Settings.AntiStuck=v end)
ChaseTab:CreateButton("🎯 MODE SASARAN: TERDEKAT", function() Settings.TriggerMode="Terdekat" Library:Notify("✅ Mode: Sasaran Terdekat",2) end)
ChaseTab:CreateButton("🎯 MODE SASARAN: SEMUA", function() Settings.TriggerMode="Semua" Library:Notify("✅ Mode: Sasaran Semua",2) end)

-- ========================================
-- LOW GRAPHIC
-- ========================================
local Simpan = {}
local function LGOn()
    if Settings.LowGraphic then return end Settings.LowGraphic=true
    Lighting.GlobalShadows=false Lighting.Brightness=0 Lighting.FogEnd=9e9
    for _,v in pairs(Lighting:GetChildren()) do if v:IsA("PostEffect") then Simpan[v]=v.Enabled v.Enabled=false end end
    if Terrain then Simpan.Terrain={Terrain.WaterWaveSize,Terrain.WaterWaveSpeed,Terrain.WaterReflectance,Terrain.WaterTransparency} Terrain.WaterWaveSize=0 Terrain.WaterWaveSpeed=0 Terrain.WaterReflectance=0 Terrain.WaterTransparency=1 end
    for _,o in pairs(workspace:GetDescendants()) do
        if o:IsA("BasePart") then Simpan[o]={o.Material,o.Reflectance,o.CastShadow} o.Material=Enum.Material.Plastic o.Reflectance=0 o.CastShadow=false end
        if o:IsA("Texture") or o:IsA("Decal") then o:Destroy() end
        if o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Light") then Simpan[o]=o.Enabled o.Enabled=false end
    end
    settings().Rendering.QualityLevel = 1
    Library:Notify("✅ Low Graphic Aktif - FPS Naik!",2)
end
local function LGOff()
    if not Settings.LowGraphic then return end Settings.LowGraphic=false
    Lighting.GlobalShadows=true Lighting.Brightness=1
    for o,d in pairs(Simpan) do pcall(function()
        if o=="Terrain" then Terrain.WaterWaveSize=d[1] Terrain.WaterWaveSpeed=d[2] Terrain.WaterReflectance=d[3] Terrain.WaterTransparency=d[4] end
        if typeof(o)=="Instance" then
            if o:IsA("PostEffect") then o.Enabled=d end
            if o:IsA("BasePart") then o.Material=d[1] o.Reflectance=d[2] o.CastShadow=d[3] end
            if o:IsA("ParticleEmitter") or o:IsA("Trail") or o:IsA("Light") then o.Enabled=d end
        end
    end) end
    Simpan={}
    Library:Notify("✅ Low Graphic Mati!",2)
end
GraphicTab:CreateToggle("📉 AKTIFKAN LOW GRAPHIC", false, function(v) if v then LGOn() else LGOff() end end)

Library:Notify("✅ SCRIPT BERHASIL DIMUAT!",3)