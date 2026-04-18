-- // ohick.hub.V3.exe - STABLE VERSION (FINAL FIX)
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local Camera = workspace.CurrentCamera
local Player = Players.LocalPlayer

-- // CONFIGURAÇÕES GERAIS
_G.Aimbot = false
_G.AimbotMode = "Normal" -- "Legit", "Normal", "Rage"
_G.ExibirFOV = false
_G.AimFOV = 25
_G.AimSmooth = 0.4
_G.TargetPart = "Head"
_G.ESP_Line = false
_G.ESP_Box = false
_G.ESP_Name = false
_G.ESP_Distance = false
_G.ESP_Health = false
_G.ESP_Holograma = false
_G.ESP_Skeleton = false
_G.SpinBot = false
_G.Noclip = false
_G.EnableSpeed = false
_G.PlayerSpeed = 16
_G.EnableJump = false
_G.PlayerJump = 50
_G.Platform = false

-- // INTERFACE (GUI)
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "OhickV3_Final"
ScreenGui.Parent = game:GetService("CoreGui")
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.IgnoreGuiInset = true 

-- // SISTEMA DE CHAVE
local KeySystem = Instance.new("Frame")
KeySystem.Size = UDim2.new(0, 300, 0, 150)
KeySystem.Position = UDim2.new(0.5, -150, 0.5, -75)
KeySystem.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
KeySystem.BorderSizePixel = 2
KeySystem.BorderColor3 = Color3.fromRGB(255, 0, 0)
KeySystem.Active = true
KeySystem.Draggable = true
KeySystem.Parent = ScreenGui

local KeyTop = Instance.new("Frame")
KeyTop.Size = UDim2.new(1, 0, 0, 25)
KeyTop.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
KeyTop.Parent = KeySystem

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Text = "> SISTEMA DE KEY"
KeyTitle.Size = UDim2.new(1, 0, 1, 0)
KeyTitle.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyTitle.Font = Enum.Font.Code
KeyTitle.TextSize = 13
KeyTitle.BackgroundTransparency = 1
KeyTitle.Parent = KeyTop

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.8, 0, 0, 30)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
KeyInput.BorderColor3 = Color3.fromRGB(255, 0, 0)
KeyInput.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyInput.Font = Enum.Font.Code
KeyInput.TextSize = 14
KeyInput.Text = ""
KeyInput.PlaceholderText = "Digite a Key..."
KeyInput.Parent = KeySystem

local KeyVerify = Instance.new("TextButton")
KeyVerify.Size = UDim2.new(0.4, 0, 0, 25)
KeyVerify.Position = UDim2.new(0.3, 0, 0.75, 0)
KeyVerify.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
KeyVerify.Text = "VERIFICAR"
KeyVerify.Font = Enum.Font.Code
KeyVerify.TextColor3 = Color3.fromRGB(255, 255, 255)
KeyVerify.Parent = KeySystem

-- // CÍRCULO DO FOV
local FOVFrame = Instance.new("Frame")
FOVFrame.Name = "FOV_Circle"
FOVFrame.Parent = ScreenGui
FOVFrame.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
FOVFrame.BackgroundTransparency = 1
FOVFrame.AnchorPoint = Vector2.new(0.5, 0.5) 
FOVFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
FOVFrame.Visible = false

local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 1
UIStroke.Color = Color3.fromRGB(255, 0, 0)
UIStroke.Parent = FOVFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(1, 0)
UICorner.Parent = FOVFrame

-- // MENU PRINCIPAL
local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 350, 0, 340)
Main.Position = UDim2.new(0.5, -175, 0.5, -170)
Main.BackgroundColor3 = Color3.fromRGB(10, 10, 10)
Main.BorderSizePixel = 2
Main.BorderColor3 = Color3.fromRGB(255, 0, 0)
Main.Active = true
Main.Draggable = true
Main.Visible = false
Main.Parent = ScreenGui

local Top = Instance.new("Frame")
Top.Size = UDim2.new(1, 0, 0, 25)
Top.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
Top.Parent = Main

local Title = Instance.new("TextLabel")
Title.Text = "> ohick.hub.V3.exe"
Title.Size = UDim2.new(1, -35, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.Code
Title.TextSize = 13
Title.BackgroundTransparency = 1
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Top

local CloseBtn = Instance.new("TextButton")
CloseBtn.Text = "[-]"
CloseBtn.Size = UDim2.new(0, 30, 1, 0)
CloseBtn.Position = UDim2.new(1, -30, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.Code
CloseBtn.Parent = Top

-- VALIDAÇÃO DA KEY
KeyVerify.MouseButton1Click:Connect(function()
    if KeyInput.Text == "ohick" then
        KeySystem:Destroy()
        Main.Visible = true
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "KEY INCORRETA!"
        task.wait(1)
        KeyInput.PlaceholderText = "Digite a Key..."
    end
end)

-- ABAS
local TabHolder = Instance.new("Frame")
TabHolder.Size = UDim2.new(1, 0, 0, 25)
TabHolder.Position = UDim2.new(0, 0, 0, 25)
TabHolder.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
TabHolder.Parent = Main

local function CreateTab(name, x)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0.333, 0, 1, 0)
    b.Position = UDim2.new(x, 0, 0, 0)
    b.BackgroundTransparency = 1
    b.Text = name
    b.Font = Enum.Font.Code
    b.TextColor3 = Color3.fromRGB(255, 255, 255)
    b.TextSize = 11
    b.Parent = TabHolder
    return b
end

local bAim = CreateTab("COMBATE", 0)
local bEsp = CreateTab("VISUAL", 0.333)
local bExt = CreateTab("OUTROS", 0.666)

local Pages = {}
local function CreatePage(name)
    local p = Instance.new("ScrollingFrame")
    p.Size = UDim2.new(1, -10, 1, -65)
    p.Position = UDim2.new(0, 5, 0, 55)
    p.BackgroundTransparency = 1
    p.Visible = false
    p.ScrollBarThickness = 0
    p.Parent = Main
    Instance.new("UIListLayout", p).Padding = UDim.new(0, 6) -- Mais espaço entre itens
    Pages[name] = p
end

CreatePage("AIM"); CreatePage("ESP"); CreatePage("EXT")
Pages["AIM"].Visible = true

bAim.MouseButton1Click:Connect(function() for _,v in pairs(Pages) do v.Visible = false end Pages["AIM"].Visible = true end)
bEsp.MouseButton1Click:Connect(function() for _,v in pairs(Pages) do v.Visible = false end Pages["ESP"].Visible = true end)
bExt.MouseButton1Click:Connect(function() for _,v in pairs(Pages) do v.Visible = false end Pages["EXT"].Visible = true end)

-- UI HELPERS (COM ESPAÇAMENTO CORRIGIDO)
local function AddToggle(name, var, parent)
    local f = Instance.new("Frame"); f.Size = UDim2.new(1, 0, 0, 22); f.BackgroundTransparency = 1; f.Parent = parent
    local b = Instance.new("TextButton"); b.Size = UDim2.new(0, 14, 0, 14); b.Position = UDim2.new(0, 8, 0.5, -7); b.BackgroundColor3 = Color3.fromRGB(25,25,25); b.Text = ""; b.Parent = f
    local m = Instance.new("Frame"); m.Size = UDim2.new(0.6, 0, 0.6, 0); m.Position = UDim2.new(0.2, 0, 0.2, 0); m.BackgroundColor3 = Color3.fromRGB(255,0,0); m.Visible = _G[var]; m.Parent = b
    local l = Instance.new("TextLabel"); l.Text = name; l.Position = UDim2.new(0, 30, 0, 0); l.Size = UDim2.new(1, -35, 1, 0); l.TextColor3 = Color3.fromRGB(200,200,200); l.BackgroundTransparency = 1; l.Font = Enum.Font.Code; l.TextSize = 12; l.TextXAlignment = Enum.TextXAlignment.Left; l.Parent = f
    b.MouseButton1Click:Connect(function() _G[var] = not _G[var]; m.Visible = _G[var] end)
end

local function AddSlider(name, min, max, var, parent)
    -- Cria um container invisível para agrupar o texto e a barra, separando dos outros itens
    local container = Instance.new("Frame"); container.Size = UDim2.new(1, 0, 0, 30); container.BackgroundTransparency = 1; container.Parent = parent
    local l = Instance.new("TextLabel"); l.Text = name..": "..math.floor(_G[var]); l.Size = UDim2.new(1, 0, 0, 12); l.TextColor3 = Color3.fromRGB(150, 150, 150); l.BackgroundTransparency = 1; l.Font = Enum.Font.Code; l.TextSize = 10; l.Parent = container
    local sb = Instance.new("TextButton"); sb.Size = UDim2.new(0.85, 0, 0, 3); sb.Position = UDim2.new(0, 0, 0, 18); sb.BackgroundColor3 = Color3.fromRGB(35,35,35); sb.Text = ""; sb.AutoButtonColor = false; sb.Parent = container
    local fi = Instance.new("Frame"); fi.Size = UDim2.new((_G[var]-min)/(max-min), 0, 1, 0); fi.BackgroundColor3 = Color3.fromRGB(255,0,0); fi.BorderSizePixel = 0; fi.Parent = sb
    
    local drag = false
    local function Update()
        local pos = math.clamp((UIS:GetMouseLocation().X - sb.AbsolutePosition.X)/sb.AbsoluteSize.X, 0, 1)
        local val = min + (max-min)*pos
        _G[var] = val
        fi.Size = UDim2.new(pos, 0, 1, 0)
        l.Text = name..": "..math.floor(val)
    end
    sb.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = true end end)
    UIS.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then drag = false end end)
    RunService.RenderStepped:Connect(function() if drag then Update() end end)
end

local function AddTargetSelector(parent)
    local container = Instance.new("Frame"); container.Size = UDim2.new(1, 0, 0, 45); container.BackgroundTransparency = 1; container.Parent = parent
    local label = Instance.new("TextLabel"); label.Text = "ALVO DO AIMBOT:"; label.Size = UDim2.new(1, 0, 0, 20); label.TextColor3 = Color3.fromRGB(150, 150, 150); label.BackgroundTransparency = 1; label.Font = Enum.Font.Code; label.TextSize = 11; label.Parent = container
    local btnFrame = Instance.new("Frame"); btnFrame.Size = UDim2.new(1, 0, 0, 25); btnFrame.Position = UDim2.new(0, 0, 0, 20); btnFrame.BackgroundTransparency = 1; btnFrame.Parent = container
    local buttons = {}; local parts = {["CABEÇA"] = "Head", ["PEITO"] = "UpperTorso"}

    local function updateButtons()
        for name, btn in pairs(buttons) do
            btn.BackgroundColor3 = (parts[name] == _G.TargetPart) and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(25, 25, 25)
            btn.TextColor3 = (parts[name] == _G.TargetPart) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 150)
        end
    end

    local count = 0
    for name, part in pairs(parts) do
        local b = Instance.new("TextButton"); b.Size = UDim2.new(0.45, 0, 0.8, 0); b.Position = UDim2.new(0.02 + (count * 0.48), 0, 0, 0); b.Text = name; b.Font = Enum.Font.Code; b.TextSize = 10; b.BorderSizePixel = 0; b.Parent = btnFrame
        buttons[name] = b
        b.MouseButton1Click:Connect(function() _G.TargetPart = part; updateButtons() end)
        count = count + 1
    end
    updateButtons()
end

local function AddModeSelector(parent)
    local container = Instance.new("Frame"); container.Size = UDim2.new(1, 0, 0, 45); container.BackgroundTransparency = 1; container.Parent = parent
    local label = Instance.new("TextLabel"); label.Text = "MODO DO AIMBOT:"; label.Size = UDim2.new(1, 0, 0, 20); label.TextColor3 = Color3.fromRGB(150, 150, 150); label.BackgroundTransparency = 1; label.Font = Enum.Font.Code; label.TextSize = 11; label.Parent = container
    local btnFrame = Instance.new("Frame"); btnFrame.Size = UDim2.new(1, 0, 0, 25); btnFrame.Position = UDim2.new(0, 0, 0, 20); btnFrame.BackgroundTransparency = 1; btnFrame.Parent = container
    local buttons = {}; local modes = {"Legit", "Normal", "Rage"}

    local function updateButtons()
        for name, btn in pairs(buttons) do
            btn.BackgroundColor3 = (name == _G.AimbotMode) and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(25, 25, 25)
            btn.TextColor3 = (name == _G.AimbotMode) and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(150, 150, 150)
        end
    end

    local count = 0
    for _, mode in pairs(modes) do
        local b = Instance.new("TextButton"); b.Size = UDim2.new(0.3, 0, 0.8, 0); b.Position = UDim2.new(0.02 + (count * 0.32), 0, 0, 0); b.Text = mode; b.Font = Enum.Font.Code; b.TextSize = 10; b.BorderSizePixel = 0; b.Parent = btnFrame
        buttons[mode] = b
        b.MouseButton1Click:Connect(function() _G.AimbotMode = mode; updateButtons() end)
        count = count + 1
    end
    updateButtons()
end

-- GERANDO UI AIM
AddToggle("ATIVAR AIMBOT", "Aimbot", Pages["AIM"])
AddModeSelector(Pages["AIM"])
AddToggle("EXIBIR FOV", "ExibirFOV", Pages["AIM"])
AddSlider("RAIO DO FOV", 1, 150, "AimFOV", Pages["AIM"])
AddTargetSelector(Pages["AIM"])

-- GERANDO UI ESP
AddToggle("ESP LINHA", "ESP_Line", Pages["ESP"])
AddToggle("ESP BOX", "ESP_Box", Pages["ESP"])
AddToggle("ESP NOME", "ESP_Name", Pages["ESP"])
AddToggle("ESP DISTÂNCIA", "ESP_Distance", Pages["ESP"])
AddToggle("ESP VIDA", "ESP_Health", Pages["ESP"])
AddToggle("ESP CHAMS", "ESP_Holograma", Pages["ESP"])
AddToggle("ESP ESQUELETO", "ESP_Skeleton", Pages["ESP"])

-- GERANDO UI EXTRAS
AddToggle("SPIN BOT", "SpinBot", Pages["EXT"])
AddToggle("ATRAVESSAR PAREDES", "Noclip", Pages["EXT"])
AddToggle("PLATAFORMA MÁGICA", "Platform", Pages["EXT"])
AddToggle("ATIVAR VELOCIDADE", "EnableSpeed", Pages["EXT"])
AddSlider("VELOCIDADE", 16, 200, "PlayerSpeed", Pages["EXT"])
AddToggle("ATIVAR PULO", "EnableJump", Pages["EXT"])
AddSlider("ALTURA DO PULO", 50, 300, "PlayerJump", Pages["EXT"])

-- // LOGICA DE BUSCA DE PARTE
local function GetBodyPart(char)
    if _G.TargetPart == "Head" then
        return char:FindFirstChild("Head")
    else
        return char:FindFirstChild("UpperTorso") or char:FindFirstChild("Torso") or char:FindFirstChild("HumanoidRootPart")
    end
end

-- // LOOP PRINCIPAL DO AIMBOT
RunService.RenderStepped:Connect(function()
    local size = _G.AimFOV * 10
    FOVFrame.Size = UDim2.new(0, size, 0, size)
    FOVFrame.Visible = _G.ExibirFOV

    if _G.SpinBot and Player.Character and Player.Character:FindFirstChild("HumanoidRootPart") then
        Player.Character.HumanoidRootPart.CFrame = Player.Character.HumanoidRootPart.CFrame * CFrame.Angles(0, math.rad(45), 0)
    end

    if _G.Aimbot then
        local currentSize = size
        local currentSmooth = _G.AimSmooth
        
        if _G.AimbotMode == "Rage" then
            currentSize = 100000 
            currentSmooth = 1 
        elseif _G.AimbotMode == "Legit" then
            currentSize = size * 0.4 
            currentSmooth = _G.AimSmooth * 0.2 
        end

        local t, d = nil, currentSize/2
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= Player and v.Character then
                local part = GetBodyPart(v.Character)
                if part then
                    local p, s = Camera:WorldToViewportPoint(part.Position)
                    if s then
                        local mag = (Vector2.new(p.X, p.Y) - Vector2.new(Camera.ViewportSize.X/2, Camera.ViewportSize.Y/2)).Magnitude
                        if mag < d then d = mag; t = part end
                    end
                end
            end
        end
        if t then Camera.CFrame = Camera.CFrame:Lerp(CFrame.new(Camera.CFrame.Position, t.Position), currentSmooth) end
    end
end)

-- // ESP LOGIC (ESQUELETO REFEITO)
local function CreateESP(target)
    local Line = Drawing.new("Line")
    local Box = Drawing.new("Square")
    local Name = Drawing.new("Text")
    local Dist = Drawing.new("Text")
    local HP = Drawing.new("Line")
    
    local Skeleton = {}
    for i=1, 15 do Skeleton[i] = Drawing.new("Line") end

    RunService.RenderStepped:Connect(function()
        local char = target.Character
        if char and char:FindFirstChild("HumanoidRootPart") and char:FindFirstChild("Humanoid") then
            local hrp, hum = char.HumanoidRootPart, char.Humanoid
            local pos, screen = Camera:WorldToViewportPoint(hrp.Position)
            local color = (target.Team ~= Player.Team) and Color3.fromRGB(255, 0, 0) or Color3.fromRGB(255, 255, 255)

            if screen then
                local sx, sy = 2200/pos.Z, 3200/pos.Z
                Line.Visible = _G.ESP_Line; Line.From = Vector2.new(Camera.ViewportSize.X/2, 0); Line.To = Vector2.new(pos.X, pos.Y); Line.Color = color; Line.Thickness = 1
                Box.Visible = _G.ESP_Box; Box.Size = Vector2.new(sx, sy); Box.Position = Vector2.new(pos.X-sx/2, pos.Y-sy/2); Box.Color = color; Box.Filled = false
                Name.Visible = _G.ESP_Name; Name.Text = target.Name; Name.Position = Vector2.new(pos.X, pos.Y - sy/2 - 15); Name.Color = Color3.fromRGB(255,255,255); Name.Outline = true; Name.Center = true; Name.Size = 14
                
                if _G.ESP_Distance then
                    local magnitude = math.floor((Camera.CFrame.Position - hrp.Position).Magnitude)
                    Dist.Visible = true; Dist.Text = tostring(magnitude).."m"; Dist.Position = Vector2.new(pos.X, pos.Y - sy/2 - 30); Dist.Color = Color3.fromRGB(200, 200, 200); Dist.Outline = true; Dist.Center = true; Dist.Size = 12
                else Dist.Visible = false end

                if _G.ESP_Health then
                    HP.Visible = true; HP.From = Vector2.new(pos.X - sx/2 - 5, pos.Y + sy/2); HP.To = Vector2.new(pos.X - sx/2 - 5, pos.Y + sy/2 - (sy * (hum.Health/hum.MaxHealth))); HP.Color = Color3.fromRGB(0, 255, 0); HP.Thickness = 2
                else HP.Visible = false end

                -- // LÓGICA DO ESQUELETO TOTALMENTE REFEITA //
                if _G.ESP_Skeleton then
                    local isR15 = char:FindFirstChild("UpperTorso") ~= nil
                    
                    local function GetPos(partName)
                        local p = char:FindFirstChild(partName)
                        if p then
                            local v, s = Camera:WorldToViewportPoint(p.Position)
                            if s then return Vector2.new(v.X, v.Y) end
                        end
                        return nil
                    end

                    local function DrawLine(idx, p1, p2)
                        local l = Skeleton[idx]
                        local v1 = GetPos(p1)
                        local v2 = GetPos(p2)
                        if v1 and v2 then
                            l.Visible = true; l.From = v1; l.To = v2; l.Color = color; l.Thickness = 1
                        else
                            l.Visible = false
                        end
                    end

                    if isR15 then
                        DrawLine(1, "Head", "UpperTorso")
                        DrawLine(2, "UpperTorso", "LowerTorso") -- O Torso central
                        DrawLine(3, "UpperTorso", "LeftUpperArm")
                        DrawLine(4, "LeftUpperArm", "LeftLowerArm")
                        DrawLine(5, "LeftLowerArm", "LeftHand")
                        DrawLine(6, "UpperTorso", "RightUpperArm")
                        DrawLine(7, "RightUpperArm", "RightLowerArm")
                        DrawLine(8, "RightLowerArm", "RightHand")
                        DrawLine(9, "LowerTorso", "LeftUpperLeg")
                        DrawLine(10, "LeftUpperLeg", "LeftLowerLeg")
                        DrawLine(11, "LeftLowerLeg", "LeftFoot")
                        DrawLine(12, "LowerTorso", "RightUpperLeg")
                        DrawLine(13, "RightUpperLeg", "RightLowerLeg")
                        DrawLine(14, "RightLowerLeg", "RightFoot")
                        Skeleton[15].Visible = false
                    else
                        -- Fallback R6 perfeitamente limpo
                        DrawLine(1, "Head", "Torso")
                        DrawLine(2, "Torso", "Left Arm")
                        DrawLine(3, "Torso", "Right Arm")
                        DrawLine(4, "Torso", "Left Leg")
                        DrawLine(5, "Torso", "Right Leg")
                        for i=6, 15 do Skeleton[i].Visible = false end
                    end
                else
                    for _, l in pairs(Skeleton) do l.Visible = false end
                end

                local h = char:FindFirstChild("Highlight_OH")
                if _G.ESP_Holograma then
                    if not h then h = Instance.new("Highlight", char); h.Name = "Highlight_OH" end
                    h.FillColor = color; h.Enabled = true
                elseif h then h.Enabled = false end
            else
                Line.Visible = false; Box.Visible = false; Name.Visible = false; Dist.Visible = false; HP.Visible = false
                for _, l in pairs(Skeleton) do l.Visible = false end
            end
        else
            Line.Visible = false; Box.Visible = false; Name.Visible = false; Dist.Visible = false; HP.Visible = false
            for _, l in pairs(Skeleton) do l.Visible = false end
        end
    end)
end

-- // LOOP DE UTILIDADES (Noclip, Speed, Jump, Platform)
RunService.Stepped:Connect(function()
    local char = Player.Character
    if char then
        local hum = char:FindFirstChild("Humanoid")
        local hrp = char:FindFirstChild("HumanoidRootPart")

        -- NOCLIP
        if _G.Noclip then
            for _, v in pairs(char:GetDescendants()) do if v:IsA("BasePart") then v.CanCollide = false end end
        end

        -- SPEED & JUMP
        if hum then
            if _G.EnableSpeed then hum.WalkSpeed = _G.PlayerSpeed end
            if _G.EnableJump then hum.UseJumpPower = true; hum.JumpPower = _G.PlayerJump end
        end

        -- PLATAFORMA MÁGICA
        local platName = "OhickMagicPlatform"
        local plat = workspace:FindFirstChild(platName)

        if _G.Platform and hrp then
            if not plat then
                plat = Instance.new("Part")
                plat.Name = platName
                plat.Size = Vector3.new(6, 1, 6)
                plat.Anchored = true
                plat.Transparency = 0.5
                plat.Color = Color3.fromRGB(255, 0, 0)
                plat.Material = Enum.Material.ForceField
                plat.Parent = workspace
            end

            if hrp.Velocity.Y < -2 then
                -- Descida alterada de 0.15 para 0.5 (cai mais rápido, mas ainda segura)
                plat.CFrame = CFrame.new(hrp.Position.X, plat.Position.Y - 0.5, hrp.Position.Z)
                hrp.CFrame = CFrame.new(hrp.Position.X, plat.Position.Y + 3.5, hrp.Position.Z)
                hrp.Velocity = Vector3.new(hrp.Velocity.X, 0, hrp.Velocity.Z)
            else
                -- Jogador em terra ou pulando: Plataforma segue colada embaixo
                plat.CFrame = CFrame.new(hrp.Position.X, hrp.Position.Y - 3.5, hrp.Position.Z)
            end
        else
            if plat then plat:Destroy() end
        end
    end
end)

local MinSquare = Instance.new("TextButton")
MinSquare.Size = UDim2.new(0, 40, 0, 40); MinSquare.Position = UDim2.new(0.02, 0, 0.2, 0); MinSquare.BackgroundColor3 = Color3.fromRGB(255, 0, 0); MinSquare.Text = "OH"; MinSquare.Font = Enum.Font.Code; MinSquare.TextColor3 = Color3.fromRGB(255, 255, 255); MinSquare.Visible = false; MinSquare.Draggable = true; MinSquare.Parent = ScreenGui

CloseBtn.MouseButton1Click:Connect(function() Main.Visible = false; MinSquare.Visible = true end)
MinSquare.MouseButton1Click:Connect(function() Main.Visible = true; MinSquare.Visible = false end)

for _, p in pairs(Players:GetPlayers()) do if p ~= Player then CreateESP(p) end end
Players.PlayerAdded:Connect(function(p) if p ~= Player then CreateESP(p) end end)
