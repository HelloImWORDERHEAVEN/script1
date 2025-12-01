-- RomanceHub для Волшебного Тулево
-- Discord: psychokid00

local Player = game:GetService("Players").LocalPlayer
local Mouse = Player:GetMouse()
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")

-- Настройки
local Settings = {
    Key = "Romance",
    MenuKey = Enum.KeyCode.RightShift,
    HitboxExpander = {
        Enabled = false,
        Size = Vector3.new(5, 5, 5), -- Размер хитбокса
        Transparency = 0.7,
        Color = Color3.fromRGB(255, 50, 50),
        TeamCheck = true
    },
    Visual = {
        Sky = "Default",
        ESP = {
            Enabled = false,
            Box = true,
            Name = true,
            HealthBar = true,
            Tracers = false
        }
    }
}

-- Состояния
local HitboxParts = {}
local ESPConnections = {}
local SkyBoxes = {
    Default = {
        SkyboxBk = "rbxassetid://7018684000",
        SkyboxDn = "rbxassetid://6334928194",
        SkyboxFt = "rbxassetid://7018684000",
        SkyboxLf = "rbxassetid://7018684000",
        SkyboxRt = "rbxassetid://7018684000",
        SkyboxUp = "rbxassetid://7018684000"
    },
    Purple = {
        SkyboxBk = "rbxassetid://263032154",
        SkyboxDn = "rbxassetid://263032154",
        SkyboxFt = "rbxassetid://263032154",
        SkyboxLf = "rbxassetid://263032154",
        SkyboxRt = "rbxassetid://263032154",
        SkyboxUp = "rbxassetid://263032154"
    },
    Blue = {
        SkyboxBk = "rbxassetid://271042516",
        SkyboxDn = "rbxassetid://271042516",
        SkyboxFt = "rbxassetid://271042516",
        SkyboxLf = "rbxassetid://271042516",
        SkyboxRt = "rbxassetid://271042516",
        SkyboxUp = "rbxassetid://271042516"
    },
    Red = {
        SkyboxBk = "rbxassetid://271042544",
        SkyboxDn = "rbxassetid://271042544",
        SkyboxFt = "rbxassetid://271042544",
        SkyboxLf = "rbxassetid://271042544",
        SkyboxRt = "rbxassetid://271042544",
        SkyboxUp = "rbxassetid://271042544"
    },
    Yellow = {
        SkyboxBk = "rbxassetid://263032188",
        SkyboxDn = "rbxassetid://263032188",
        SkyboxFt = "rbxassetid://263032188",
        SkyboxLf = "rbxassetid://263032188",
        SkyboxRt = "rbxassetid://263032188",
        SkyboxUp = "rbxassetid://263032188"
    }
}

-- Создание Key System
local KeyGui = Instance.new("ScreenGui")
KeyGui.Name = "KeySystem"
KeyGui.Parent = game:GetService("CoreGui")
KeyGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local KeyFrame = Instance.new("Frame")
KeyFrame.Size = UDim2.new(0, 400, 0, 200)
KeyFrame.Position = UDim2.new(0.5, -200, 0.5, -100)
KeyFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
KeyFrame.BorderSizePixel = 0
KeyFrame.Parent = KeyGui

local KeyTitle = Instance.new("TextLabel")
KeyTitle.Size = UDim2.new(1, 0, 0, 50)
KeyTitle.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
KeyTitle.Text = "RomanceHub"
KeyTitle.TextColor3 = Color3.fromRGB(220, 220, 220)
KeyTitle.Font = Enum.Font.GothamBold
KeyTitle.TextSize = 24
KeyTitle.Parent = KeyFrame

local KeyInput = Instance.new("TextBox")
KeyInput.Size = UDim2.new(0.8, 0, 0, 40)
KeyInput.Position = UDim2.new(0.1, 0, 0.4, 0)
KeyInput.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
KeyInput.TextColor3 = Color3.fromRGB(220, 220, 220)
KeyInput.PlaceholderText = "Введите ключ..."
KeyInput.Font = Enum.Font.Gotham
KeyInput.TextSize = 18
KeyInput.Parent = KeyFrame

local KeyButton = Instance.new("TextButton")
KeyButton.Size = UDim2.new(0.5, 0, 0, 40)
KeyButton.Position = UDim2.new(0.25, 0, 0.7, 0)
KeyButton.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
KeyButton.Text = "Активировать"
KeyButton.TextColor3 = Color3.fromRGB(220, 220, 220)
KeyButton.Font = Enum.Font.GothamBold
KeyButton.TextSize = 18
KeyButton.Parent = KeyFrame

local KeyMessage = Instance.new("TextLabel")
KeyMessage.Size = UDim2.new(1, 0, 0, 30)
KeyMessage.Position = UDim2.new(0, 0, 0.9, 0)
KeyMessage.BackgroundTransparency = 1
KeyMessage.Text = "Discord: psychokid00"
KeyMessage.TextColor3 = Color3.fromRGB(150, 150, 150)
KeyMessage.Font = Enum.Font.Gotham
KeyMessage.TextSize = 14
KeyMessage.Parent = KeyFrame

-- Основное меню
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "RomanceHub"
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local MainFrame = Instance.new("Frame")
local TabButtons = Instance.new("Frame")
local ContentFrame = Instance.new("Frame")
local Title = Instance.new("TextLabel")

-- Функции для UI элементов
function CreateLabel(parent, text, x, y, size, color)
    local label = Instance.new("TextLabel")
    label.Parent = parent
    label.Size = UDim2.new(0, 200, 0, size or 20)
    label.Position = UDim2.new(0, x, 0, y)
    label.Text = text
    label.TextColor3 = color or Color3.fromRGB(220, 220, 220)
    label.BackgroundTransparency = 1
    label.Font = Enum.Font.Gotham
    label.TextSize = 14
    label.TextXAlignment = Enum.TextXAlignment.Left
    return label
end

function CreateToggle(parent, text, x, y, value, callback)
    local toggle = Instance.new("TextButton")
    toggle.Parent = parent
    toggle.Size = UDim2.new(0, 200, 0, 30)
    toggle.Position = UDim2.new(0, x, 0, y)
    toggle.Text = text .. ": " .. (value and "ON" or "OFF")
    toggle.TextColor3 = value and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
    toggle.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    toggle.Font = Enum.Font.Gotham
    toggle.TextSize = 14
    toggle.BorderSizePixel = 0
    
    toggle.MouseButton1Click:Connect(function()
        local newVal = not value
        toggle.Text = text .. ": " .. (newVal and "ON" or "OFF")
        toggle.TextColor3 = newVal and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(255, 100, 100)
        callback(newVal)
    end)
    
    return toggle
end

function CreateButton(parent, text, x, y, w, h, callback)
    local button = Instance.new("TextButton")
    button.Parent = parent
    button.Size = UDim2.new(0, w, 0, h)
    button.Position = UDim2.new(0, x, 0, y)
    button.Text = text
    button.TextColor3 = Color3.fromRGB(220, 220, 220)
    button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    button.Font = Enum.Font.Gotham
    button.TextSize = 14
    button.BorderSizePixel = 0
    
    button.MouseEnter:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    end)
    
    button.MouseLeave:Connect(function()
        button.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    end)
    
    button.MouseButton1Click:Connect(callback)
    
    return button
end

function CreateSlider(parent, x, y, w, callback, value, min, max, labelText, isVector)
    local container = Instance.new("Frame")
    container.Parent = parent
    container.Size = UDim2.new(0, w, 0, 50)
    container.Position = UDim2.new(0, x, 0, y)
    container.BackgroundTransparency = 1
    
    local labelTextValue = isVector and 
        string.format("%s: X:%.1f Y:%.1f Z:%.1f", labelText, value.X, value.Y, value.Z) or
        labelText .. ": " .. math.floor(value)
    
    local label = CreateLabel(container, labelTextValue, 0, 0, 20)
    
    local slider = Instance.new("Frame")
    slider.Size = UDim2.new(1, 0, 0, 20)
    slider.Position = UDim2.new(0, 0, 0, 25)
    slider.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
    slider.BorderSizePixel = 0
    slider.Parent = container
    
    local currentValue = isVector and value.X or value
    
    local fill = Instance.new("Frame")
    fill.Parent = slider
    fill.Size = UDim2.new((currentValue - min) / (max - min), 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(80, 150, 255)
    fill.BorderSizePixel = 0
    
    local button = Instance.new("TextButton")
    button.Parent = slider
    button.Size = UDim2.new(0, 10, 1, 0)
    button.BackgroundColor3 = Color3.fromRGB(220, 220, 220)
    button.Text = ""
    button.Position = UDim2.new((currentValue - min) / (max - min), -5, 0, 0)
    button.ZIndex = 2
    
    local dragging = false
    
    button.MouseButton1Down:Connect(function()
        dragging = true
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
            local relativeX = math.clamp((input.Position.X - slider.AbsolutePosition.X) / slider.AbsoluteSize.X, 0, 1)
            local val = min + (max - min) * relativeX
            
            button.Position = UDim2.new(relativeX, -5, 0, 0)
            fill.Size = UDim2.new(relativeX, 0, 1, 0)
            
            if isVector then
                Settings.HitboxExpander.Size = Vector3.new(val, val, val)
                label.Text = string.format("%s: X:%.1f Y:%.1f Z:%.1f", labelText, 
                    Settings.HitboxExpander.Size.X,
                    Settings.HitboxExpander.Size.Y,
                    Settings.HitboxExpander.Size.Z)
                UpdateHitboxSizes()
            else
                val = math.floor(val)
                label.Text = labelText .. ": " .. val
                callback(val)
            end
        end
    end)
    
    return container
end

-- Создание основного меню
function CreateMainGUI()
    if game:GetService("CoreGui"):FindFirstChild("RomanceHub") then
        game:GetService("CoreGui").RomanceHub:Destroy()
    end
    
    ScreenGui.Parent = game:GetService("CoreGui")
    
    -- Основной фрейм
    MainFrame.Name = "MainFrame"
    MainFrame.Parent = ScreenGui
    MainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 15)
    MainFrame.BorderColor3 = Color3.fromRGB(40, 40, 40)
    MainFrame.BorderSizePixel = 2
    MainFrame.Size = UDim2.new(0, 500, 0, 400)
    MainFrame.Position = UDim2.new(0.5, -250, 0.5, -200)
    MainFrame.Active = true
    MainFrame.Draggable = true
    MainFrame.Visible = false
    
    -- Звездный фон на меню
    local starsContainer = Instance.new("Frame")
    starsContainer.Name = "StarsContainer"
    starsContainer.Size = UDim2.new(1, 0, 1, 0)
    starsContainer.BackgroundTransparency = 1
    starsContainer.Parent = MainFrame
    starsContainer.ZIndex = 0
    
    -- Анимация звезд
    spawn(function()
        while wait(0.3) and starsContainer.Parent do
            for i = 1, 8 do
                local star = Instance.new("Frame")
                star.Size = UDim2.new(0, 2, 0, 2)
                star.Position = UDim2.new(0, math.random(0, 480), 0, math.random(0, 380))
                star.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
                star.BorderSizePixel = 0
                star.ZIndex = 1
                star.Parent = starsContainer
                
                spawn(function()
                    for i = 0, 1, 0.1 do
                        if star then
                            star.BackgroundTransparency = i
                            wait(0.05)
                        end
                    end
                    if star then
                        star:Destroy()
                    end
                end)
            end
        end
    end)
    
    -- Заголовок
    Title.Name = "Title"
    Title.Parent = MainFrame
    Title.Size = UDim2.new(1, 0, 0, 40)
    Title.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    Title.Text = "RomanceHub"
    Title.TextColor3 = Color3.fromRGB(220, 220, 220)
    Title.Font = Enum.Font.GothamBold
    Title.TextSize = 20
    Title.ZIndex = 2
    
    -- Панель вкладок
    TabButtons.Name = "TabButtons"
    TabButtons.Parent = MainFrame
    TabButtons.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
    TabButtons.BorderSizePixel = 0
    TabButtons.Position = UDim2.new(0, 0, 0, 40)
    TabButtons.Size = UDim2.new(0, 120, 0, 360)
    TabButtons.ZIndex = 2
    
    -- Контент
    ContentFrame.Name = "ContentFrame"
    ContentFrame.Parent = MainFrame
    ContentFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
    ContentFrame.BorderSizePixel = 0
    ContentFrame.Position = UDim2.new(0, 120, 0, 40)
    ContentFrame.Size = UDim2.new(0, 380, 0, 360)
    ContentFrame.ZIndex = 2
    
    -- Создание вкладок
    CreateTabs()
end

function CreateTabs()
    local tabs = {"Mics", "Visual", "Connection"}
    local tabContents = {}
    
    for i, tabName in ipairs(tabs) do
        -- Кнопка вкладки
        local tabBtn = Instance.new("TextButton")
        tabBtn.Name = tabName .. "Btn"
        tabBtn.Parent = TabButtons
        tabBtn.Size = UDim2.new(1, 0, 0, 40)
        tabBtn.Position = UDim2.new(0, 0, 0, (i-1)*40)
        tabBtn.BackgroundColor3 = i == 1 and Color3.fromRGB(40, 40, 40) or Color3.fromRGB(30, 30, 30)
        tabBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
        tabBtn.Text = tabName
        tabBtn.Font = Enum.Font.Gotham
        tabBtn.TextSize = 14
        tabBtn.BorderSizePixel = 0
        tabBtn.ZIndex = 3
        
        tabBtn.MouseEnter:Connect(function()
            if tabBtn.BackgroundColor3 ~= Color3.fromRGB(40, 40, 40) then
                tabBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 35)
            end
        end)
        
        tabBtn.MouseLeave:Connect(function()
            local isActive = false
            for name, content in pairs(tabContents) do
                if content.Visible then
                    if name == tabName then
                        isActive = true
                        break
                    end
                end
            end
            
            if not isActive then
                tabBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
            end
        end)
        
        -- Контент вкладки
        local tabContent = Instance.new("ScrollingFrame")
        tabContent.Name = tabName .. "Content"
        tabContent.Parent = ContentFrame
        tabContent.Size = UDim2.new(1, 0, 1, 0)
        tabContent.BackgroundTransparency = 1
        tabContent.ScrollBarThickness = 4
        tabContent.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 80)
        tabContent.Visible = (i == 1)
        tabContent.ZIndex = 3
        tabContents[tabName] = tabContent
        
        -- Переключение
        tabBtn.MouseButton1Click:Connect(function()
            for btnName, content in pairs(tabContents) do
                content.Visible = false
                local otherBtn = TabButtons:FindFirstChild(btnName .. "Btn")
                if otherBtn then
                    otherBtn.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
                end
            end
            
            tabContent.Visible = true
            tabBtn.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        end)
    end
    
    -- Заполнение вкладок
    FillMicsTab(tabContents["Mics"])
    FillVisualTab(tabContents["Visual"])
    FillConnectionTab(tabContents["Connection"])
end

function FillMicsTab(tab)
    local yOffset = 10
    
    CreateLabel(tab, "Hitbox Expander", 10, yOffset, 24, Color3.fromRGB(255, 100, 100))
    yOffset = yOffset + 35
    
    -- Включение Hitbox Expander
    CreateToggle(tab, "Включить Hitbox Expander", 10, yOffset, Settings.HitboxExpander.Enabled, function(val)
        Settings.HitboxExpander.Enabled = val
        if val then
            StartHitboxExpander()
        else
            StopHitboxExpander()
        end
        print("Hitbox Expander:", val and "Включен" or "Выключен")
    end)
    yOffset = yOffset + 45
    
    -- Размер Hitbox
    CreateSlider(tab, 10, yOffset, 250, function(val)
        Settings.HitboxExpander.Size = Vector3.new(val, val, val)
    end, Settings.HitboxExpander.Size.X, 1, 20, "Размер хитбокса", true)
    yOffset = yOffset + 60
    
    -- Прозрачность
    CreateSlider(tab, 10, yOffset, 250, function(val)
        Settings.HitboxExpander.Transparency = val / 100
        UpdateHitboxTransparency()
    end, Settings.HitboxExpander.Transparency * 100, 0, 100, "Прозрачность")
    yOffset = yOffset + 60
    
    -- Проверка команды
    CreateToggle(tab, "Проверка команды", 10, yOffset, Settings.HitboxExpander.TeamCheck, function(val)
        Settings.HitboxExpander.TeamCheck = val
        UpdateHitboxTeamCheck()
    end)
    yOffset = yOffset + 40
    
    -- Кнопка сброса
    CreateButton(tab, "Сбросить настройки", 10, yOffset, 180, 35, function()
        Settings.HitboxExpander.Size = Vector3.new(5, 5, 5)
        Settings.HitboxExpander.Transparency = 0.7
        Settings.HitboxExpander.Color = Color3.fromRGB(255, 50, 50)
        UpdateHitboxSizes()
        UpdateHitboxTransparency()
        print("Настройки Hitbox Expander сброшены")
    end)
end

function FillVisualTab(tab)
    local yOffset = 10
    
    CreateLabel(tab, "Visual Settings", 10, yOffset, 24, Color3.fromRGB(255, 150, 100))
    yOffset = yOffset + 35
    
    -- Смена неба
    CreateLabel(tab, "Тип неба:", 10, yOffset)
    yOffset = yOffset + 25
    
    local skyTypes = {"Default", "Purple", "Blue", "Red", "Yellow"}
    local currentSky = Settings.Visual.Sky
    
    for i, skyType in ipairs(skyTypes) do
        local btn = CreateButton(tab, skyType, 10 + ((i-1)*70), yOffset, 60, 30, function()
            Settings.Visual.Sky = skyType
            ApplySkybox()
            
            -- Обновляем цвет кнопок
            for j = 1, #skyTypes do
                local otherBtnName = skyTypes[j] .. "Btn"
                local otherBtn = tab:FindFirstChild(otherBtnName)
                if otherBtn then
                    otherBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
                    otherBtn.TextColor3 = Color3.fromRGB(220, 220, 220)
                end
            end
            
            btn.BackgroundColor3 = Color3.fromRGB(70, 120, 200)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
            print("Небо изменено на:", skyType)
        end)
        
        btn.Name = skyType .. "Btn"
        
        if skyType == currentSky then
            btn.BackgroundColor3 = Color3.fromRGB(70, 120, 200)
            btn.TextColor3 = Color3.fromRGB(255, 255, 255)
        end
    end
    yOffset = yOffset + 45
    
    -- ESP
    CreateToggle(tab, "Включить ESP", 10, yOffset, Settings.Visual.ESP.Enabled, function(val)
        Settings.Visual.ESP.Enabled = val
        if val then
            StartESP()
        else
            StopESP()
        end
        print("ESP:", val and "Включен" or "Выключен")
    end)
    yOffset = yOffset + 40
    
    CreateToggle(tab, "Box ESP", 30, yOffset, Settings.Visual.ESP.Box, function(val)
        Settings.Visual.ESP.Box = val
    end)
    yOffset = yOffset + 35
    
    CreateToggle(tab, "Имена игроков", 30, yOffset, Settings.Visual.ESP.Name, function(val)
        Settings.Visual.ESP.Name = val
    end)
    yOffset = yOffset + 35
    
    CreateToggle(tab, "Полоска здоровья", 30, yOffset, Settings.Visual.ESP.HealthBar, function(val)
        Settings.Visual.ESP.HealthBar = val
    end)
    yOffset = yOffset + 35
    
    CreateToggle(tab, "Линии к игрокам", 30, yOffset, Settings.Visual.ESP.Tracers, function(val)
        Settings.Visual.ESP.Tracers = val
    end)
    
    -- Устанавливаем размер контента
    tab.CanvasSize = UDim2.new(0, 0, 0, yOffset + 50)
end

function FillConnectionTab(tab)
    local yOffset = 50
    
    -- Discord иконка
    local discordIcon = Instance.new("ImageLabel")
    discordIcon.Name = "DiscordIcon"
    discordIcon.Parent = tab
    discordIcon.Size = UDim2.new(0, 100, 0, 100)
    discordIcon.Position = UDim2.new(0.5, -50, 0, yOffset)
    discordIcon.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    discordIcon.BorderSizePixel = 0
    discordIcon.Image = "rbxassetid://11244518294"
    
    yOffset = yOffset + 120
    
    -- Табличка с текстом
    local plate = Instance.new("Frame")
    plate.Name = "InfoPlate"
    plate.Parent = tab
    plate.Size = UDim2.new(0, 300, 0, 60)
    plate.Position = UDim2.new(0.5, -150, 0, yOffset)
    plate.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
    plate.BorderSizePixel = 0
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Parent = plate
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = "Discord: psychokid00\nСоздатель: RomanceHub"
    textLabel.TextColor3 = Color3.fromRGB(220, 220, 220)
    textLabel.Font = Enum.Font.Gotham
    textLabel.TextSize = 16
    textLabel.TextWrapped = true
    
    -- Устанавливаем размер контента
    tab.CanvasSize = UDim2.new(0, 0, 0, yOffset + 100)
end

-- Hitbox Expander System
function StartHitboxExpander()
    StopHitboxExpander()
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player then
            if Settings.HitboxExpander.TeamCheck and player.Team == Player.Team then
                continue
            end
            
            CreateHitbox(player)
        end
    end
    
    local playerAddedConn = Players.PlayerAdded:Connect(function(player)
        if player ~= Player then
            CreateHitbox(player)
        end
    end)
    
    local playerRemovingConn = Players.PlayerRemoving:Connect(function(player)
        RemoveHitbox(player)
    end)
    
    table.insert(HitboxParts, playerAddedConn)
    table.insert(HitboxParts, playerRemovingConn)
end

function CreateHitbox(player)
    if not player.Character then return end
    
    local character = player.Character
    local hitbox = Instance.new("Part")
    hitbox.Name = "HitboxExpander_" .. player.Name
    hitbox.Size = Settings.HitboxExpander.Size
    hitbox.Transparency = Settings.HitboxExpander.Transparency
    hitbox.Color = Settings.HitboxExpander.Color
    hitbox.Material = Enum.Material.Neon
    hitbox.CanCollide = false
    hitbox.Anchored = true
    hitbox.Parent = workspace
    
    local weld = Instance.new("Weld")
    weld.Part0 = character:WaitForChild("HumanoidRootPart", 5)
    weld.Part1 = hitbox
    weld.C0 = CFrame.new()
    weld.Parent = hitbox
    
    player.HitboxPart = hitbox
    
    -- Обновление позиции
    local updateConn = RunService.RenderStepped:Connect(function()
        if not character.Parent or not character:FindFirstChild("HumanoidRootPart") then
            hitbox:Destroy()
            updateConn:Disconnect()
            return
        end
        
        local root = character.HumanoidRootPart
        hitbox.CFrame = root.CFrame
        hitbox.Visible = Settings.HitboxExpander.Enabled
        
        -- Проверка команды
        if Settings.HitboxExpander.TeamCheck and player.Team == Player.Team then
            hitbox.Visible = false
        end
    end)
    
    table.insert(HitboxParts, updateConn)
end

function UpdateHitboxSizes()
    for _, player in pairs(Players:GetPlayers()) do
        if player.HitboxPart then
            player.HitboxPart.Size = Settings.HitboxExpander.Size
        end
    end
end

function UpdateHitboxTransparency()
    for _, player in pairs(Players:GetPlayers()) do
        if player.HitboxPart then
            player.HitboxPart.Transparency = Settings.HitboxExpander.Transparency
        end
    end
end

function UpdateHitboxTeamCheck()
    for _, player in pairs(Players:GetPlayers()) do
        if player.HitboxPart then
            if Settings.HitboxExpander.TeamCheck and player.Team == Player.Team then
                player.HitboxPart.Visible = false
            else
                player.HitboxPart.Visible = Settings.HitboxExpander.Enabled
            end
        end
    end
end

function RemoveHitbox(player)
    if player.HitboxPart then
        player.HitboxPart:Destroy()
        player.HitboxPart = nil
    end
end

function StopHitboxExpander()
    for _, conn in pairs(HitboxParts) do
        if typeof(conn) == "RBXScriptConnection" then
            conn:Disconnect()
        end
    end
    HitboxParts = {}
    
    for _, player in pairs(Players:GetPlayers()) do
        RemoveHitbox(player)
    end
end

-- Skybox System
function ApplySkybox()
    local skybox = SkyBoxes[Settings.Visual.Sky] or SkyBoxes.Default
    
    -- Применяем текстуры к небу
    for property, textureId in pairs(skybox) do
        if Lighting[property] then
            Lighting[property] = textureId
        end
    end
    
    -- Также меняем цвет атмосферы для соответствия
    local skyColors = {
        Default = Color3.fromRGB(178, 178, 178),
        Purple = Color3.fromRGB(150, 50, 200),
        Blue = Color3.fromRGB(50, 100, 200),
        Red = Color3.fromRGB(200, 50, 50),
        Yellow = Color3.fromRGB(200, 200, 50)
    }
    
    local color = skyColors[Settings.Visual.Sky] or skyColors.Default
    
    local tweenInfo = TweenInfo.new(1, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local tween = TweenService:Create(Lighting, tweenInfo, {
        Ambient = color,
        OutdoorAmbient = color
    })
    tween:Play()
end

-- ESP System
local ESPFolder = Instance.new("Folder")
ESPFolder.Name = "RomanceHubESP"

function StartESP()
    StopESP()
    
    ESPFolder.Parent = game:GetService("CoreGui")
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player then
            CreateESP(player)
        end
    end
    
    local playerAddedConn = Players.PlayerAdded:Connect(function(player)
        CreateESP(player)
    end)
    
    local playerRemovingConn = Players.PlayerRemoving:Connect(function(player)
        RemoveESP(player)
    end)
    
    table.insert(ESPConnections, playerAddedConn)
    table.insert(ESPConnections, playerRemovingConn)
    
    -- Обновление ESP каждый кадр
    local updateConn = RunService.RenderStepped:Connect(function()
        if not Settings.Visual.ESP.Enabled then return end
        
        for _, player in pairs(Players:GetPlayers()) do
            if player ~= Player and player.Character then
                UpdateESP(player)
            end
        end
    end)
    
    table.insert(ESPConnections, updateConn)
end

function CreateESP(player)
    if not player.Character then return end
    
    local esp = {
        Box = nil,
        Name = nil,
        HealthBar = nil,
        HealthFill = nil,
        Tracer = nil
    }
    
    -- Box ESP
    if Settings.Visual.ESP.Box then
        local box = Instance.new("BoxHandleAdornment")
        box.Name = player.Name .. "_Box"
        box.Adornee = player.Character:WaitForChild("HumanoidRootPart", 5)
        box.AlwaysOnTop = true
        box.ZIndex = 10
        box.Size = Vector3.new(4, 6, 1)
        box.Color3 = Color3.fromRGB(255, 50, 50)
        box.Transparency = 0.3
        box.Parent = ESPFolder
        esp.Box = box
    end
    
    -- Name ESP
    if Settings.Visual.ESP.Name then
        local billboard = Instance.new("BillboardGui")
        billboard.Name = player.Name .. "_Name"
        billboard.Adornee = player.Character:WaitForChild("Head", 5)
        billboard.Size = UDim2.new(0, 200, 0, 50)
        billboard.StudsOffset = Vector3.new(0, 2.5, 0)
        billboard.AlwaysOnTop = true
        
        local label = Instance.new("TextLabel")
        label.Size = UDim2.new(1, 0, 1, 0)
        label.BackgroundTransparency = 1
        label.Text = player.Name
        label.TextColor3 = Color3.fromRGB(255, 255, 255)
        label.Font = Enum.Font.GothamBold
        label.TextSize = 14
        label.TextStrokeTransparency = 0.5
        label.Parent = billboard
        
        billboard.Parent = ESPFolder
        esp.Name = billboard
    end
    
    -- Health Bar
    if Settings.Visual.ESP.HealthBar then
        local healthBar = Instance.new("BillboardGui")
        healthBar.Name = player.Name .. "_HealthBar"
        healthBar.Adornee = player.Character:WaitForChild("HumanoidRootPart", 5)
        healthBar.Size = UDim2.new(0, 50, 0, 6)
        healthBar.StudsOffset = Vector3.new(0, 3.5, 0)
        healthBar.AlwaysOnTop = true
        
        local background = Instance.new("Frame")
        background.Size = UDim2.new(1, 0, 1, 0)
        background.BackgroundColor3 = Color3.fromRGB(40, 40, 40)
        background.BorderSizePixel = 1
        background.BorderColor3 = Color3.fromRGB(80, 80, 80)
        background.Parent = healthBar
        
        local fill = Instance.new("Frame")
        fill.Size = UDim2.new(1, 0, 1, 0)
        fill.BackgroundColor3 = Color3.fromRGB(0, 255, 0)
        fill.BorderSizePixel = 0
        fill.Parent = background
        
        healthBar.Parent = ESPFolder
        esp.HealthBar = healthBar
        esp.HealthFill = fill
    end
    
    -- Tracers
    if Settings.Visual.ESP.Tracers then
        local tracer = Instance.new("Frame")
        tracer.Name = player.Name .. "_Tracer"
        tracer.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
        tracer.BorderSizePixel = 0
        tracer.Size = UDim2.new(0, 2, 0, 2)
        tracer.Parent = ESPFolder
        esp.Tracer = tracer
    end
    
    player.ESPObjects = esp
end

function UpdateESP(player)
    if not player.ESPObjects then return end
    
    local esp = player.ESPObjects
    local character = player.Character
    if not character then return end
    
    local root = character:FindFirstChild("HumanoidRootPart")
    local head = character:FindFirstChild("Head")
    local humanoid = character:FindFirstChildOfClass("Humanoid")
    
    if not root or not head then return end
    
    local camera = Workspace.CurrentCamera
    local screenPos, onScreen = camera:WorldToViewportPoint(root.Position)
    
    -- Обновление позиции Box
    if esp.Box then
        esp.Box.Adornee = root
        esp.Box.Visible = onScreen and Settings.Visual.ESP.Box
    end
    
    -- Обновление Health Bar
    if esp.HealthBar and esp.HealthFill and humanoid then
        local healthPercent = humanoid.Health / humanoid.MaxHealth
        esp.HealthFill.Size = UDim2.new(healthPercent, 0, 1, 0)
        esp.HealthFill.BackgroundColor3 = Color3.fromRGB(
            255 * (1 - healthPercent),
            255 * healthPercent,
            0
        )
        esp.HealthBar.Visible = onScreen and Settings.Visual.ESP.HealthBar
    end
    
    -- Обновление Tracers
    if esp.Tracer and onScreen then
        esp.Tracer.Visible = Settings.Visual.ESP.Tracers
        esp.Tracer.Position = UDim2.new(0, screenPos.X, 0, screenPos.Y)
        
        -- Линия от центра экрана к игроку
        local center = Vector2.new(camera.ViewportSize.X / 2, camera.ViewportSize.Y / 2)
        local playerPos = Vector2.new(screenPos.X, screenPos.Y)
        local distance = (playerPos - center).Magnitude
        
        if distance > 50 then
            esp.Tracer.Rotation = math.deg(math.atan2(playerPos.Y - center.Y, playerPos.X - center.X))
            esp.Tracer.Size = UDim2.new(0, distance, 0, 1)
            esp.Tracer.Position = UDim2.new(0, center.X, 0, center.Y)
        end
    end
end

function RemoveESP(player)
    if player.ESPObjects then
        for _, obj in pairs(player.ESPObjects) do
            if obj then
                obj:Destroy()
            end
        end
        player.ESPObjects = nil
    end
end

function StopESP()
    for _, conn in pairs(ESPConnections) do
        conn:Disconnect()
    end
    ESPConnections = {}
    
    if ESPFolder then
        ESPFolder:ClearAllChildren()
    end
end

-- Key System
KeyButton.MouseButton1Click:Connect(function()
    local inputKey = KeyInput.Text
    
    if inputKey == Settings.Key then
        KeyGui.Enabled = false
        CreateMainGUI()
        MainFrame.Visible = true
        ApplySkybox() -- Применяем выбранное небо при активации
        print("RomanceHub активирован!")
    else
        KeyInput.Text = ""
        KeyInput.PlaceholderText = "Неверный ключ!"
        wait(1)
        KeyInput.PlaceholderText = "Введите ключ..."
    end
end)

-- Основной цикл
function Main()
    UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode == Settings.MenuKey then
            MainFrame.Visible = not MainFrame.Visible
        end
    end)
end

-- Запуск
Main()
print("RomanceHub загружен. Введите ключ 'Romance' в появившемся окне.")
