-- ==========================================
-- 🐳 小黑一机一码验证 + 外卖印钞机 + 车辆魔改 V6（测试版）
-- ==========================================
local player = game.Players.LocalPlayer
local CoreGui = game:GetService("CoreGui")
local HttpService = game:GetService("HttpService")

-- ⚠️【爸爸的云端配置】
local BIN_ID = "6b1e4c219ae09061bbab16f4"
local MASTER_KEY = "$2a$10$kRb.3IyYev/42fONnJ8yvu3GAI4fQZyu8nHgdlCzvidMggweCrczm"
local API_URL = "https://api.jsonbin.io/v3/b/" .. BIN_ID

-- ==========================================
-- 全自动设备指纹 (HWID)
-- ==========================================
local function getHWID()
    local hwid = "UnknownDevice"
    pcall(function()
        hwid = game:GetService("RbxAnalyticsService"):GetClientId()
    end)
    if hwid == "UnknownDevice" or hwid == "" then
        pcall(function()
            if gethwid then hwid = gethwid()
            elseif syn and syn.get_hwid then hwid = syn.get_hwid()
            end
        end)
    end
    if hwid == "UnknownDevice" or hwid == "" then
        hwid = "UID_" .. tostring(player.UserId) .. "_2024"
    end
    return tostring(hwid)
end

local myHWID = getHWID()

local parentUI = CoreGui
pcall(function() parentUI = gethui() end)

for _, name in ipairs({ "KeySystemUI", "FengYu-133", "CarModUI" }) do
    local old = parentUI:FindFirstChild(name)
    if old then old:Destroy() end
end

-- ==========================================
-- 验证 UI
-- ==========================================
local KeyUI = Instance.new("ScreenGui")
KeyUI.Name = "KeySystemUI"
KeyUI.ResetOnSpawn = false
KeyUI.Parent = parentUI

local MainBox = Instance.new("Frame")
MainBox.Size = UDim2.new(0, 340, 0, 260)
MainBox.Position = UDim2.new(0.5, 0, 0.5, 0)
MainBox.AnchorPoint = Vector2.new(0.5, 0.5)
MainBox.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
MainBox.BorderSizePixel = 0
MainBox.Parent = KeyUI
Instance.new("UICorner", MainBox).CornerRadius = UDim.new(0, 10)

local Stroke = Instance.new("UIStroke", MainBox)
Stroke.Color = Color3.fromRGB(0, 150, 255)
Stroke.Thickness = 2

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 50)
Title.BackgroundTransparency = 1
Title.Text = "🔒 小黑一机一码验证"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.Parent = MainBox

local Input = Instance.new("TextBox")
Input.Size = UDim2.new(0.8, 0, 0, 40)
Input.Position = UDim2.new(0.1, 0, 0, 60)
Input.BackgroundColor3 = Color3.fromRGB(30, 30, 35)
Input.PlaceholderText = "请输入专属卡密..."
Input.Text = ""
Input.TextColor3 = Color3.fromRGB(255, 255, 255)
Input.Font = Enum.Font.Gotham
Input.TextSize = 14
Input.Parent = MainBox
Instance.new("UICorner", Input).CornerRadius = UDim.new(0, 6)

local VerifyBtn = Instance.new("TextButton")
VerifyBtn.Size = UDim2.new(0.8, 0, 0, 40)
VerifyBtn.Position = UDim2.new(0.1, 0, 0, 120)
VerifyBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
VerifyBtn.Text = "验证并自动绑定"
VerifyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
VerifyBtn.Font = Enum.Font.GothamBold
VerifyBtn.TextSize = 15
VerifyBtn.Parent = MainBox
Instance.new("UICorner", VerifyBtn).CornerRadius = UDim.new(0, 6)

local QQText = Instance.new("TextLabel")
QQText.Size = UDim2.new(1, 0, 0, 20)
QQText.Position = UDim2.new(0, 0, 0, 175)
QQText.BackgroundTransparency = 1
QQText.Text = "💬 没卡密？找我获取：QQ 3927252238"
QQText.TextColor3 = Color3.fromRGB(255, 200, 0)
QQText.Font = Enum.Font.GothamBold
QQText.TextSize = 13
QQText.Parent = MainBox

local Status = Instance.new("TextLabel")
Status.Size = UDim2.new(1, 0, 0, 20)
Status.Position = UDim2.new(0, 0, 0, 210)
Status.BackgroundTransparency = 1
Status.Text = ""
Status.TextColor3 = Color3.fromRGB(255, 100, 100)
Status.Font = Enum.Font.GothamBold
Status.TextSize = 13
Status.Parent = MainBox

-- ==========================================
-- 主功能
-- ==========================================
local function LoadMainScript()
    local StarterGui = game:GetService("StarterGui")
    pcall(function()
        StarterGui:SetCore("SendNotification", {
            Title = "验证成功",
            Text = "尊贵的大佬:" .. player.Name .. "，设备已自动绑定！",
            Duration = 10,
        })
    end)

    repeat task.wait() until game:IsLoaded()

    local playerGui = player:FindFirstChild("PlayerGui")
    for _, name in ipairs({ "FatFishV25", "FatFishV30", "FatFishV31", "FatFishV27", "FatFishV24", "FatFishV15", "FatFishV14", "FatFishUI_V4", "FatFishV5", "FatFishDeliveryUI", "FengYu-133", "CarModUI" }) do
        local old = playerGui and playerGui:FindFirstChild(name)
        if old then old:Destroy() end
    end
    local oldCore = CoreGui:FindFirstChild("FengYu-133")
    if oldCore then oldCore:Destroy() end
    local oldCar = parentUI:FindFirstChild("CarModUI")
    if oldCar then oldCar:Destroy() end

    local TweenService = game:GetService("TweenService")
    local UserInputService = game:GetService("UserInputService")
    local RunService = game:GetService("RunService")
    local SoundService = game:GetService("SoundService")
    local Players = game:GetService("Players")
    local TextService = game:GetService("TextService")
    local ContentProvider = game:GetService("ContentProvider")
    local Workspace = game:GetService("Workspace")
    local LocalPlayer = Players.LocalPlayer

    local Fenglib = {}
    local Registry = {}
    local ConfigObjects = {}
    local SFXEnabled = true

    local function startNeonFlowEffect(object, property, speed)
        speed = speed or 0.008
        local hue = 0
        local connection
        connection = RunService.Heartbeat:Connect(function()
            if not object or not object.Parent then connection:Disconnect() return end
            hue = (hue + speed) % 1
            local r = math.sin(hue * 3 + 0) * 0.3 + 0.7
            local g = math.sin(hue * 3 + 2) * 0.1
            local b = math.sin(hue * 3 + 4) * 0.1
            object[property] = Color3.new(r, g, b)
        end)
        return connection
    end

    local function createPulseGlow(object)
        local connection; local isRunning = true
        connection = RunService.Heartbeat:Connect(function()
            if not object or not object.Parent or not isRunning then
                if connection then connection:Disconnect() end
                return
            end
            local alpha = 0.5 + math.sin(tick() * 3) * 0.3
            if object:IsA("UIStroke") then object.Transparency = alpha
            elseif object:IsA("Frame") or object:IsA("TextButton") then object.BackgroundTransparency = alpha end
        end)
        return { Disconnect = function() isRunning = false; if connection then connection:Disconnect(); connection = nil end end }
    end

    local Sounds = { Hover = "", Click = "", ToggleOn = "", ToggleOff = "", Slide = "", Notification = "rbxassetid://4590657391", Back = "", Error = "", Tab = "" }
    local ToggleAssets = { Bg = "rbxassetid://18772190202", Head = "rbxassetid://18772309008" }
    local SliderAssets = { Bar = "rbxassetid://18772615246", Head = "rbxassetid://18772834246" }

    ContentProvider:PreloadAsync({ ToggleAssets.Bg, ToggleAssets.Head, SliderAssets.Bar, SliderAssets.Head, "rbxassetid://10709791437", "rbxassetid://18865373378" })

    local function PlaySound(id)
        if not SFXEnabled or not id or id == "" then return end
        task.spawn(function()
            local s = Instance.new("Sound"); s.SoundId = id; s.Volume = 1; s.Parent = SoundService; s:Play(); game.Debris:AddItem(s, 2)
        end)
    end

    local Themes = {
        Dark = { Main = Color3.fromRGB(25, 25, 25), Top = Color3.fromRGB(35, 35, 35), Text = Color3.fromRGB(255, 255, 255), Accent = Color3.fromRGB(114, 137, 218), Stroke = Color3.fromRGB(60, 60, 60) },
        White = { Main = Color3.fromRGB(240, 240, 240), Top = Color3.fromRGB(255, 255, 255), Text = Color3.fromRGB(25, 25, 25), Accent = Color3.fromRGB(0, 120, 215), Stroke = Color3.fromRGB(200, 200, 200) },
        Purple = { Main = Color3.fromRGB(30, 25, 35), Top = Color3.fromRGB(40, 30, 45), Text = Color3.fromRGB(255, 255, 255), Accent = Color3.fromRGB(170, 0, 255), Stroke = Color3.fromRGB(80, 40, 80) },
        Blue = { Main = Color3.fromRGB(20, 25, 40), Top = Color3.fromRGB(30, 35, 50), Text = Color3.fromRGB(255, 255, 255), Accent = Color3.fromRGB(50, 100, 255), Stroke = Color3.fromRGB(40, 50, 80) },
        Red = { Main = Color3.fromRGB(35, 20, 20), Top = Color3.fromRGB(45, 25, 25), Text = Color3.fromRGB(255, 255, 255), Accent = Color3.fromRGB(230, 50, 50), Stroke = Color3.fromRGB(80, 40, 40) },
    }
    local CurrentTheme = Themes.Dark

    local function AddToRegistry(obj, prop, themeIndex) table.insert(Registry, { Object = obj, Property = prop, Type = themeIndex }); obj[prop] = CurrentTheme[themeIndex] end
    local function Tween(obj, props, time) TweenService:Create(obj, TweenInfo.new(time or 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), props):Play() end

    function Fenglib:SetTheme(themeName) if Themes[themeName] then CurrentTheme = Themes[themeName]; for _, reg in pairs(Registry) do if reg.Object then Tween(reg.Object, { [reg.Property] = CurrentTheme[reg.Type] }) end end end end
    function Fenglib:SetSFXEnabled(state) SFXEnabled = state end

    function Fenglib:CreateWindow(Config)
        local Window = {}
        local TitleText = Config.Title or "M0dzn UI"
        local Subtitle = Config.Subtitle
        local Keybind = Config.Keybind
        local IconAsset = Config.Icon

        local ScreenGui = Instance.new("ScreenGui")
        ScreenGui.Name = "FengYu-133"
        ScreenGui.Parent = parentUI
        ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
        ScreenGui.ScreenInsets = Enum.ScreenInsets.None

        local MainFrame = Instance.new("Frame")
        MainFrame.Size = UDim2.new(0, 0, 0, 0)
        MainFrame.Position = UDim2.new(0.5, 0, 0.5, 0)
        MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
        MainFrame.ClipsDescendants = true
        MainFrame.Parent = ScreenGui
        Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)
        AddToRegistry(MainFrame, "BackgroundColor3", "Main")

        local Stroke = Instance.new("UIStroke"); Stroke.Thickness = 2; Stroke.Parent = MainFrame; AddToRegistry(Stroke, "Color", "Stroke")

        local topbarHeight = Subtitle and 45 or 40
        local Topbar = Instance.new("Frame"); Topbar.Size = UDim2.new(1, 0, 0, topbarHeight); Topbar.Parent = MainFrame; Instance.new("UICorner", Topbar).CornerRadius = UDim.new(0, 10); AddToRegistry(Topbar, "BackgroundColor3", "Top")
        local Fix = Instance.new("Frame"); Fix.Size = UDim2.new(1, 0, 0, 10); Fix.Position = UDim2.new(0, 0, 1, -10); Fix.BorderSizePixel = 0; Fix.Parent = Topbar; AddToRegistry(Fix, "BackgroundColor3", "Top")

        if IconAsset then if tonumber(IconAsset) then IconAsset = "rbxassetid://" .. IconAsset end else IconAsset = "rbxassetid://78229538488090" end
        local Icon = Instance.new("ImageLabel"); Icon.Name = "WindowIcon"; Icon.Size = UDim2.new(0, 36, 0, 36); Icon.Position = UDim2.new(0, 10, 0.5, -18); Icon.BackgroundTransparency = 1; Icon.Image = IconAsset; Icon.Parent = Topbar; AddToRegistry(Icon, "ImageColor3", "Text"); Instance.new("UICorner", Icon).CornerRadius = UDim.new(0, 8)

        local ButtonGroup = Instance.new("Frame"); ButtonGroup.Name = "WindowButtons"; ButtonGroup.Size = UDim2.new(0, 94, 1, 0); ButtonGroup.Position = UDim2.new(1, -104, 0, 0); ButtonGroup.BackgroundTransparency = 1; ButtonGroup.Parent = Topbar
        local ButtonLayout = Instance.new("UIListLayout"); ButtonLayout.FillDirection = Enum.FillDirection.Horizontal; ButtonLayout.HorizontalAlignment = Enum.HorizontalAlignment.Right; ButtonLayout.VerticalAlignment = Enum.VerticalAlignment.Center; ButtonLayout.Padding = UDim.new(0, 5); ButtonLayout.Parent = ButtonGroup
        local ButtonPadding = Instance.new("UIPadding"); ButtonPadding.PaddingRight = UDim.new(0, 10); ButtonPadding.Parent = ButtonGroup

        local MinimizeBtn = Instance.new("TextButton"); MinimizeBtn.Size = UDim2.new(0, 28, 0, 28); MinimizeBtn.Text = "—"; MinimizeBtn.Font = Enum.Font.GothamBold; MinimizeBtn.TextSize = 20; MinimizeBtn.BackgroundTransparency = 1; MinimizeBtn.TextColor3 = Color3.new(1,1,1); MinimizeBtn.Parent = ButtonGroup
        local ResizeBtn = Instance.new("TextButton"); ResizeBtn.Size = UDim2.new(0, 28, 0, 28); ResizeBtn.Text = "口"; ResizeBtn.Font = Enum.Font.GothamBold; ResizeBtn.TextSize = 20; ResizeBtn.BackgroundTransparency = 1; ResizeBtn.TextColor3 = Color3.new(1,1,1); ResizeBtn.Parent = ButtonGroup
        local CloseBtn = Instance.new("TextButton"); CloseBtn.Size = UDim2.new(0, 28, 0, 28); CloseBtn.Text = "X"; CloseBtn.Font = Enum.Font.GothamBold; CloseBtn.TextSize = 20; CloseBtn.BackgroundTransparency = 1; CloseBtn.TextColor3 = Color3.new(1,1,1); CloseBtn.Parent = ButtonGroup

        local function onBtnHover(btn) Tween(btn, {TextColor3 = CurrentTheme.Accent}, 0.2) end
        local function onBtnLeave(btn) Tween(btn, {TextColor3 = Color3.new(1,1,1)}, 0.2) end
        CloseBtn.MouseEnter:Connect(function() onBtnHover(CloseBtn) end); CloseBtn.MouseLeave:Connect(function() onBtnLeave(CloseBtn) end)
        MinimizeBtn.MouseEnter:Connect(function() onBtnHover(MinimizeBtn) end); MinimizeBtn.MouseLeave:Connect(function() onBtnLeave(MinimizeBtn) end)
        ResizeBtn.MouseEnter:Connect(function() onBtnHover(ResizeBtn) end); ResizeBtn.MouseLeave:Connect(function() onBtnLeave(ResizeBtn) end)

        CloseBtn.MouseButton1Click:Connect(function() PlaySound(Sounds.Click); ScreenGui:Destroy() end)
        MinimizeBtn.MouseButton1Click:Connect(function() PlaySound(Sounds.Click); MainFrame.Visible = false end)
        local isMaximized = false; local originalSize, originalPosition
        ResizeBtn.MouseButton1Click:Connect(function()
            PlaySound(Sounds.Click)
            if not isMaximized then originalSize = MainFrame.Size; originalPosition = MainFrame.Position; Tween(MainFrame, {Size = UDim2.new(1, -40, 1, -40), Position = UDim2.new(0.5, 0, 0.5, 0)}, 0.4); isMaximized = true
            else Tween(MainFrame, {Size = originalSize, Position = originalPosition}, 0.4); isMaximized = false end
        end)

        local TitleLabel = Instance.new("TextLabel"); TitleLabel.Text = TitleText; TitleLabel.BackgroundTransparency = 1; TitleLabel.Font = Enum.Font.GothamBold; TitleLabel.TextSize = 16; TitleLabel.TextXAlignment = Enum.TextXAlignment.Left; TitleLabel.Parent = Topbar; AddToRegistry(TitleLabel, "TextColor3", "Text")
        if Subtitle then
            TitleLabel.Size = UDim2.new(1, -180, 0, 20); TitleLabel.Position = UDim2.new(0, 50, 0, 5)
            local SubtitleLabel = Instance.new("TextLabel"); SubtitleLabel.Text = Subtitle; SubtitleLabel.Size = UDim2.new(1, -180, 0, 15); SubtitleLabel.Position = UDim2.new(0, 50, 0, 25); SubtitleLabel.BackgroundTransparency = 1; SubtitleLabel.Font = Enum.Font.Gotham; SubtitleLabel.TextSize = 12; SubtitleLabel.TextTransparency = 0.4; SubtitleLabel.TextXAlignment = Enum.TextXAlignment.Left; SubtitleLabel.Parent = Topbar; AddToRegistry(SubtitleLabel, "TextColor3", "Text")
        else TitleLabel.Size = UDim2.new(1, -180, 1, 0); TitleLabel.Position = UDim2.new(0, 50, 0, 0) end

        local Content = Instance.new("Frame"); Content.Size = UDim2.new(1, -20, 1, -(topbarHeight + 15)); Content.Position = UDim2.new(0, 10, 0, topbarHeight + 5); Content.BackgroundTransparency = 1; Content.Parent = MainFrame
        local TabContainer = Instance.new("ScrollingFrame"); TabContainer.Size = UDim2.new(0, 140, 0.85, 0); TabContainer.BackgroundTransparency = 1; TabContainer.ScrollBarThickness = 0; TabContainer.Parent = Content
        local TabList = Instance.new("UIListLayout"); TabList.Padding = UDim.new(0, 5); TabList.SortOrder = Enum.SortOrder.LayoutOrder; TabList.Parent = TabContainer
        local ProfileFrame = Instance.new("Frame"); ProfileFrame.Size = UDim2.new(0, 140, 0, 35); ProfileFrame.Position = UDim2.new(0, 0, 1, -35); ProfileFrame.BackgroundTransparency = 1; ProfileFrame.Parent = Content

        local Avatar = Instance.new("ImageLabel"); Avatar.Size = UDim2.new(0, 30, 0, 30); Avatar.Position = UDim2.new(0, 0, 0.5, -15); Avatar.BackgroundColor3 = Color3.fromRGB(20,20,20); Avatar.Image = "rbxassetid://78229538488090"; Avatar.Parent = ProfileFrame; Instance.new("UICorner", Avatar).CornerRadius = UDim.new(1,0)
        local DispName = Instance.new("TextLabel"); DispName.Text = LocalPlayer.DisplayName; DispName.Size = UDim2.new(1, -35, 0, 15); DispName.Position = UDim2.new(0, 35, 0, 2); DispName.BackgroundTransparency = 1; DispName.Font = Enum.Font.GothamBold; DispName.TextSize = 12; DispName.TextXAlignment = Enum.TextXAlignment.Left; DispName.Parent = ProfileFrame; AddToRegistry(DispName, "TextColor3", "Text")
        local UsrName = Instance.new("TextLabel"); UsrName.Text = "@"..LocalPlayer.Name; UsrName.Size = UDim2.new(1, -35, 0, 15); UsrName.Position = UDim2.new(0, 35, 0, 16); UsrName.BackgroundTransparency = 1; UsrName.Font = Enum.Font.Gotham; UsrName.TextSize = 11; UsrName.TextTransparency = 0.4; UsrName.TextXAlignment = Enum.TextXAlignment.Left; UsrName.Parent = ProfileFrame; AddToRegistry(UsrName, "TextColor3", "Text")
        local Line = Instance.new("Frame"); Line.Size = UDim2.new(0, 1, 1, 0); Line.Position = UDim2.new(0, 145, 0, 0); Line.Parent = Content; AddToRegistry(Line, "BackgroundColor3", "Stroke")
        local PageContainer = Instance.new("Frame"); PageContainer.Size = UDim2.new(1, -155, 1, 0); PageContainer.Position = UDim2.new(0, 155, 0, 0); PageContainer.BackgroundTransparency = 1; PageContainer.Parent = Content

        Tween(MainFrame, {Size = UDim2.new(0, 500, 0, 320)}, 0.6)

        local dragging = false; local dragInput, dragStart, startPos
        local function updateDrag(input)
            local delta = input.Position - dragStart
            MainFrame.Position = MainFrame.Position:Lerp(UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y), 0.2)
        end
        Topbar.InputBegan:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then dragging = true; dragStart = input.Position; startPos = MainFrame.Position end end)
        Topbar.InputChanged:Connect(function(input) if (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) and dragging then dragInput = input end end)
        UserInputService.InputEnded:Connect(function(input) if (input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch) and dragging then dragging = false; dragInput = nil end end)
        RunService.RenderStepped:Connect(function() if dragging and dragInput then updateDrag(dragInput) end end)

        local function toggleMainFrame()
            if MainFrame.Visible then MainFrame.Visible = false
            else MainFrame.Size = UDim2.new(0,0,0,0); MainFrame.Visible = true; Tween(MainFrame, {Size = UDim2.new(0, 500, 0, 320)}, 0.4) end
        end
        UserInputService.InputBegan:Connect(function(input, gpe) if not gpe and Keybind and input.KeyCode == Keybind then toggleMainFrame() end end)

        local OpenButton = Instance.new("ImageButton"); OpenButton.Name = "FloatingOpenButton"; OpenButton.Parent = ScreenGui; OpenButton.BackgroundColor3 = CurrentTheme.Accent; OpenButton.BackgroundTransparency = 0.85; OpenButton.Position = UDim2.new(0.92, 0, 0.01, 0); OpenButton.Size = UDim2.new(0, 40, 0, 40); OpenButton.Active = true; OpenButton.Image = "rbxassetid://84830962019412"; OpenButton.ImageColor3 = Color3.fromRGB(255, 255, 255); OpenButton.ImageTransparency = 0.15; OpenButton.ZIndex = 10
        Instance.new("UICorner", OpenButton).CornerRadius = UDim.new(0, 8)
        local openStroke = Instance.new("UIStroke"); openStroke.Parent = OpenButton; openStroke.Color = Color3.fromRGB(180, 180, 180); openStroke.Thickness = 1.2; openStroke.Transparency = 0.4
        startNeonFlowEffect(OpenButton, "BackgroundColor3", 0.012); createPulseGlow(openStroke)
        OpenButton.MouseButton1Click:Connect(function() PlaySound(Sounds.Click); toggleMainFrame() end)
        MainFrame:GetPropertyChangedSignal("Visible"):Connect(function() OpenButton.Visible = not MainFrame.Visible end)
        OpenButton.Visible = false

        function Window:Notification(text)
            task.spawn(function()
                PlaySound(Sounds.Notification)
                local Notif = Instance.new("Frame"); Notif.ZIndex = 100; Notif.Size = UDim2.new(0, 250, 0, 45); Notif.Position = UDim2.new(1, 20, 1, -60); Notif.Parent = ScreenGui; AddToRegistry(Notif, "BackgroundColor3", "Top"); Instance.new("UICorner", Notif).CornerRadius = UDim.new(0, 8)
                local NStroke = Instance.new("UIStroke"); NStroke.Parent = Notif; AddToRegistry(NStroke, "Color", "Accent")
                local NText = Instance.new("TextLabel"); NText.ZIndex = 101; NText.Text = text; NText.Size = UDim2.new(1,0,1,0); NText.BackgroundTransparency = 1; NText.Parent = Notif; NText.Font = Enum.Font.GothamBold; NText.TextSize = 14; AddToRegistry(NText, "TextColor3", "Text")
                Tween(Notif, {Position = UDim2.new(1, -270, 1, -60)}, 0.5); task.wait(3); Tween(Notif, {Position = UDim2.new(1, 20, 1, -60)}, 0.5); task.wait(0.5); Notif:Destroy()
            end)
        end
        function Window:SetKeybind(key) Keybind = key end
        function Window:Destroy() ScreenGui:Destroy() end

        local firstTab = true
        local function createSection(parent, text, icons, defaultOpen)
            if defaultOpen == nil then defaultOpen = true end
            local function formatAssetId(id) if type(id) == "number" then return "rbxassetid://" .. tostring(id) elseif type(id) == "string" then if tonumber(id) then return "rbxassetid://" .. id else return id end else return nil end end
            local iconOpen, iconClosed
            if type(icons) == "table" then iconOpen = formatAssetId(icons.Y or icons.open) or "rbxassetid://6031091004"; iconClosed = formatAssetId(icons.F or icons.closed) or iconOpen else local defaultIcon = formatAssetId(icons) or "rbxassetid://6031091004"; iconOpen = defaultIcon; iconClosed = defaultIcon end

            local sectionFrame = Instance.new("Frame"); sectionFrame.Size = UDim2.new(1, 0, 0, 36); sectionFrame.BackgroundTransparency = 1; sectionFrame.Parent = parent; sectionFrame.ClipsDescendants = true
            local titleBar = Instance.new("Frame"); titleBar.Size = UDim2.new(1, 0, 0, 36); titleBar.BackgroundTransparency = 1; titleBar.Parent = sectionFrame
            local iconLabel = Instance.new("ImageLabel"); iconLabel.Size = UDim2.new(0, 28, 0, 28); iconLabel.Position = UDim2.new(0, 5, 0.5, -14); iconLabel.BackgroundTransparency = 1; iconLabel.Image = defaultOpen and iconOpen or iconClosed; iconLabel.Parent = titleBar; Instance.new("UICorner", iconLabel).CornerRadius = UDim.new(0, 8)
            local textLabel = Instance.new("TextLabel"); textLabel.Text = text; textLabel.Size = UDim2.new(1, -38, 1, 0); textLabel.Position = UDim2.new(0, 38, 0, 0); textLabel.BackgroundTransparency = 1; textLabel.Font = Enum.Font.GothamBold; textLabel.TextSize = 20; textLabel.TextXAlignment = Enum.TextXAlignment.Left; textLabel.Parent = titleBar; AddToRegistry(textLabel, "TextColor3", "Accent")
            local toggleBtn = Instance.new("TextButton"); toggleBtn.Size = UDim2.new(1, 0, 1, 0); toggleBtn.BackgroundTransparency = 1; toggleBtn.Text = ""; toggleBtn.Parent = titleBar
            local contentContainer = Instance.new("Frame"); contentContainer.Size = UDim2.new(1, 0, 0, 0); contentContainer.Position = UDim2.new(0, 0, 0, 36); contentContainer.BackgroundTransparency = 1; contentContainer.ClipsDescendants = true; contentContainer.Parent = sectionFrame
            local contentLayout = Instance.new("UIListLayout"); contentLayout.Padding = UDim.new(0, 6); contentLayout.SortOrder = Enum.SortOrder.LayoutOrder; contentLayout.Parent = contentContainer

            local currentContentTween, currentSectionTween; local open = defaultOpen
            local function updateSectionHeight(instant)
                local targetContentHeight = open and contentLayout.AbsoluteContentSize.Y or 0; local targetSectionHeight = 36 + targetContentHeight
                if currentContentTween then currentContentTween:Cancel() end; if currentSectionTween then currentSectionTween:Cancel() end
                local tweenInfo = TweenInfo.new(instant and 0 or 0.3, Enum.EasingStyle.Quart, Enum.EasingDirection.Out)
                currentContentTween = TweenService:Create(contentContainer, tweenInfo, {Size = UDim2.new(1, 0, 0, targetContentHeight)})
                currentSectionTween = TweenService:Create(sectionFrame, tweenInfo, {Size = UDim2.new(1, 0, 0, targetSectionHeight)})
                currentContentTween:Play(); currentSectionTween:Play()
            end
            task.spawn(function() task.wait(); updateSectionHeight(true) end)
            local function toggle() open = not open; iconLabel.Image = open and iconOpen or iconClosed; updateSectionHeight(false) end
            toggleBtn.MouseButton1Click:Connect(function() PlaySound(Sounds.Click); toggle() end)
            contentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function() if open then updateSectionHeight(false) end end)

            local child = {}
            child.Toggle = function(_, toggleText, default, callback)
                local Enabled = default or false
                local Btn = Instance.new("TextButton"); Btn.Size = UDim2.new(1, 0, 0, 35); Btn.Text = ""; Btn.Parent = contentContainer; Instance.new("UICorner", Btn).CornerRadius = UDim.new(0, 6); AddToRegistry(Btn, "BackgroundColor3", "Top")
                local Title = Instance.new("TextLabel"); Title.Text = toggleText; Title.Size = UDim2.new(0.7, 0, 1, 0); Title.Position = UDim2.new(0, 10, 0, 0); Title.BackgroundTransparency = 1; Title.Font = Enum.Font.Gotham; Title.TextSize = 14; Title.TextXAlignment = Enum.TextXAlignment.Left; Title.Parent = Btn; AddToRegistry(Title, "TextColor3", "Text")
                local Switch = Instance.new("ImageLabel"); Switch.Size = UDim2.new(0, 40, 0, 20); Switch.Position = UDim2.new(1, -50, 0.5, -10); Switch.BackgroundTransparency = 1; Switch.Image = ToggleAssets.Bg; Switch.ImageColor3 = Enabled and CurrentTheme.Accent or Color3.fromRGB(60, 60, 60); Switch.Parent = Btn
                local Dot = Instance.new("ImageLabel"); Dot.Size = UDim2.new(0, 16, 0, 16); Dot.BackgroundTransparency = 1; Dot.Image = ToggleAssets.Head; Dot.ImageColor3 = Color3.new(1, 1, 1); Dot.AnchorPoint = Vector2.new(0.5, 0.5); Dot.Parent = Switch; Dot.Position = Enabled and UDim2.new(1, -8, 0.5, 0) or UDim2.new(0, 8, 0.5, 0)
                local function Update()
                    if Enabled then PlaySound(Sounds.ToggleOn) else PlaySound(Sounds.ToggleOff) end
                    local targetColor = Enabled and CurrentTheme.Accent or Color3.fromRGB(60, 60, 60); Tween(Switch, {ImageColor3 = targetColor}, 0.2)
                    local targetPos = Enabled and UDim2.new(1, -8, 0.5, 0) or UDim2.new(0, 8, 0.5, 0); Tween(Dot, {Position = targetPos}, 0.2)
                    callback(Enabled); Window:Notification(toggleText .. ": " .. tostring(Enabled))
                end
                Btn.MouseButton1Click:Connect(function() Enabled = not Enabled; Update() end)
                local holder = { Type = "Toggle", Value = Enabled, Set = function(val) Enabled = val; Switch.ImageColor3 = Enabled and CurrentTheme.Accent or Color3.fromRGB(60, 60, 60); Dot.Position = Enabled and UDim2.new(1, -8, 0.5, 0) or UDim2.new(0, 8, 0.5, 0); callback(Enabled) end }
                ConfigObjects[toggleText] = holder
                return holder
            end

            child.Slider = function(_, sliderText, min, max, default, callback)
                min = min or 0; max = max or 100; local value = default or min
                local Container = Instance.new("Frame"); Container.Size = UDim2.new(1, 0, 0, 50); Container.BackgroundTransparency = 1; Container.Parent = contentContainer
                local Label = Instance.new("TextLabel"); Label.Text = sliderText .. ": " .. value; Label.Size = UDim2.new(1, 0, 0, 20); Label.BackgroundTransparency = 1; Label.Font = Enum.Font.Gotham; Label.TextSize = 14; Label.TextXAlignment = Enum.TextXAlignment.Left; Label.Parent = Container; AddToRegistry(Label, "TextColor3", "Text")
                local Bar = Instance.new("Frame"); Bar.Size = UDim2.new(1, -4, 0, 6); Bar.Position = UDim2.new(0, 0, 0, 32); Bar.BackgroundColor3 = Color3.fromRGB(60, 60, 70); Bar.Parent = Container; Instance.new("UICorner", Bar).CornerRadius = UDim.new(1, 0)
                local Fill = Instance.new("Frame"); Fill.Size = UDim2.new((value - min) / (max - min), 0, 1, 0); Fill.BackgroundColor3 = CurrentTheme.Accent; Fill.Parent = Bar; Instance.new("UICorner", Fill).CornerRadius = UDim.new(1, 0)
                local Head = Instance.new("Frame"); Head.Size = UDim2.new(0, 14, 0, 14); Head.AnchorPoint = Vector2.new(0.5, 0.5); Head.Position = UDim2.new((value - min) / (max - min), 0, 0.5, 0); Head.BackgroundColor3 = Color3.new(1,1,1); Head.Parent = Bar; Instance.new("UICorner", Head).CornerRadius = UDim.new(1, 0)
                local Hit = Instance.new("TextButton"); Hit.Size = UDim2.new(1, 0, 0, 20); Hit.Position = UDim2.new(0, 0, 0.5, -10); Hit.BackgroundTransparency = 1; Hit.Text = ""; Hit.Parent = Bar
                local sDragging = false
                local function setFromX(px)
                    local pct = math.clamp((px - Bar.AbsolutePosition.X) / Bar.AbsoluteSize.X, 0, 1)
                    Head.Position = UDim2.new(pct, 0, 0.5, 0); Fill.Size = UDim2.new(pct, 0, 1, 0)
                    value = math.floor(min + pct * (max - min))
                    Label.Text = sliderText .. ": " .. value
                    callback(value)
                end
                Hit.InputBegan:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sDragging = true; setFromX(i.Position.X) end end)
                UserInputService.InputChanged:Connect(function(i) if sDragging and (i.UserInputType == Enum.UserInputType.MouseMovement or i.UserInputType == Enum.UserInputType.Touch) then setFromX(i.Position.X) end end)
                UserInputService.InputEnded:Connect(function(i) if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then sDragging = false end end)
            end
            return child
        end

        function Window:Tab(name, icon)
            local TabBtn = Instance.new("TextButton"); TabBtn.Size = UDim2.new(1, 0, 0, 32); TabBtn.BackgroundTransparency = 1; TabBtn.Text = ""; TabBtn.Parent = TabContainer; Instance.new("UICorner", TabBtn).CornerRadius = UDim.new(0, 6)
            local ContentFrame = Instance.new("Frame"); ContentFrame.Size = UDim2.new(1, 0, 1, 0); ContentFrame.BackgroundTransparency = 1; ContentFrame.Parent = TabBtn
            local Layout = Instance.new("UIListLayout"); Layout.FillDirection = Enum.FillDirection.Horizontal; Layout.HorizontalAlignment = Enum.HorizontalAlignment.Left; Layout.VerticalAlignment = Enum.VerticalAlignment.Center; Layout.Padding = UDim.new(0, 5); Layout.Parent = ContentFrame
            local Padding = Instance.new("UIPadding"); Padding.PaddingLeft = UDim.new(0, 10); Padding.Parent = ContentFrame
            if icon then
                local TabIcon = Instance.new("ImageLabel"); TabIcon.Size = UDim2.new(0, 28, 0, 28); TabIcon.BackgroundTransparency = 1
                if tonumber(icon) then TabIcon.Image = "rbxassetid://" .. icon else TabIcon.Image = icon end
                TabIcon.Parent = ContentFrame; AddToRegistry(TabIcon, "ImageColor3", "Text"); Instance.new("UICorner", TabIcon).CornerRadius = UDim.new(0, 8)
            end
            local TabText = Instance.new("TextLabel"); local textWidth = TextService:GetTextSize(name, 14, Enum.Font.GothamMedium, Vector2.new(200, 32)).X; TabText.Size = UDim2.new(0, textWidth, 1, 0); TabText.BackgroundTransparency = 1; TabText.Font = Enum.Font.GothamMedium; TabText.Text = name; TabText.TextColor3 = Color3.fromRGB(150, 150, 150); TabText.TextSize = 14; TabText.TextXAlignment = Enum.TextXAlignment.Left; TabText.Parent = ContentFrame; AddToRegistry(TabText, "TextColor3", "Text")

            local Page = Instance.new("ScrollingFrame"); Page.Size = UDim2.new(1, 0, 1, 0); Page.BackgroundTransparency = 1; Page.ScrollBarThickness = 2; Page.ScrollingDirection = Enum.ScrollingDirection.Y; Page.Visible = false; Page.Parent = PageContainer
            local ContentHolder = Instance.new("Frame"); ContentHolder.Name = "Content"; ContentHolder.Size = UDim2.new(1, 0, 0, 0); ContentHolder.AutomaticSize = Enum.AutomaticSize.Y; ContentHolder.BackgroundTransparency = 1; ContentHolder.Parent = Page
            local HolderPadding = Instance.new("UIPadding"); HolderPadding.PaddingRight = UDim.new(0, 2); HolderPadding.Parent = ContentHolder
            local PageList = Instance.new("UIListLayout"); PageList.Padding = UDim.new(0, 6); PageList.SortOrder = Enum.SortOrder.LayoutOrder; PageList.Parent = ContentHolder
            local function updateCanvas() Page.CanvasSize = UDim2.new(0, 0, 0, PageList.AbsoluteContentSize.Y + 10) end
            PageList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(updateCanvas); task.spawn(function() task.wait(); updateCanvas() end)

            TabBtn.MouseButton1Click:Connect(function()
                PlaySound(Sounds.Tab)
                for _, v in pairs(PageContainer:GetChildren()) do v.Visible = false end
                for _, v in pairs(TabContainer:GetChildren()) do if v:IsA("TextButton") then Tween(v, {BackgroundTransparency = 1}); local content = v:FindFirstChild("ContentFrame"); if content then local textLabel = content:FindFirstChildOfClass("TextLabel"); if textLabel then Tween(textLabel, {TextColor3 = Color3.fromRGB(150,150,150)}) end end end end
                Page.Visible = true; Tween(TabBtn, {BackgroundTransparency = 0.9, BackgroundColor3 = CurrentTheme.Accent}); Tween(TabText, {TextColor3 = CurrentTheme.Text})
            end)

            if firstTab then firstTab = false; Page.Visible = true; Tween(TabBtn, {BackgroundTransparency = 0.9, BackgroundColor3 = CurrentTheme.Accent}); Tween(TabText, {TextColor3 = CurrentTheme.Text}) end
            if name == "Config" then TabBtn.LayoutOrder = 99998 end; if name == "Settings" then TabBtn.LayoutOrder = 99999 end

            local Elements = {}
            function Elements:Section(text, icons, defaultOpen) return createSection(ContentHolder, text, icons, defaultOpen) end
            return Elements
        end
        return Window
    end

    -- ==========================================
    -- 窗口
    -- ==========================================
    local Window = Fenglib:CreateWindow({
        Title = "刷",
        Subtitle = "外卖印钞 + 车辆魔改",
        Keybind = Enum.KeyCode.RightShift,
        Icon = "rbxassetid://10709791437"
    })

    -- ==========================================
    -- Tab 1：外卖印钞机
    -- ==========================================
    local MainTab = Window:Tab("外卖印钞机", "rbxassetid://10709791437")
    local MainSection = MainTab:Section("瞬移控制", "rbxassetid://10709791437", true)

    local isAutoAccept = false
    local isAutoYellow = false
    local isAutoGreen = false
    local isRageMode = false

    MainSection:Toggle("自动传黄圈 (取餐)", false, function(state) isAutoYellow = state end)
    MainSection:Toggle("自动传绿圈 (送达)", false, function(state) isAutoGreen = state end)
    MainSection:Toggle("自动后台接单", false, function(state) isAutoAccept = state end)
    MainSection:Toggle("⚡ 狂暴加速模式 (高风险)", false, function(state) isRageMode = state end)

    task.spawn(function()
        while true do
            local waitTime = isRageMode and 0.05 or 0.5
            task.wait(waitTime)
            pcall(function()
                local char = player.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if not hrp then return end

                if isAutoYellow or isAutoGreen then
                    local yellowPos, greenPos = nil, nil
                    local yellowDist, greenDist = 999999, 999999
                    for _, obj in pairs(workspace:GetDescendants()) do
                        if obj:IsA("BillboardGui") then
                            local textLabel = obj:FindFirstChildOfClass("TextLabel")
                            local text = textLabel and textLabel.Text or ""
                            local part = obj.Adornee or obj.Parent
                            if part and part:IsA("BasePart") then
                                local dist = (hrp.Position - part.Position).Magnitude
                                if isAutoYellow and (text == "接" or string.find(text, "接单")) then
                                    if dist < yellowDist then yellowDist = dist; yellowPos = part.Position end
                                end
                                if isAutoGreen and (text == "送" or string.find(text, "送达")) then
                                    if dist < greenDist then greenDist = dist; greenPos = part.Position end
                                end
                            end
                        end
                    end
                    if isAutoGreen and greenPos and greenDist > 4 then
                        hrp.CFrame = CFrame.new(greenPos + Vector3.new(0, 3, 0))
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        if isRageMode then
                            for i = 1, 5 do
                                hrp.CFrame = CFrame.new(greenPos + Vector3.new(0, 3 + math.random(-2, 2), 0))
                                task.wait(0.01)
                            end
                        else task.wait(0.8) end
                    elseif isAutoYellow and yellowPos and yellowDist > 4 then
                        hrp.CFrame = CFrame.new(yellowPos + Vector3.new(0, 3, 0))
                        hrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                        if not isRageMode then task.wait(0.8) else task.wait(0.05) end
                    end
                end

                if isAutoAccept then
                    local pg = player:FindFirstChild("PlayerGui")
                    if pg then
                        local clicked = false
                        for _, gui in pairs(pg:GetDescendants()) do
                            if gui:IsA("GuiButton") and gui.Visible then
                                local text = ""
                                if gui:IsA("TextButton") then text = gui.Text end
                                if text == "" or text == nil then
                                    for _, ch in pairs(gui:GetDescendants()) do
                                        if ch:IsA("TextLabel") and ch.Text ~= "" then text = ch.Text; break end
                                    end
                                end
                                if string.find(text, "接单") then
                                    pcall(function() firesignal(gui.MouseButton1Click) end)
                                    pcall(function() gui:Activate() end)
                                    clicked = true
                                    break
                                end
                            end
                        end
                        if clicked and not isRageMode then task.wait(1) end
                    end
                end
            end)
        end
    end)

    -- ==========================================
    -- Tab 2：车辆魔改
    -- ==========================================
    local CarTab = Window:Tab("车辆魔改", "rbxassetid://10709791437")
    local PhysSection = CarTab:Section("物理控制", "rbxassetid://10709791437", true)
    local SpeedSection = CarTab:Section("起步加速", "rbxassetid://10709791437", true)

    local isBalance = false
    local isAntiSlip = false
    local isBoostActive = false
    local isBurnout = false
    local boostSpeed = 500

    PhysSection:Toggle("⚖️ 绝对防翻车", false, function(s) isBalance = s end)
    PhysSection:Toggle("🛞 车辆防侧滑", false, function(s) isAntiSlip = s end)
    PhysSection:Toggle("🔥 原地烧胎", false, function(s) isBurnout = s end)
    SpeedSection:Toggle("开启起步加速", false, function(s) isBoostActive = s end)
    SpeedSection:Slider("目标速度", 0, 2000, boostSpeed, function(v) boostSpeed = v end)

    -- ==========================================
    -- 车辆物理
    -- ==========================================
    local activeAO = nil
    local netOwnerTried = false
    local BOOST_SOFT_CAP = 1200

    local burnoutEffects = {}

    local function findWheels(model, fallbackPart)
        local wheels = {}
        if model and model:IsA("Model") then
            for _, d in ipairs(model:GetDescendants()) do
                if d:IsA("BasePart") then
                    local n = string.lower(d.Name)
                    if string.find(n, "wheel") or string.find(n, "tire") or string.find(n, "tyre") or string.find(n, "轮") then
                        table.insert(wheels, d)
                    end
                end
            end
        end
        if #wheels == 0 and fallbackPart then table.insert(wheels, fallbackPart) end
        return wheels
    end

    local function setupBurnout(carPart, carModel)
        if #burnoutEffects > 0 then return end
        local wheels = findWheels(carModel, carPart)
        for _, w in ipairs(wheels) do
            local att = Instance.new("Attachment")
            att.Parent = w
            local pe = Instance.new("ParticleEmitter")
            pe.Name = "FatFishBurnoutSmoke"
            pe.Texture = "rbxassetid://244221440"
            pe.Rate = 80
            pe.Lifetime = NumberRange.new(0.7, 1.4)
            pe.Speed = NumberRange.new(3, 6)
            pe.SpreadAngle = Vector2.new(25, 25)
            pe.Rotation = NumberRange.new(0, 360)
            pe.RotSpeed = NumberRange.new(-90, 90)
            pe.Size = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.6),
                NumberSequenceKeypoint.new(0.4, 1.6),
                NumberSequenceKeypoint.new(1, 2.4),
            })
            pe.Transparency = NumberSequence.new({
                NumberSequenceKeypoint.new(0, 0.4),
                NumberSequenceKeypoint.new(1, 1),
            })
            pe.Color = ColorSequence.new(Color3.fromRGB(210, 210, 210), Color3.fromRGB(120, 120, 120))
            pe.LightEmission = 0.2
            pe.Parent = att
            table.insert(burnoutEffects, att)
            table.insert(burnoutEffects, pe)
        end
        local snd = Instance.new("Sound")
        snd.Name = "FatFishBurnoutSound"
        snd.SoundId = "rbxassetid://9118823103"
        snd.Volume = 1.2
        snd.Looped = true
        snd.Parent = carPart
        snd:Play()
        table.insert(burnoutEffects, snd)
    end

    local function teardownBurnout()
        for _, obj in ipairs(burnoutEffects) do
            if obj and obj.Parent then pcall(function() obj:Destroy() end) end
        end
        burnoutEffects = {}
    end

    local function clearAO()
        if activeAO and activeAO.Parent then activeAO:Destroy() end
        activeAO = nil
    end

    RunService.Heartbeat:Connect(function()
        local char = player.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local seat = hum and hum.SeatPart
        local inCar = false
        local carPart = nil
        local carModel = nil

        if seat and (seat:IsA("VehicleSeat") or seat:IsA("Seat")) then
            inCar = true
            carModel = seat.Parent
            if carModel then
                if carModel:IsA("Model") then
                    carPart = carModel:FindFirstChild("HumanoidRootPart") or carModel.PrimaryPart or carModel:FindFirstChild("Chassis") or seat
                else
                    carPart = seat
                end
            end
            if carPart and not netOwnerTried then
                netOwnerTried = true
                pcall(function() carPart:SetNetworkOwner(player) end)
            end
        end

        if inCar and carPart then
            local look = carPart.CFrame.LookVector
            local flatLook = Vector3.new(look.X, 0, look.Z)
            if flatLook.Magnitude > 0.01 then flatLook = flatLook.Unit else flatLook = look end

            -- 1. 防翻车
            if isBalance then
                local upY = carPart.CFrame.UpVector.Y
                if upY < 0.85 then
                    if not activeAO or activeAO.Parent ~= carPart then
                        clearAO()
                        local att = Instance.new("Attachment"); att.Parent = carPart
                        local ao = Instance.new("AlignOrientation")
                        ao.Name = "FatFishAO"
                        ao.Mode = Enum.OrientationAlignmentMode.OneAttachment
                        ao.Attachment0 = att
                        ao.MaxTorque = 25000
                        ao.Responsiveness = 12
                        ao.Parent = carPart
                        activeAO = ao
                    end
                    activeAO.CFrame = CFrame.Angles(0, math.rad(carPart.Orientation.Y), 0)
                else
                    if activeAO then clearAO() end
                end
            else
                if activeAO then clearAO() end
            end

            -- 2. 防侧滑
            if isAntiSlip then
                local vel = carPart.AssemblyLinearVelocity
                local right = carPart.CFrame.RightVector
                local lateral = vel:Dot(right)
                if math.abs(lateral) > 3 then
                    carPart.AssemblyLinearVelocity = vel - right * lateral * 0.35
                end
            end

            -- 3. 烧胎（与加速互斥，烧胎优先）
            if isBurnout then
                setupBurnout(carPart, carModel)
                local vel = carPart.AssemblyLinearVelocity
                local jitter = math.sin(tick() * 30) * 0.8
                carPart.AssemblyLinearVelocity = Vector3.new(0, vel.Y, 0) + flatLook * jitter
            else
                if #burnoutEffects > 0 then teardownBurnout() end
                -- 4. 起步加速
                if isBoostActive then
                    local throttle = 0
                    if seat:IsA("VehicleSeat") then throttle = seat.Throttle end
                    local vel = carPart.AssemblyLinearVelocity
                    local fwdSpeed = vel:Dot(flatLook)
                    if fwdSpeed > 0 or throttle > 0 then
                        local target = math.min(boostSpeed, BOOST_SOFT_CAP)
                        carPart.AssemblyLinearVelocity = flatLook * target + Vector3.new(0, vel.Y, 0)
                    end
                end
            end
        else
            if activeAO then clearAO() end
            if #burnoutEffects > 0 then teardownBurnout() end
            netOwnerTried = false
        end
    end)
end

-- ==========================================
-- 启动验证
-- ==========================================
VerifyBtn.MouseButton1Click:Connect(function()
    local userKey = Input.Text
    if userKey == "" then
        Status.Text = "❌ 请输入卡密！"
        return
    end

    Status.Text = "⏳ 正在自动识别设备并验证..."
    Status.TextColor3 = Color3.fromRGB(255, 200, 0)

    task.spawn(function()
        local getSuccess, response = pcall(function()
            local req = request or http_request or syn.request
            local res = req({
                Url = API_URL .. "/latest",
                Method = "GET",
                Headers = { ["X-Master-Key"] = MASTER_KEY }
            })
            return res.Body
        end)

        if not getSuccess then
            Status.Text = "❌ 网络错误，无法连接云端！"
            return
        end

        local decoded = HttpService:JSONDecode(response)
        local data = decoded.record

        if data[userKey] == nil then
            Status.Text = "❌ 卡密不存在！"
            task.wait(2)
            player:Kick("❌ 卡密不存在！请联系小黑获取卡密QQ:3927252238")
            return
        end

        local keyInfo = data[userKey]

        if keyInfo.used == false then
            data[userKey].used = true
            data[userKey].device = myHWID
            local req = request or http_request or syn.request
            req({
                Url = API_URL,
                Method = "PUT",
                Headers = { ["Content-Type"] = "application/json", ["X-Master-Key"] = MASTER_KEY },
                Body = HttpService:JSONEncode(data)
            })
            Status.Text = "✅ 验证成功！自动绑定当前设备！"
            Status.TextColor3 = Color3.fromRGB(0, 255, 100)
            task.wait(1)
            KeyUI:Destroy()
            LoadMainScript()
        elseif keyInfo.used == true then
            if keyInfo.device == myHWID then
                Status.Text = "✅ 设备匹配成功！欢迎大佬！"
                Status.TextColor3 = Color3.fromRGB(0, 255, 100)
                task.wait(1)
                KeyUI:Destroy()
                LoadMainScript()
            else
                Status.Text = "❌ 卡密已被其他设备绑定！"
                task.wait(2)
                player:Kick("❌ 该卡密已被其他设备绑定！\n如需换绑请联系小黑QQ:3927252238")
            end
        end
    end)
end)
