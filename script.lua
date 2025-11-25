-- MENU GUI V2 - Hospede este arquivo no GitHub/Pastebin
-- Link: https://raw.githubusercontent.com/SEU_USER/SEU_REPO/main/menu_gui_v2.lua

local Config = getgenv().ScriptConfig
if not Config then
    warn("Config não encontrada!")
    return
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "MenuGUI_V2"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

if syn and syn.protect_gui then
    syn.protect_gui(ScreenGui)
    ScreenGui.Parent = game:GetService("CoreGui")
elseif gethui then
    ScreenGui.Parent = gethui()
else
    ScreenGui.Parent = game:GetService("CoreGui")
end

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
MainFrame.BorderSizePixel = 0
MainFrame.Position = UDim2.new(0.5, -300, 0.5, -250)
MainFrame.Size = UDim2.new(0, 600, 0, 500)
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Visible = false

local UIGradient = Instance.new("UIGradient")
UIGradient.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(138, 43, 226)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(75, 0, 130))
}
UIGradient.Rotation = 45
UIGradient.Parent = MainFrame

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 0, 0, 5)
Title.Size = UDim2.new(1, 0, 0, 30)
Title.Font = Enum.Font.GothamBold
Title.Text = "⚙️ MENU DE CONFIGURAÇÕES"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextSize = 18

local CloseButton = Instance.new("TextButton")
CloseButton.Parent = MainFrame
CloseButton.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseButton.BorderSizePixel = 0
CloseButton.Position = UDim2.new(1, -35, 0, 10)
CloseButton.Size = UDim2.new(0, 25, 0, 25)
CloseButton.Font = Enum.Font.GothamBold
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.TextSize = 16

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

CloseButton.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
end)

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
ScrollFrame.BorderSizePixel = 0
ScrollFrame.Position = UDim2.new(0, 10, 0, 45)
ScrollFrame.Size = UDim2.new(1, -20, 1, -55)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 1200)
ScrollFrame.ScrollBarThickness = 8

local ScrollCorner = Instance.new("UICorner")
ScrollCorner.CornerRadius = UDim.new(0, 8)
ScrollCorner.Parent = ScrollFrame

local yPos = 10

local function criarSecao(nome)
    local Label = Instance.new("TextLabel")
    Label.Parent = ScrollFrame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 10, 0, yPos)
    Label.Size = UDim2.new(1, -20, 0, 25)
    Label.Font = Enum.Font.GothamBold
    Label.Text = "━━━ " .. nome .. " ━━━"
    Label.TextColor3 = Color3.fromRGB(138, 43, 226)
    Label.TextSize = 14
    Label.TextXAlignment = Enum.TextXAlignment.Left
    yPos = yPos + 30
end

local function criarToggle(nome, variavel)
    local Frame = Instance.new("Frame")
    Frame.Parent = ScrollFrame
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0, 10, 0, yPos)
    Frame.Size = UDim2.new(1, -30, 0, 35)
    
    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 6)
    FrameCorner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.Size = UDim2.new(0.7, 0, 1, 0)
    Label.Font = Enum.Font.Gotham
    Label.Text = nome
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local Toggle = Instance.new("TextButton")
    Toggle.Parent = Frame
    Toggle.BackgroundColor3 = Config[variavel] and Color3.fromRGB(100, 200, 100) or Color3.fromRGB(200, 50, 50)
    Toggle.BorderSizePixel = 0
    Toggle.Position = UDim2.new(1, -70, 0.5, -12)
    Toggle.Size = UDim2.new(0, 60, 0, 24)
    Toggle.Font = Enum.Font.GothamBold
    Toggle.Text = Config[variavel] and "ON" or "OFF"
    Toggle.TextColor3 = Color3.fromRGB(255, 255, 255)
    Toggle.TextSize = 11
    
    local ToggleCorner = Instance.new("UICorner")
    ToggleCorner.CornerRadius = UDim.new(0, 6)
    ToggleCorner.Parent = Toggle
    
    Toggle.MouseButton1Click:Connect(function()
        Config[variavel] = not Config[variavel]
        Toggle.Text = Config[variavel] and "ON" or "OFF"
        Toggle.BackgroundColor3 = Config[variavel] and Color3.fromRGB(100, 200, 100) or Color3.fromRGB(200, 50, 50)
        
        if variavel == "esp_ativo" and _G.toggle_esp then _G.toggle_esp()
        elseif variavel == "modo_legit" and _G.ativarModoLegit then _G.ativarModoLegit()
        elseif variavel == "fullbright_ativo" and _G.toggleFullbright then _G.toggleFullbright()
        elseif variavel == "nofog_ativo" and _G.toggleNoFog then _G.toggleNoFog()
        end
    end)
    
    yPos = yPos + 40
end

local function criarSlider(nome, variavel, min, max)
    local Frame = Instance.new("Frame")
    Frame.Parent = ScrollFrame
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0, 10, 0, yPos)
    Frame.Size = UDim2.new(1, -30, 0, 50)
    
    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 6)
    FrameCorner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 10, 0, 5)
    Label.Size = UDim2.new(1, -20, 0, 15)
    Label.Font = Enum.Font.Gotham
    Label.Text = nome .. ": " .. tostring(Config[variavel])
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local SliderBack = Instance.new("Frame")
    SliderBack.Parent = Frame
    SliderBack.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    SliderBack.BorderSizePixel = 0
    SliderBack.Position = UDim2.new(0, 10, 0, 28)
    SliderBack.Size = UDim2.new(1, -20, 0, 12)
    
    local SliderCorner = Instance.new("UICorner")
    SliderCorner.CornerRadius = UDim.new(0, 6)
    SliderCorner.Parent = SliderBack
    
    local SliderFill = Instance.new("Frame")
    SliderFill.Parent = SliderBack
    SliderFill.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    SliderFill.BorderSizePixel = 0
    SliderFill.Size = UDim2.new((Config[variavel] - min) / (max - min), 0, 1, 0)
    
    local FillCorner = Instance.new("UICorner")
    FillCorner.CornerRadius = UDim.new(0, 6)
    FillCorner.Parent = SliderFill
    
    local UIS = game:GetService("UserInputService")
    local dragging = false
    
    SliderBack.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = true end
    end)
    
    UIS.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end
    end)
    
    UIS.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local relPos = math.clamp((input.Position.X - SliderBack.AbsolutePosition.X) / SliderBack.AbsoluteSize.X, 0, 1)
            local value = math.floor(min + (max - min) * relPos)
            Config[variavel] = value
            SliderFill.Size = UDim2.new(relPos, 0, 1, 0)
            Label.Text = nome .. ": " .. tostring(value)
        end
    end)
    
    yPos = yPos + 55
end

local function criarDropdown(nome, variavel, opcoes)
    local Frame = Instance.new("Frame")
    Frame.Parent = ScrollFrame
    Frame.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
    Frame.BorderSizePixel = 0
    Frame.Position = UDim2.new(0, 10, 0, yPos)
    Frame.Size = UDim2.new(1, -30, 0, 35)
    
    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 6)
    FrameCorner.Parent = Frame
    
    local Label = Instance.new("TextLabel")
    Label.Parent = Frame
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 10, 0, 0)
    Label.Size = UDim2.new(0.5, 0, 1, 0)
    Label.Font = Enum.Font.Gotham
    Label.Text = nome
    Label.TextColor3 = Color3.fromRGB(255, 255, 255)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left
    
    local Dropdown = Instance.new("TextButton")
    Dropdown.Parent = Frame
    Dropdown.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    Dropdown.BorderSizePixel = 0
    Dropdown.Position = UDim2.new(0.55, 0, 0.5, -12)
    Dropdown.Size = UDim2.new(0.4, 0, 0, 24)
    Dropdown.Font = Enum.Font.Gotham
    Dropdown.Text = tostring(Config[variavel])
    Dropdown.TextColor3 = Color3.fromRGB(255, 255, 255)
    Dropdown.TextSize = 11
    
    local DropCorner = Instance.new("UICorner")
    DropCorner.CornerRadius = UDim.new(0, 6)
    DropCorner.Parent = Dropdown
    
    local currentIndex = 1
    for i, op in ipairs(opcoes) do
        if op == Config[variavel] then currentIndex = i break end
    end
    
    Dropdown.MouseButton1Click:Connect(function()
        currentIndex = currentIndex % #opcoes + 1
        Config[variavel] = opcoes[currentIndex]
        Dropdown.Text = opcoes[currentIndex]
    end)
    
    yPos = yPos + 40
end

local function criarBotao(nome, callback)
    local Button = Instance.new("TextButton")
    Button.Parent = ScrollFrame
    Button.BackgroundColor3 = Color3.fromRGB(138, 43, 226)
    Button.BorderSizePixel = 0
    Button.Position = UDim2.new(0, 10, 0, yPos)
    Button.Size = UDim2.new(1, -30, 0, 35)
    Button.Font = Enum.Font.GothamBold
    Button.Text = nome
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.TextSize = 12
    
    local ButtonCorner = Instance.new("UICorner")
    ButtonCorner.CornerRadius = UDim.new(0, 6)
    ButtonCorner.Parent = Button
    
    Button.MouseButton1Click:Connect(callback)
    yPos = yPos + 40
end

-- CONSTRUINDO MENU
criarSecao("🎯 AIMBOT")
criarToggle("Aimlock", "aimlock_ativo")
criarToggle("Triggerbot", "triggerbot_ativo")
criarToggle("Silent Aim", "silentaim_ativo")
criarSlider("FOV", "fov", 10, 500)
criarSlider("Suavidade", "suavidade", 1, 20)
criarDropdown("Parte Alvo", "parte_alvo", {"Head", "HumanoidRootPart"})

criarSecao("👁️ ESP / VISUAL")
criarToggle("ESP Ativo", "esp_ativo")
criarToggle("Fullbright", "fullbright_ativo")
criarToggle("No Fog", "nofog_ativo")

criarSecao("⚙️ SILENT AIM")
criarSlider("Hit Chance (%)", "SilentAimSettings.HitChance", 0, 100)
criarToggle("Team Check", "SilentAimSettings.TeamCheck")
criarToggle("Visible Check", "SilentAimSettings.VisibleCheck")

criarSecao("🎮 MODO")
criarToggle("Modo Legit", "modo_legit")
criarDropdown("Prioridade", "priority_mode", {"distance", "health", "threat"})

criarSecao("🔧 EXTRAS")
criarSlider("Hitbox Size", "hitbox_size", 1, 5)

criarSecao("💾 PROFILES")
criarBotao("💾 Salvar Default", function()
    if _G.salvarProfile then _G.salvarProfile("default") end
end)

criarBotao("📂 Carregar Default", function()
    if _G.carregarProfile then _G.carregarProfile("default") end
end)

criarSecao("📊 STATS")
criarBotao("📊 Ver Stats", function()
    print("=== STATS ===")
    print("Kills:", Config.stats.kills)
    print("K/D:", Config.stats.kills / math.max(Config.stats.deaths, 1))
end)

game:GetService("UserInputService").InputBegan:Connect(function(input, proc)
    if proc then return end
    if input.KeyCode == Enum.KeyCode.Insert then
        MainFrame.Visible = not MainFrame.Visible
    end
end)

print("=== MENU GUI V2 CARREGADO ===")
print("Pressione INSERT para abrir")
