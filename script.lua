local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local TeleportService = game:GetService("TeleportService")
local HttpService = game:GetService("HttpService")
local player = Players.LocalPlayer

if game.CoreGui:FindFirstChild("DeltaMenu") then game.CoreGui.DeltaMenu:Destroy() end
if game.CoreGui:FindFirstChild("DeltaToggle") then game.CoreGui.DeltaToggle:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "DeltaMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
local guiParentOk, guiParent = pcall(function()
    return (gethui and gethui()) or game:GetService("CoreGui")
end)
if guiParentOk and guiParent then
    ScreenGui.Parent = guiParent
else
    ScreenGui.Parent = player:WaitForChild("PlayerGui")
end

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0, 460, 0, 260)
Main.Position = UDim2.new(0.5, -230, 0.5, -130)
Main.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
Main.BorderSizePixel = 0
Main.Active = true
Main.ClipsDescendants = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 8)

local TopBar = Instance.new("Frame")
TopBar.Size = UDim2.new(1, 0, 0, 30)
TopBar.BackgroundColor3 = Color3.fromRGB(28, 28, 36)
TopBar.BorderSizePixel = 0
TopBar.Active = true
TopBar.ZIndex = 2
TopBar.Parent = Main
Instance.new("UICorner", TopBar).CornerRadius = UDim.new(0, 8)

local dragging, dragStart, startPos
TopBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true; dragStart = input.Position; startPos = Main.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(0, 100, 1, 0)
Title.Position = UDim2.new(0, 10, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "МАЙЕРС"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Font = Enum.Font.GothamBold
Title.TextSize = 12
Title.ZIndex = 3
Title.Parent = TopBar
task.spawn(function()
    while Title.Parent do
        for i = 0, 1, 0.05 do
            local c = 200 + math.floor(55 * math.sin(i * math.pi))
            Title.TextColor3 = Color3.fromRGB(c, c, c)
            task.wait(0.03)
        end
    end
end)

local MinimizeBtn = Instance.new("TextButton")
MinimizeBtn.Size = UDim2.new(0, 20, 0, 20)
MinimizeBtn.Position = UDim2.new(1, -160, 0.5, -10)
MinimizeBtn.BackgroundTransparency = 1
MinimizeBtn.Text = "—"
MinimizeBtn.TextColor3 = Color3.fromRGB(200, 200, 215)
MinimizeBtn.Font = Enum.Font.GothamBold
MinimizeBtn.TextSize = 14
MinimizeBtn.ZIndex = 3
MinimizeBtn.Parent = TopBar

local Profile = Instance.new("Frame")
Profile.Size = UDim2.new(0, 130, 0, 24)
Profile.Position = UDim2.new(1, -140, 0, 3)
Profile.BackgroundTransparency = 1
Profile.ZIndex = 3
Profile.Parent = TopBar

local Avatar = Instance.new("ImageLabel")
Avatar.Size = UDim2.new(0, 24, 0, 24)
Avatar.Position = UDim2.new(1, -24, 0, 0)
Avatar.BackgroundColor3 = Color3.fromRGB(40, 40, 50)
Avatar.Image = "https://www.roblox.com/headshot-thumbnail/image?userId=" .. player.UserId .. "&width=150&height=150&format=png"
Avatar.ZIndex = 3
Avatar.Parent = Profile
Instance.new("UICorner", Avatar).CornerRadius = UDim.new(0, 12)

local RealUser = Instance.new("TextLabel")
RealUser.Size = UDim2.new(1, -30, 1, 0)
RealUser.BackgroundTransparency = 1
RealUser.Text = "@masterpromtvov"
RealUser.TextColor3 = Color3.fromRGB(255, 255, 255)
RealUser.TextXAlignment = Enum.TextXAlignment.Right
RealUser.Font = Enum.Font.GothamBold
RealUser.TextSize = 11
RealUser.ZIndex = 3
RealUser.Parent = Profile
task.spawn(function()
    while RealUser.Parent do
        for i = 0, 1, 0.05 do
            local c = 200 + math.floor(55 * math.sin(i * math.pi))
            RealUser.TextColor3 = Color3.fromRGB(c, c, c)
            task.wait(0.03)
        end
    end
end)

local Sidebar = Instance.new("Frame")
Sidebar.Size = UDim2.new(0, 110, 1, -40)
Sidebar.Position = UDim2.new(0, 6, 0, 36)
Sidebar.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
Sidebar.BorderSizePixel = 0
Sidebar.Active = true
Sidebar.ZIndex = 2
Sidebar.Parent = Main
Instance.new("UICorner", Sidebar).CornerRadius = UDim.new(0, 6)
local SidebarList = Instance.new("UIListLayout", Sidebar)
SidebarList.Padding = UDim.new(0, 3)
SidebarList.SortOrder = Enum.SortOrder.LayoutOrder
local SidebarPadding = Instance.new("UIPadding", Sidebar)
SidebarPadding.PaddingTop = UDim.new(0, 4)
SidebarPadding.PaddingLeft = UDim.new(0, 4)
SidebarPadding.PaddingRight = UDim.new(0, 4)

local Content = Instance.new("ScrollingFrame")
Content.Size = UDim2.new(1, -128, 1, -40)
Content.Position = UDim2.new(0, 122, 0, 36)
Content.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 3
Content.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 100)
Content.CanvasSize = UDim2.new(0, 0, 0, 0)
Content.ZIndex = 2
Content.Parent = Main
Instance.new("UICorner", Content).CornerRadius = UDim.new(0, 6)
local ContentList = Instance.new("UIListLayout", Content)
ContentList.Padding = UDim.new(0, 3)
ContentList.SortOrder = Enum.SortOrder.LayoutOrder
ContentList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(0, 0, 0, ContentList.AbsoluteContentSize.Y + 10)
end)
local ContentPadding = Instance.new("UIPadding", Content)
ContentPadding.PaddingTop = UDim.new(0, 6)
ContentPadding.PaddingLeft = UDim.new(0, 6)
ContentPadding.PaddingRight = UDim.new(0, 6)

local Sections = {"Main", "Visual", "Movement", "Misc", "Other"}
local sectionContents = {}
for i, name in ipairs(Sections) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, 0, 0, 24)
    Button.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
    Button.BorderSizePixel = 0
    Button.Text = name
    Button.TextColor3 = Color3.fromRGB(200, 200, 215)
    Button.Font = Enum.Font.Gotham
    Button.TextSize = 11
    Button.ZIndex = 3
    Button.Parent = Sidebar
    Instance.new("UICorner", Button).CornerRadius = UDim.new(0, 4)

    local SectionContent = Instance.new("ScrollingFrame")
    SectionContent.Size = UDim2.new(1, -12, 1, -12)
    SectionContent.Position = UDim2.new(0, 6, 0, 6)
    SectionContent.BackgroundTransparency = 1
    SectionContent.BorderSizePixel = 0
    SectionContent.ScrollBarThickness = 3
    SectionContent.ScrollBarImageColor3 = Color3.fromRGB(80, 80, 100)
    SectionContent.CanvasSize = UDim2.new(0, 0, 0, 0)
    SectionContent.ScrollingDirection = Enum.ScrollingDirection.Y
    SectionContent.Visible = (i == 1)
    SectionContent.ZIndex = 3
    SectionContent.Parent = Content
    sectionContents[name] = SectionContent

    local SectionLabel = Instance.new("TextLabel")
    SectionLabel.Size = UDim2.new(1, 0, 0, 20)
    SectionLabel.BackgroundTransparency = 1
    SectionLabel.Text = name
    SectionLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
    SectionLabel.TextXAlignment = Enum.TextXAlignment.Left
    SectionLabel.Font = Enum.Font.GothamBold
    SectionLabel.TextSize = 12
    SectionLabel.ZIndex = 3
    SectionLabel.Parent = SectionContent

    local SectionList = Instance.new("UIListLayout", SectionContent)
    SectionList.Padding = UDim.new(0, 4)
    SectionList.SortOrder = Enum.SortOrder.LayoutOrder
    SectionList:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
        SectionContent.CanvasSize = UDim2.new(0, 0, 0, SectionList.AbsoluteContentSize.Y + 10)
    end)

    Button.MouseButton1Click:Connect(function()
        for _, other in ipairs(Sidebar:GetChildren()) do
            if other:IsA("TextButton") then other.BackgroundColor3 = Color3.fromRGB(34, 34, 44) end
        end
        Button.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
        for _, other in ipairs(Content:GetChildren()) do
            if other:IsA("ScrollingFrame") then other.Visible = false end
        end
        SectionContent.Visible = true
    end)
end

local function makeFrame(parent, h, y)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, 0, 0, h)
    if y then f.Position = UDim2.new(0, 0, 0, y) end
    f.BackgroundColor3 = Color3.fromRGB(34, 34, 44)
    f.BorderSizePixel = 0
    f.ZIndex = 3
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 4)
    return f
end

local function makeLabel(parent, text, bold)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -80, 0, 20)
    l.Position = UDim2.new(0, 6, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.TextColor3 = Color3.fromRGB(230, 230, 240)
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Font = bold and Enum.Font.GothamBold or Enum.Font.Gotham
    l.TextSize = 11
    l.ZIndex = 4
    l.Parent = parent
    return l
end

local function makeToggle(parent, xPos)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 28, 0, 14)
    btn.Position = UDim2.new(1, xPos or -34, 0, 3)
    btn.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    btn.BorderSizePixel = 0
    btn.Text = ""
    btn.ZIndex = 4
    btn.Parent = parent
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
    local circle = Instance.new("Frame")
    circle.Size = UDim2.new(0, 10, 0, 10)
    circle.Position = UDim2.new(0, 2, 0.5, -5)
    circle.BackgroundColor3 = Color3.fromRGB(230, 230, 240)
    circle.BorderSizePixel = 0
    circle.ZIndex = 5
    circle.Parent = btn
    Instance.new("UICorner", circle).CornerRadius = UDim.new(0, 5)
    local on = false
    btn.MouseButton1Click:Connect(function()
        on = not on
        TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = on and Color3.fromRGB(80, 80, 100) or Color3.fromRGB(50, 50, 66)}):Play()
        TweenService:Create(circle, TweenInfo.new(0.2), {Position = on and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)}):Play()
    end)
    return btn, circle
end

local function makeSlider(parent, yPos, fillSize)
    local bg = Instance.new("Frame")
    bg.Size = UDim2.new(1, -12, 0, 6)
    bg.Position = UDim2.new(0, 6, 0, yPos)
    bg.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    bg.BorderSizePixel = 0
    bg.ZIndex = 4
    bg.Parent = parent
    Instance.new("UICorner", bg).CornerRadius = UDim.new(0, 3)
    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(fillSize or 0.5, 0, 1, 0)
    fill.BackgroundColor3 = Color3.fromRGB(80, 80, 90)
    fill.BorderSizePixel = 0
    fill.ZIndex = 5
    fill.Parent = bg
    Instance.new("UICorner", fill).CornerRadius = UDim.new(0, 3)
    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 12, 0, 12)
    knob.Position = UDim2.new(fillSize or 0.5, -6, 0.5, -6)
    knob.BackgroundColor3 = Color3.fromRGB(180, 180, 190)
    knob.BorderSizePixel = 0
    knob.ZIndex = 6
    knob.Parent = bg
    Instance.new("UICorner", knob).CornerRadius = UDim.new(0, 6)
    return bg, fill, knob
end

local function setupSlider(bg, fill, knob, label, min, max, initial, callback)
    local isDragging = false
    local function Update(inputX)
        local percentage = math.clamp((inputX - bg.AbsolutePosition.X) / bg.AbsoluteSize.X, 0, 1)
        local value = math.floor(min + percentage * (max - min))
        fill.Size = UDim2.new(percentage, 0, 1, 0)
        knob.Position = UDim2.new(percentage, -6, 0.5, -6)
        if label then label.Text = tostring(value) end
        callback(value)
    end
    bg.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            isDragging = true; Update(input.Position.X)
        end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if isDragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            Update(input.Position.X)
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then isDragging = false end
    end)
end

-- VISUAL
local VisualContent = sectionContents["Visual"]
if VisualContent then
    local VL = VisualContent:FindFirstChildOfClass("TextLabel"); if VL then VL.Text = "" end

    local espEnabled = false
    local espColor = Color3.fromRGB(255, 80, 80)
    local espDistance = 2000
    local espConnection = nil
    local espDrawings = {}

    local ESPFrame = makeFrame(VisualContent, 80)
    makeLabel(ESPFrame, "ESP Lines to Players", true)
    local ESPStatus = Instance.new("TextLabel")
    ESPStatus.Size = UDim2.new(1, -80, 0, 14)
    ESPStatus.Position = UDim2.new(0, 6, 0, 20)
    ESPStatus.BackgroundTransparency = 1
    ESPStatus.Text = "Off"
    ESPStatus.TextColor3 = Color3.fromRGB(150, 150, 165)
    ESPStatus.TextXAlignment = Enum.TextXAlignment.Left
    ESPStatus.Font = Enum.Font.Gotham
    ESPStatus.TextSize = 10
    ESPStatus.ZIndex = 4
    ESPStatus.Parent = ESPFrame
    local ESPToggle = makeToggle(ESPFrame)

    local function StartESP()
        if not Drawing then return end
        if espConnection then espConnection:Disconnect() end
        espConnection = RunService.RenderStepped:Connect(function()
            if not espEnabled then return end
            local camera = workspace.CurrentCamera
            if not camera then return end
            local char = player.Character
            local myHrp = char and char:FindFirstChild("HumanoidRootPart")
            if not myHrp then return end
            local myScreen = camera:WorldToViewportPoint(myHrp.Position)
            local activeTargets = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local tHrp = p.Character:FindFirstChild("HumanoidRootPart")
                    local tHum = p.Character:FindFirstChildOfClass("Humanoid")
                    if tHrp and tHum and tHum.Health > 0 then
                        local dist = (myHrp.Position - tHrp.Position).Magnitude
                        if dist <= espDistance then
                            local screenPos, onScreen = camera:WorldToViewportPoint(tHrp.Position)
                            if onScreen and screenPos.Z > 0 then
                                activeTargets[p] = Vector2.new(screenPos.X, screenPos.Y)
                            end
                        end
                    end
                end
            end
            for p, pos in pairs(activeTargets) do
                if not espDrawings[p] then
                    local line = Drawing.new("Line")
                    line.Thickness = 1
                    line.Transparency = 0.8
                    line.Color = espColor
                    line.Visible = false
                    espDrawings[p] = line
                end
                local line = espDrawings[p]
                line.From = Vector2.new(myScreen.X, myScreen.Y)
                line.To = pos
                line.Color = espColor
                line.Visible = true
            end
            for p, line in pairs(espDrawings) do
                if not activeTargets[p] then line.Visible = false end
            end
        end)
    end
    local function StopESP()
        if espConnection then espConnection:Disconnect() end
        espConnection = nil
        for _, d in pairs(espDrawings) do if d and d.Remove then d:Remove() end end
        espDrawings = {}
    end
    ESPToggle.MouseButton1Click:Connect(function()
        espEnabled = not espEnabled
        ESPStatus.Text = espEnabled and "On" or "Off"
        ESPStatus.TextColor3 = espEnabled and Color3.fromRGB(230, 230, 240) or Color3.fromRGB(150, 150, 165)
        if espEnabled then StartESP() else StopESP() end
    end)

    local ESPColorBtn = Instance.new("TextButton")
    ESPColorBtn.Size = UDim2.new(0, 40, 0, 16)
    ESPColorBtn.Position = UDim2.new(0, 6, 0, 38)
    ESPColorBtn.BackgroundColor3 = espColor
    ESPColorBtn.BorderSizePixel = 0
    ESPColorBtn.Text = ""
    ESPColorBtn.ZIndex = 4
    ESPColorBtn.Parent = ESPFrame
    Instance.new("UICorner", ESPColorBtn).CornerRadius = UDim.new(0, 4)
    ESPColorBtn.MouseButton1Click:Connect(function()
        espColor = Color3.fromRGB(math.random(100, 255), math.random(100, 255), math.random(100, 255))
        ESPColorBtn.BackgroundColor3 = espColor
        for _, line in pairs(espDrawings) do line.Color = espColor end
    end)

    local ESPDistLabel = Instance.new("TextLabel")
    ESPDistLabel.Size = UDim2.new(0, 60, 0, 16)
    ESPDistLabel.Position = UDim2.new(1, -66, 0, 38)
    ESPDistLabel.BackgroundTransparency = 1
    ESPDistLabel.Text = "2000"
    ESPDistLabel.TextColor3 = Color3.fromRGB(150, 150, 165)
    ESPDistLabel.TextXAlignment = Enum.TextXAlignment.Right
    ESPDistLabel.Font = Enum.Font.GothamBold
    ESPDistLabel.TextSize = 10
    ESPDistLabel.ZIndex = 4
    ESPDistLabel.Parent = ESPFrame
    local ESPDistBG, ESPDistFill, ESPDistKnob = makeSlider(ESPFrame, 60, 0.6)
    setupSlider(ESPDistBG, ESPDistFill, ESPDistKnob, ESPDistLabel, 100, 5000, 2000, function(v) espDistance = v end)

    local playerEspEnabled = false
    local playerEspConnection = nil
    local playerEspBillboards = {}
    local PlayerEspFrame = makeFrame(VisualContent, 60)
    makeLabel(PlayerEspFrame, "Player ESP (Health + Name)", true)
    local PEStatus = Instance.new("TextLabel")
    PEStatus.Size = UDim2.new(1, -80, 0, 14)
    PEStatus.Position = UDim2.new(0, 6, 0, 20)
    PEStatus.BackgroundTransparency = 1
    PEStatus.Text = "Off"
    PEStatus.TextColor3 = Color3.fromRGB(150, 150, 165)
    PEStatus.TextXAlignment = Enum.TextXAlignment.Left
    PEStatus.Font = Enum.Font.Gotham
    PEStatus.TextSize = 10
    PEStatus.ZIndex = 4
    PEStatus.Parent = PlayerEspFrame
    local PEToggle = makeToggle(PlayerEspFrame)

    local function CreatePlayerBillboard(char)
        local head = char:FindFirstChild("Head")
        if not head then return nil end
        local existing = head:FindFirstChild("DeltaPlayerEsp")
        if existing then existing:Destroy() end
        local billboard = Instance.new("BillboardGui")
        billboard.Name = "DeltaPlayerEsp"
        billboard.Size = UDim2.new(0, 90, 0, 28)
        billboard.StudsOffset = Vector3.new(0, 2.4, 0)
        billboard.AlwaysOnTop = true
        billboard.MaxDistance = 250
        billboard.Parent = head
        local container = Instance.new("Frame")
        container.Size = UDim2.new(1, 0, 1, 0)
        container.BackgroundTransparency = 1
        container.Parent = billboard
        local nameLabel = Instance.new("TextLabel")
        nameLabel.Size = UDim2.new(1, 0, 0, 12)
        nameLabel.BackgroundTransparency = 1
        nameLabel.Text = char.Name
        nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
        nameLabel.TextStrokeTransparency = 0.4
        nameLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        nameLabel.Font = Enum.Font.GothamBold
        nameLabel.TextSize = 10
        nameLabel.Parent = container
        local barBG = Instance.new("Frame")
        barBG.Size = UDim2.new(1, 0, 0, 4)
        barBG.Position = UDim2.new(0, 0, 0, 14)
        barBG.BackgroundColor3 = Color3.fromRGB(30, 30, 36)
        barBG.BorderSizePixel = 0
        barBG.Parent = container
        Instance.new("UICorner", barBG).CornerRadius = UDim.new(0, 2)
        local barFill = Instance.new("Frame")
        barFill.Size = UDim2.new(1, 0, 1, 0)
        barFill.BackgroundColor3 = Color3.fromRGB(80, 220, 100)
        barFill.BorderSizePixel = 0
        barFill.Parent = barBG
        Instance.new("UICorner", barFill).CornerRadius = UDim.new(0, 2)
        local healthLabel = Instance.new("TextLabel")
        healthLabel.Size = UDim2.new(1, 0, 0, 10)
        healthLabel.Position = UDim2.new(0, 0, 0, 18)
        healthLabel.BackgroundTransparency = 1
        healthLabel.Text = "100"
        healthLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
        healthLabel.TextStrokeTransparency = 0.5
        healthLabel.TextStrokeColor3 = Color3.fromRGB(0, 0, 0)
        healthLabel.Font = Enum.Font.Gotham
        healthLabel.TextSize = 9
        healthLabel.Parent = container
        return {billboard = billboard, nameLabel = nameLabel, barFill = barFill, healthLabel = healthLabel}
    end

    local function StartPlayerEsp()
        if playerEspConnection then playerEspConnection:Disconnect() end
        playerEspConnection = RunService.Heartbeat:Connect(function()
            if not playerEspEnabled then return end
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local humanoid = p.Character:FindFirstChildOfClass("Humanoid")
                    local head = p.Character:FindFirstChild("Head")
                    if humanoid and head and humanoid.Health > 0 then
                        humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.None
                        humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.AlwaysOff
                        local data = playerEspBillboards[p]
                        if not data or not data.billboard.Parent then
                            data = CreatePlayerBillboard(p.Character)
                            if data then playerEspBillboards[p] = data end
                        end
                        if data then
                            local maxH = humanoid.MaxHealth
                            local hpPct = maxH > 0 and (humanoid.Health / maxH) or 0
                            data.barFill.Size = UDim2.new(hpPct, 0, 1, 0)
                            if hpPct > 0.6 then
                                data.barFill.BackgroundColor3 = Color3.fromRGB(80, 220, 100)
                            elseif hpPct > 0.3 then
                                data.barFill.BackgroundColor3 = Color3.fromRGB(240, 200, 60)
                            else
                                data.barFill.BackgroundColor3 = Color3.fromRGB(230, 70, 70)
                            end
                            data.healthLabel.Text = tostring(math.floor(humanoid.Health)) .. " / " .. tostring(math.floor(maxH))
                            data.nameLabel.Text = p.DisplayName ~= "" and p.DisplayName or p.Name
                        end
                    end
                end
            end
            for p, data in pairs(playerEspBillboards) do
                local c = p.Character
                local hum = c and c:FindFirstChildOfClass("Humanoid")
                if not c or not c:FindFirstChild("Head") or not hum or hum.Health <= 0 then
                    if data.billboard and data.billboard.Parent then data.billboard:Destroy() end
                    playerEspBillboards[p] = nil
                end
            end
        end)
    end
    local function StopPlayerEsp()
        if playerEspConnection then playerEspConnection:Disconnect() end
        playerEspConnection = nil
        for _, p in ipairs(Players:GetPlayers()) do
            if p.Character then
                local humanoid = p.Character:FindFirstChildOfClass("Humanoid")
                if humanoid then
                    humanoid.DisplayDistanceType = Enum.HumanoidDisplayDistanceType.Viewer
                    humanoid.HealthDisplayType = Enum.HumanoidHealthDisplayType.DisplayWhenDamaged
                end
                local head = p.Character:FindFirstChild("Head")
                if head then
                    local old = head:FindFirstChild("DeltaPlayerEsp")
                    if old then old:Destroy() end
                end
            end
        end
        playerEspBillboards = {}
    end
    PEToggle.MouseButton1Click:Connect(function()
        playerEspEnabled = not playerEspEnabled
        PEStatus.Text = playerEspEnabled and "On" or "Off"
        PEStatus.TextColor3 = playerEspEnabled and Color3.fromRGB(230, 230, 240) or Color3.fromRGB(150, 150, 165)
        if playerEspEnabled then StartPlayerEsp() else StopPlayerEsp() end
    end)

    -- BOX ESP
    local boxEspEnabled = false
    local boxEspColor = Color3.fromRGB(0, 255, 120)
    local boxEspConnection = nil
    local boxEspDrawings = {}
    local BoxFrame = makeFrame(VisualContent, 60)
    makeLabel(BoxFrame, "Box ESP", true)
    local BoxStatus = Instance.new("TextLabel")
    BoxStatus.Size = UDim2.new(1, -80, 0, 14)
    BoxStatus.Position = UDim2.new(0, 6, 0, 20)
    BoxStatus.BackgroundTransparency = 1
    BoxStatus.Text = "Off"
    BoxStatus.TextColor3 = Color3.fromRGB(150, 150, 165)
    BoxStatus.TextXAlignment = Enum.TextXAlignment.Left
    BoxStatus.Font = Enum.Font.Gotham
    BoxStatus.TextSize = 10
    BoxStatus.ZIndex = 4
    BoxStatus.Parent = BoxFrame
    local BoxToggle = makeToggle(BoxFrame)

    local function GetBoxCorners(char, camera)
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local head = char:FindFirstChild("Head")
        if not hrp or not head then return nil end
        local topScreen, topOn = camera:WorldToViewportPoint(head.Position + Vector3.new(0, 0.5, 0))
        local bottomScreen, bottomOn = camera:WorldToViewportPoint(hrp.Position - Vector3.new(0, 3, 0))
        if not topOn or not bottomOn or topScreen.Z <= 0 or bottomScreen.Z <= 0 then return nil end
        local h = math.abs(bottomScreen.Y - topScreen.Y)
        local w = h * 0.55
        return {
            topLeft = Vector2.new(topScreen.X - w/2, topScreen.Y),
            topRight = Vector2.new(topScreen.X + w/2, topScreen.Y),
            bottomLeft = Vector2.new(bottomScreen.X - w/2, bottomScreen.Y),
            bottomRight = Vector2.new(bottomScreen.X + w/2, bottomScreen.Y)
        }
    end

    local function CreateBoxLines()
        local lines = {}
        for i = 1, 4 do
            local l = Drawing.new("Line")
            l.Thickness = 1; l.Transparency = 0.9; l.Color = boxEspColor; l.Visible = false
            lines[i] = l
        end
        return lines
    end

    local function StartBoxEsp()
        if not Drawing then return end
        if boxEspConnection then boxEspConnection:Disconnect() end
        boxEspConnection = RunService.RenderStepped:Connect(function()
            if not boxEspEnabled then return end
            local camera = workspace.CurrentCamera
            if not camera then return end
            local active = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local corners = GetBoxCorners(p.Character, camera)
                        if corners then active[p] = corners end
                    end
                end
            end
            for p, corners in pairs(active) do
                if not boxEspDrawings[p] then boxEspDrawings[p] = CreateBoxLines() end
                local lines = boxEspDrawings[p]
                lines[1].From = corners.topLeft; lines[1].To = corners.topRight
                lines[2].From = corners.topRight; lines[2].To = corners.bottomRight
                lines[3].From = corners.bottomRight; lines[3].To = corners.bottomLeft
                lines[4].From = corners.bottomLeft; lines[4].To = corners.topLeft
                for i = 1, 4 do lines[i].Color = boxEspColor; lines[i].Visible = true end
            end
            for p, lines in pairs(boxEspDrawings) do
                if not active[p] then for i = 1, 4 do lines[i].Visible = false end end
            end
        end)
    end
    local function StopBoxEsp()
        if boxEspConnection then boxEspConnection:Disconnect() end
        boxEspConnection = nil
        for _, lines in pairs(boxEspDrawings) do
            for _, l in ipairs(lines) do if l.Remove then l:Remove() end end
        end
        boxEspDrawings = {}
    end
    BoxToggle.MouseButton1Click:Connect(function()
        boxEspEnabled = not boxEspEnabled
        BoxStatus.Text = boxEspEnabled and "On" or "Off"
        BoxStatus.TextColor3 = boxEspEnabled and Color3.fromRGB(230, 230, 240) or Color3.fromRGB(150, 150, 165)
        if boxEspEnabled then StartBoxEsp() else StopBoxEsp() end
    end)
    local BoxColorBtn = Instance.new("TextButton")
    BoxColorBtn.Size = UDim2.new(0, 40, 0, 16)
    BoxColorBtn.Position = UDim2.new(0, 6, 0, 38)
    BoxColorBtn.BackgroundColor3 = boxEspColor
    BoxColorBtn.BorderSizePixel = 0
    BoxColorBtn.Text = ""
    BoxColorBtn.ZIndex = 4
    BoxColorBtn.Parent = BoxFrame
    Instance.new("UICorner", BoxColorBtn).CornerRadius = UDim.new(0, 4)
    BoxColorBtn.MouseButton1Click:Connect(function()
        boxEspColor = Color3.fromRGB(math.random(100, 255), math.random(100, 255), math.random(100, 255))
        BoxColorBtn.BackgroundColor3 = boxEspColor
        for _, lines in pairs(boxEspDrawings) do
            for _, l in ipairs(lines) do l.Color = boxEspColor end
        end
    end)

    -- SKELETON ESP
    local skelEspEnabled = false
    local skelEspColor = Color3.fromRGB(0, 200, 255)
    local skelEspConnection = nil
    local skelEspDrawings = {}
    local SkeletonJoints = {
        {"Head", "UpperTorso"}, {"UpperTorso", "LowerTorso"},
        {"UpperTorso", "LeftUpperArm"}, {"LeftUpperArm", "LeftLowerArm"}, {"LeftLowerArm", "LeftHand"},
        {"UpperTorso", "RightUpperArm"}, {"RightUpperArm", "RightLowerArm"}, {"RightLowerArm", "RightHand"},
        {"LowerTorso", "LeftUpperLeg"}, {"LeftUpperLeg", "LeftLowerLeg"}, {"LeftLowerLeg", "LeftFoot"},
        {"LowerTorso", "RightUpperLeg"}, {"RightUpperLeg", "RightLowerLeg"}, {"RightLowerLeg", "RightFoot"}
    }
    local SkeletonJointsR6 = {
        {"Head", "Torso"}, {"Torso", "Left Arm"}, {"Torso", "Right Arm"},
        {"Torso", "Left Leg"}, {"Torso", "Right Leg"}
    }
    local SkelFrame = makeFrame(VisualContent, 60)
    makeLabel(SkelFrame, "Skeleton ESP", true)
    local SkelStatus = Instance.new("TextLabel")
    SkelStatus.Size = UDim2.new(1, -80, 0, 14)
    SkelStatus.Position = UDim2.new(0, 6, 0, 20)
    SkelStatus.BackgroundTransparency = 1
    SkelStatus.Text = "Off"
    SkelStatus.TextColor3 = Color3.fromRGB(150, 150, 165)
    SkelStatus.TextXAlignment = Enum.TextXAlignment.Left
    SkelStatus.Font = Enum.Font.Gotham
    SkelStatus.TextSize = 10
    SkelStatus.ZIndex = 4
    SkelStatus.Parent = SkelFrame
    local SkelToggle = makeToggle(SkelFrame)

    local function CreateSkeletonLines(count)
        local lines = {}
        for i = 1, count do
            local l = Drawing.new("Line")
            l.Thickness = 1; l.Transparency = 0.9; l.Color = skelEspColor; l.Visible = false
            lines[i] = l
        end
        return lines
    end

    local function GetSkeletonData(char, camera)
        local bones = {}
        local isR15 = char:FindFirstChild("UpperTorso") ~= nil
        local jointList = isR15 and SkeletonJoints or SkeletonJointsR6
        for _, pair in ipairs(jointList) do
            local p1 = char:FindFirstChild(pair[1])
            local p2 = char:FindFirstChild(pair[2])
            if p1 and p2 then
                local s1, on1 = camera:WorldToViewportPoint(p1.Position)
                local s2, on2 = camera:WorldToViewportPoint(p2.Position)
                if on1 and on2 and s1.Z > 0 and s2.Z > 0 then
                    table.insert(bones, {Vector2.new(s1.X, s1.Y), Vector2.new(s2.X, s2.Y)})
                end
            end
        end
        return bones
    end

    local function StartSkeletonEsp()
        if not Drawing then return end
        if skelEspConnection then skelEspConnection:Disconnect() end
        skelEspConnection = RunService.RenderStepped:Connect(function()
            if not skelEspEnabled then return end
            local camera = workspace.CurrentCamera
            if not camera then return end
            local active = {}
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and p.Character then
                    local hum = p.Character:FindFirstChildOfClass("Humanoid")
                    if hum and hum.Health > 0 then
                        local bones = GetSkeletonData(p.Character, camera)
                        if #bones > 0 then active[p] = bones end
                    end
                end
            end
            for p, bones in pairs(active) do
                if not skelEspDrawings[p] then skelEspDrawings[p] = CreateSkeletonLines(#bones) end
                local lines = skelEspDrawings[p]
                if #lines < #bones then
                    for i = #lines + 1, #bones do
                        local l = Drawing.new("Line")
                        l.Thickness = 1; l.Transparency = 0.9; l.Color = skelEspColor; l.Visible = false
                        lines[i] = l
                    end
                end
                for i, bone in ipairs(bones) do
                    lines[i].From = bone[1]; lines[i].To = bone[2]
                    lines[i].Color = skelEspColor; lines[i].Visible = true
                end
                for i = #bones + 1, #lines do lines[i].Visible = false end
            end
            for p, lines in pairs(skelEspDrawings) do
                if not active[p] then for _, l in ipairs(lines) do l.Visible = false end end
            end
        end)
    end
    local function StopSkeletonEsp()
        if skelEspConnection then skelEspConnection:Disconnect() end
        skelEspConnection = nil
        for _, lines in pairs(skelEspDrawings) do
            for _, l in ipairs(lines) do if l.Remove then l:Remove() end end
        end
        skelEspDrawings = {}
    end
    SkelToggle.MouseButton1Click:Connect(function()
        skelEspEnabled = not skelEspEnabled
        SkelStatus.Text = skelEspEnabled and "On" or "Off"
        SkelStatus.TextColor3 = skelEspEnabled and Color3.fromRGB(230, 230, 240) or Color3.fromRGB(150, 150, 165)
        if skelEspEnabled then StartSkeletonEsp() else StopSkeletonEsp() end
    end)
    local SkelColorBtn = Instance.new("TextButton")
    SkelColorBtn.Size = UDim2.new(0, 40, 0, 16)
    SkelColorBtn.Position = UDim2.new(0, 6, 0, 38)
    SkelColorBtn.BackgroundColor3 = skelEspColor
    SkelColorBtn.BorderSizePixel = 0
    SkelColorBtn.Text = ""
    SkelColorBtn.ZIndex = 4
    SkelColorBtn.Parent = SkelFrame
    Instance.new("UICorner", SkelColorBtn).CornerRadius = UDim.new(0, 4)
    SkelColorBtn.MouseButton1Click:Connect(function()
        skelEspColor = Color3.fromRGB(math.random(100, 255), math.random(100, 255), math.random(100, 255))
        SkelColorBtn.BackgroundColor3 = skelEspColor
        for _, lines in pairs(skelEspDrawings) do
            for _, l in ipairs(lines) do l.Color = skelEspColor end
        end
    end)
end

-- MAIN
local MainContent = sectionContents["Main"]
if MainContent then
    local ML = MainContent:FindFirstChildOfClass("TextLabel"); if ML then ML.Text = "" end

    -- NOCLIP
    local noclipEnabled = false
    local noclipConnection = nil
    local noclipOriginal = {}
    local NC_Frame = makeFrame(MainContent, 24)
    local NC_Label = Instance.new("TextLabel")
    NC_Label.Size = UDim2.new(1, -40, 1, 0)
    NC_Label.Position = UDim2.new(0, 6, 0, 0)
    NC_Label.BackgroundTransparency = 1
    NC_Label.Text = "Noclip"
    NC_Label.TextColor3 = Color3.fromRGB(230, 230, 240)
    NC_Label.TextXAlignment = Enum.TextXAlignment.Left
    NC_Label.Font = Enum.Font.Gotham
    NC_Label.TextSize = 11
    NC_Label.ZIndex = 4
    NC_Label.Parent = NC_Frame
    local NC_Toggle = Instance.new("TextButton")
    NC_Toggle.Size = UDim2.new(0, 28, 0, 14)
    NC_Toggle.Position = UDim2.new(1, -34, 0.5, -7)
    NC_Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    NC_Toggle.BorderSizePixel = 0
    NC_Toggle.Text = ""
    NC_Toggle.ZIndex = 4
    NC_Toggle.Parent = NC_Frame
    Instance.new("UICorner", NC_Toggle).CornerRadius = UDim.new(0, 7)
    local NC_Circle = Instance.new("Frame")
    NC_Circle.Size = UDim2.new(0, 10, 0, 10)
    NC_Circle.Position = UDim2.new(0, 2, 0.5, -5)
    NC_Circle.BackgroundColor3 = Color3.fromRGB(230, 230, 240)
    NC_Circle.BorderSizePixel = 0
    NC_Circle.ZIndex = 5
    NC_Circle.Parent = NC_Toggle
    Instance.new("UICorner", NC_Circle).CornerRadius = UDim.new(0, 5)

    local function SetNoclip(state)
        local char = player.Character
        if not char then return end
        for _, part in ipairs(char:GetDescendants()) do
            if part:IsA("BasePart") then
                if state then
                    if noclipOriginal[part] == nil then noclipOriginal[part] = part.CanCollide end
                    part.CanCollide = false
                else
                    if noclipOriginal[part] ~= nil then
                        part.CanCollide = noclipOriginal[part]
                        noclipOriginal[part] = nil
                    end
                end
            end
        end
    end

    local function StartNoclip()
        noclipEnabled = true
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = RunService.Stepped:Connect(function()
            if not noclipEnabled then return end
            local char = player.Character
            if not char then return end
            for _, part in ipairs(char:GetDescendants()) do
                if part:IsA("BasePart") then
                    if noclipOriginal[part] == nil then noclipOriginal[part] = part.CanCollide end
                    part.CanCollide = false
                end
            end
        end)
        SetNoclip(true)
    end
    local function StopNoclip()
        noclipEnabled = false
        if noclipConnection then noclipConnection:Disconnect() end
        noclipConnection = nil
        SetNoclip(false)
        noclipOriginal = {}
    end

    NC_Toggle.MouseButton1Click:Connect(function()
        if noclipEnabled then
            StopNoclip()
            TweenService:Create(NC_Toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 66)}):Play()
            TweenService:Create(NC_Circle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -5)}):Play()
        else
            StartNoclip()
            TweenService:Create(NC_Toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 80, 100)}):Play()
            TweenService:Create(NC_Circle, TweenInfo.new(0.2), {Position = UDim2.new(1, -12, 0.5, -5)}):Play()
        end
    end)

    local speedEnabled = false
    local targetSpeed = 16
    local SHFrame = makeFrame(MainContent, 60, 28)
    makeLabel(SHFrame, "Speed Hack", true)
    local SHValue = Instance.new("TextLabel")
    SHValue.Size = UDim2.new(0, 30, 0, 20)
    SHValue.Position = UDim2.new(1, -36, 0, 0)
    SHValue.BackgroundTransparency = 1
    SHValue.Text = "16"
    SHValue.TextColor3 = Color3.fromRGB(150, 150, 165)
    SHValue.TextXAlignment = Enum.TextXAlignment.Right
    SHValue.Font = Enum.Font.GothamBold
    SHValue.TextSize = 11
    SHValue.ZIndex = 4
    SHValue.Parent = SHFrame
    local ToggleBtn = makeToggle(SHFrame, -70)
    ToggleBtn.MouseButton1Click:Connect(function()
        speedEnabled = not speedEnabled
        SHValue.TextColor3 = speedEnabled and Color3.fromRGB(230, 230, 240) or Color3.fromRGB(150, 150, 165)
        if not speedEnabled then
            local char = player.Character
            if char and char:FindFirstChildOfClass("Humanoid") then char:FindFirstChildOfClass("Humanoid").WalkSpeed = 16 end
        end
    end)
    local SliderBG, SliderFill, SliderKnob = makeSlider(SHFrame, 30, 0.16)
    setupSlider(SliderBG, SliderFill, SliderKnob, SHValue, 1, 100, 16, function(v) targetSpeed = v end)
    RunService.RenderStepped:Connect(function(dt)
        if not speedEnabled then return end
        local char = player.Character; if not char then return end
        local humanoid = char:FindFirstChildOfClass("Humanoid"); if not humanoid then return end
        local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return end
        humanoid.WalkSpeed = 0
        local bv = hrp:FindFirstChild("DeltaSpeedBV")
        if not bv then
            bv = Instance.new("BodyVelocity")
            bv.Name = "DeltaSpeedBV"
            bv.MaxForce = Vector3.new(math.huge, 0, math.huge)
            bv.Velocity = Vector3.new(0, 0, 0)
            bv.Parent = hrp
        end
        if humanoid.MoveDirection.Magnitude > 0 then
            bv.Velocity = humanoid.MoveDirection * targetSpeed
        else
            bv.Velocity = Vector3.new(0, 0, 0)
        end
    end)
    player.CharacterAdded:Connect(function()
        task.wait(0.2)
        if not speedEnabled then
            local char = player.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local bv = hrp:FindFirstChild("DeltaSpeedBV")
                    if bv then bv:Destroy() end
                end
            end
        end
    end)

    local jumpHackEnabled = false
    local jumpMultiplier = 1
    local JHFrame = makeFrame(MainContent, 60, 92)
    makeLabel(JHFrame, "Jump Hack (High Jump)", true)
    local JHValue = Instance.new("TextLabel")
    JHValue.Size = UDim2.new(0, 30, 0, 20)
    JHValue.Position = UDim2.new(1, -36, 0, 0)
    JHValue.BackgroundTransparency = 1
    JHValue.Text = "1x"
    JHValue.TextColor3 = Color3.fromRGB(150, 150, 165)
    JHValue.TextXAlignment = Enum.TextXAlignment.Right
    JHValue.Font = Enum.Font.GothamBold
    JHValue.TextSize = 11
    JHValue.ZIndex = 4
    JHValue.Parent = JHFrame
    local JHToggle = makeToggle(JHFrame, -70)
    JHToggle.MouseButton1Click:Connect(function()
        jumpHackEnabled = not jumpHackEnabled
        JHValue.TextColor3 = jumpHackEnabled and Color3.fromRGB(230, 230, 240) or Color3.fromRGB(150, 150, 165)
    end)
    local JHSliderBG, JHSliderFill, JHSliderKnob = makeSlider(JHFrame, 30, 0)
    setupSlider(JHSliderBG, JHSliderFill, JHSliderKnob, nil, 1, 3, 1, function(v) jumpMultiplier = v end)
    UserInputService.JumpRequest:Connect(function()
        if jumpHackEnabled then
            local char = player.Character
            if char then
                local hrp = char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    local jumpPower = 50 + (jumpMultiplier * 60)
                    local jbv = Instance.new("BodyVelocity")
                    jbv.MaxForce = Vector3.new(0, math.huge, 0)
                    jbv.Velocity = Vector3.new(hrp.Velocity.X, jumpPower, hrp.Velocity.Z)
                    jbv.Parent = hrp
                    game:GetService("Debris"):AddItem(jbv, 0.15)
                end
            end
        end
    end)

    -- IMPROVED ANTIFLING
    local antiFlingEnabled = false
    local antiFlingConnection = nil
    local AF_Frame = makeFrame(MainContent, 24, 156)
    local AF_Label = Instance.new("TextLabel")
    AF_Label.Size = UDim2.new(1, -40, 1, 0)
    AF_Label.Position = UDim2.new(0, 6, 0, 0)
    AF_Label.BackgroundTransparency = 1
    AF_Label.Text = "AntiFling (Speed Check)"
    AF_Label.TextColor3 = Color3.fromRGB(230, 230, 240)
    AF_Label.TextXAlignment = Enum.TextXAlignment.Left
    AF_Label.Font = Enum.Font.Gotham
    AF_Label.TextSize = 11
    AF_Label.ZIndex = 4
    AF_Label.Parent = AF_Frame
    local AF_Toggle = Instance.new("TextButton")
    AF_Toggle.Size = UDim2.new(0, 28, 0, 14)
    AF_Toggle.Position = UDim2.new(1, -34, 0.5, -7)
    AF_Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    AF_Toggle.BorderSizePixel = 0
    AF_Toggle.Text = ""
    AF_Toggle.ZIndex = 4
    AF_Toggle.Parent = AF_Frame
    Instance.new("UICorner", AF_Toggle).CornerRadius = UDim.new(0, 7)
    local AF_Circle = Instance.new("Frame")
    AF_Circle.Size = UDim2.new(0, 10, 0, 10)
    AF_Circle.Position = UDim2.new(0, 2, 0.5, -5)
    AF_Circle.BackgroundColor3 = Color3.fromRGB(230, 230, 240)
    AF_Circle.BorderSizePixel = 0
    AF_Circle.ZIndex = 5
    AF_Circle.Parent = AF_Toggle
    Instance.new("UICorner", AF_Circle).CornerRadius = UDim.new(0, 5)

    local function CleanAntiFling()
        local char = player.Character
        if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end

        local detectedFling = false

        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.Character then
                local tHrp = p.Character:FindFirstChild("HumanoidRootPart")
                if tHrp then
                    if tHrp.Velocity.Magnitude > 35 then
                        if (hrp.Position - tHrp.Position).Magnitude < 50 then
                            detectedFling = true
                            tHrp.Velocity = Vector3.new(0, 0, 0)
                            tHrp.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                            
                            for _, obj in ipairs(tHrp:GetChildren()) do
                                if obj:IsA("BodyVelocity") or obj:IsA("BodyAngularVelocity") or obj:IsA("BodyForce") then
                                    obj:Destroy()
                                end
                            end
                        end
                    end
                end
            end
        end

        local hasExternalForce = false
        for _, obj in ipairs(hrp:GetChildren()) do
            if obj:IsA("BodyVelocity") or obj:IsA("BodyForce") or obj:IsA("BodyAngularVelocity") or obj:IsA("BodyGyro") or obj:IsA("BodyPosition") then
                if obj.Name ~= "FlyGyro" and obj.Name ~= "FlingAngular" and obj.Name ~= "FlingGyro" and obj.Name ~= "FlingVelocity" and obj.Name ~= "DeltaSpeedBV" then
                    obj:Destroy()
                    hasExternalForce = true
                end
            end
        end

        if detectedFling or hasExternalForce then
            local currentVel = hrp.Velocity
            hrp.Velocity = Vector3.new(0, currentVel.Y, 0)
            hrp.AssemblyLinearVelocity = Vector3.new(0, currentVel.Y, 0)
            
            if humanoid.PlatformStand then humanoid.PlatformStand = false end
            local state = humanoid:GetState()
            if state == Enum.HumanoidStateType.Physics or state == Enum.HumanoidStateType.FallingDown or state == Enum.HumanoidStateType.Ragdoll then
                humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            end
        end
    end

    local function StartAntiFling()
        if antiFlingConnection then antiFlingConnection:Disconnect() end
        antiFlingConnection = RunService.Heartbeat:Connect(function()
            if not antiFlingEnabled then return end
            CleanAntiFling()
        end)
    end
    local function StopAntiFling()
        if antiFlingConnection then antiFlingConnection:Disconnect() end
        antiFlingConnection = nil
    end
    AF_Toggle.MouseButton1Click:Connect(function()
        antiFlingEnabled = not antiFlingEnabled
        TweenService:Create(AF_Toggle, TweenInfo.new(0.2), {BackgroundColor3 = antiFlingEnabled and Color3.fromRGB(80, 80, 100) or Color3.fromRGB(50, 50, 66)}):Play()
        TweenService:Create(AF_Circle, TweenInfo.new(0.2), {Position = antiFlingEnabled and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)}):Play()
        if antiFlingEnabled then StartAntiFling() else StopAntiFling() end
    end)
    player.CharacterAdded:Connect(function(char)
        task.wait(0.5)
        if antiFlingEnabled then CleanAntiFling() end
    end)

    local flyEnabled = false
    local flySpeed = 50
    local flyConnection = nil
    local upBtnPressed = false
    local downBtnPressed = false
    local FlyJoystick = Instance.new("Frame")
    FlyJoystick.Size = UDim2.new(0, 120, 0, 120)
    FlyJoystick.Position = UDim2.new(0, 40, 0.5, -60)
    FlyJoystick.BackgroundColor3 = Color3.fromRGB(22, 22, 28)
    FlyJoystick.BackgroundTransparency = 0.5
    FlyJoystick.BorderSizePixel = 0
    FlyJoystick.Visible = false
    FlyJoystick.ZIndex = 10
    FlyJoystick.Parent = ScreenGui
    Instance.new("UICorner", FlyJoystick).CornerRadius = UDim.new(1, 0)
    local FlyJoystickBtn = Instance.new("Frame")
    FlyJoystickBtn.Size = UDim2.new(0, 50, 0, 50)
    FlyJoystickBtn.Position = UDim2.new(0.5, -25, 0.5, -25)
    FlyJoystickBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    FlyJoystickBtn.BorderSizePixel = 0
    FlyJoystickBtn.Parent = FlyJoystick
    Instance.new("UICorner", FlyJoystickBtn).CornerRadius = UDim.new(1, 0)
    local flyMoveDir = Vector3.new(0, 0, 0)
    local joystickDragging = false
    FlyJoystick.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then joystickDragging = true end
    end)
    UserInputService.InputChanged:Connect(function(input)
        if joystickDragging and (input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement) then
            local center = FlyJoystick.AbsolutePosition + (FlyJoystick.AbsoluteSize / 2)
            local delta = Vector2.new(input.Position.X, input.Position.Y) - center
            local magnitude = math.min(delta.Magnitude, FlyJoystick.AbsoluteSize.X / 2)
            if delta.Magnitude > 0 then delta = delta.Unit * magnitude end
            FlyJoystickBtn.Position = UDim2.new(0.5, delta.X - 25, 0.5, delta.Y - 25)
            local camera = workspace.CurrentCamera
            flyMoveDir = (camera.CFrame.RightVector * (delta.X / 60)) - (camera.CFrame.LookVector * (delta.Y / 60))
        end
    end)
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
            joystickDragging = false
            FlyJoystickBtn.Position = UDim2.new(0.5, -25, 0.5, -25)
            flyMoveDir = Vector3.new(0, 0, 0)
        end
    end)
    local FlyFrame = makeFrame(MainContent, 80, 184)
    makeLabel(FlyFrame, "Fly", true)
    local FlyToggle = makeToggle(FlyFrame)
    local UpBtn = Instance.new("TextButton")
    UpBtn.Size = UDim2.new(0, 40, 0, 16)
    UpBtn.Position = UDim2.new(0, 6, 0, 20)
    UpBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    UpBtn.BorderSizePixel = 0
    UpBtn.Text = "▲"
    UpBtn.TextColor3 = Color3.fromRGB(230, 230, 240)
    UpBtn.Font = Enum.Font.GothamBold
    UpBtn.TextSize = 10
    UpBtn.ZIndex = 4
    UpBtn.Parent = FlyFrame
    local DownBtn = Instance.new("TextButton")
    DownBtn.Size = UDim2.new(0, 40, 0, 16)
    DownBtn.Position = UDim2.new(0, 50, 0, 20)
    DownBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    DownBtn.BorderSizePixel = 0
    DownBtn.Text = "▼"
    DownBtn.TextColor3 = Color3.fromRGB(230, 230, 240)
    DownBtn.Font = Enum.Font.GothamBold
    DownBtn.TextSize = 10
    DownBtn.ZIndex = 4
    DownBtn.Parent = FlyFrame
    UpBtn.MouseButton1Down:Connect(function() upBtnPressed = true end)
    UpBtn.MouseButton1Up:Connect(function() upBtnPressed = false end)
    DownBtn.MouseButton1Down:Connect(function() downBtnPressed = true end)
    DownBtn.MouseButton1Up:Connect(function() downBtnPressed = false end)
    local FlySliderBG, FlySliderFill, FlySliderKnob = makeSlider(FlyFrame, 44, 0.5)
    setupSlider(FlySliderBG, FlySliderFill, FlySliderKnob, nil, 10, 200, 50, function(v) flySpeed = v end)
    local function UpdateFlyState()
        local char = player.Character; if not char then return end
        local humanoid = char:FindFirstChildOfClass("Humanoid"); local hrp = char:FindFirstChild("HumanoidRootPart")
        if not humanoid or not hrp then return end
        if flyEnabled then
            humanoid:ChangeState(Enum.HumanoidStateType.Physics)
            local existing = hrp:FindFirstChild("FlyGyro")
            if not existing then
                local gyro = Instance.new("BodyGyro")
                gyro.Name = "FlyGyro"
                gyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                gyro.P = 10000
                gyro.CFrame = CFrame.new(Vector3.new(0,0,0), workspace.CurrentCamera.CFrame.LookVector)
                gyro.Parent = hrp
            end
            if flyConnection then flyConnection:Disconnect() end
            flyConnection = RunService.RenderStepped:Connect(function(dt)
                if not flyEnabled then return end
                local currentChar = player.Character; if not currentChar then return end
                local currentHrp = currentChar:FindFirstChild("HumanoidRootPart"); if not currentHrp then return end
                local gyro = currentHrp:FindFirstChild("FlyGyro")
                local finalDir = Vector3.new(0, 0, 0)
                if flyMoveDir.Magnitude > 0.05 then finalDir = flyMoveDir.Unit end
                if upBtnPressed then finalDir = finalDir + Vector3.new(0, 1, 0) end
                if downBtnPressed then finalDir = finalDir - Vector3.new(0, 1, 0) end
                if finalDir.Magnitude > 0 then currentHrp.CFrame = currentHrp.CFrame + (finalDir.Unit * flySpeed * dt) end
                currentHrp.Velocity = Vector3.new(0, 0, 0)
                if gyro then gyro.CFrame = workspace.CurrentCamera.CFrame end
            end)
        else
            humanoid:ChangeState(Enum.HumanoidStateType.GettingUp)
            if flyConnection then flyConnection:Disconnect() end
            local g = hrp:FindFirstChild("FlyGyro"); if g then g:Destroy() end
        end
    end
    FlyToggle.MouseButton1Click:Connect(function()
        flyEnabled = not flyEnabled
        FlyJoystick.Visible = flyEnabled
        UpdateFlyState()
    end)

    local antiRagdollEnabled = false
    local ARFrame = makeFrame(MainContent, 24, 268)
    local ARLabel = Instance.new("TextLabel")
    ARLabel.Size = UDim2.new(1, -40, 1, 0)
    ARLabel.Position = UDim2.new(0, 6, 0, 0)
    ARLabel.BackgroundTransparency = 1
    ARLabel.Text = "Anti-Ragdoll"
    ARLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
    ARLabel.TextXAlignment = Enum.TextXAlignment.Left
    ARLabel.Font = Enum.Font.Gotham
    ARLabel.TextSize = 11
    ARLabel.ZIndex = 4
    ARLabel.Parent = ARFrame
    local ARToggle = Instance.new("TextButton")
    ARToggle.Size = UDim2.new(0, 28, 0, 14)
    ARToggle.Position = UDim2.new(1, -34, 0.5, -7)
    ARToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    ARToggle.BorderSizePixel = 0
    ARToggle.Text = ""
    ARToggle.ZIndex = 4
    ARToggle.Parent = ARFrame
    Instance.new("UICorner", ARToggle).CornerRadius = UDim.new(0, 7)
    local ARCircle = Instance.new("Frame")
    ARCircle.Size = UDim2.new(0, 10, 0, 10)
    ARCircle.Position = UDim2.new(0, 2, 0.5, -5)
    ARCircle.BackgroundColor3 = Color3.fromRGB(230, 230, 240)
    ARCircle.BorderSizePixel = 0
    ARCircle.ZIndex = 5
    ARCircle.Parent = ARToggle
    Instance.new("UICorner", ARCircle).CornerRadius = UDim.new(0, 5)
    ARToggle.MouseButton1Click:Connect(function()
        antiRagdollEnabled = not antiRagdollEnabled
        TweenService:Create(ARToggle, TweenInfo.new(0.2), {BackgroundColor3 = antiRagdollEnabled and Color3.fromRGB(80, 80, 100) or Color3.fromRGB(50, 50, 66)}):Play()
        TweenService:Create(ARCircle, TweenInfo.new(0.2), {Position = antiRagdollEnabled and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)}):Play()
    end)
    RunService.Heartbeat:Connect(function()
        if not antiRagdollEnabled then return end
        local char = player.Character; if not char then return end
        local humanoid = char:FindFirstChildOfClass("Humanoid"); if not humanoid then return end
        if humanoid:GetState() == Enum.HumanoidStateType.Physics then humanoid:ChangeState(Enum.HumanoidStateType.Running) end
    end)

    local flingEnabled = false
    local flingConnection = nil
    local flingSpinSpeed = 0
    local flingCooldown = 0
    local FlingFrame = makeFrame(MainContent, 68, 296)
    makeLabel(FlingFrame, "Fling (spin + aim)", true)
    local FlingToggle = makeToggle(FlingFrame)
    local FlingInput = Instance.new("TextBox")
    FlingInput.Size = UDim2.new(1, -50, 0, 18)
    FlingInput.Position = UDim2.new(0, 6, 0, 22)
    FlingInput.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    FlingInput.BorderSizePixel = 0
    FlingInput.PlaceholderText = "Ник цели (пусто = ближайший)"
    FlingInput.Text = ""
    FlingInput.TextColor3 = Color3.fromRGB(230, 230, 240)
    FlingInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
    FlingInput.Font = Enum.Font.Gotham
    FlingInput.TextSize = 10
    FlingInput.ClearTextOnFocus = false
    FlingInput.ZIndex = 4
    FlingInput.Parent = FlingFrame
    Instance.new("UICorner", FlingInput).CornerRadius = UDim.new(0, 4)
    local FP = Instance.new("UIPadding", FlingInput); FP.PaddingLeft = UDim.new(0, 6)
    local FlingSliderBG, FlingSliderFill, FlingSliderKnob = makeSlider(FlingFrame, 48, 0.5)
    local function FindTarget()
        local name = FlingInput.Text:lower()
        if name ~= "" then
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and (p.Name:lower() == name or p.DisplayName:lower() == name or p.Name:lower():find(name)) then return p end
            end
            return nil
        end
        local char = player.Character; if not char then return nil end
        local hrp = char:FindFirstChild("HumanoidRootPart"); if not hrp then return nil end
        local best, bestDist = nil, math.huge
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= player and p.Character then
                local tHrp = p.Character:FindFirstChild("HumanoidRootPart")
                if tHrp then
                    local d = (hrp.Position - tHrp.Position).Magnitude
                    if d < bestDist then bestDist = d; best = p end
                end
            end
        end
        return best
    end
    local function CleanupTarget(targetChar)
        if not targetChar then return end
        local tHrp = targetChar:FindFirstChild("HumanoidRootPart")
        local tHumanoid = targetChar:FindFirstChildOfClass("Humanoid")
        if tHrp then
            for _, n in ipairs({"FlingPush","FlingSpin","FlingForce"}) do
                local o = tHrp:FindFirstChild(n); if o then o:Destroy() end
            end
        end
        if tHumanoid then tHumanoid.PlatformStand = false; tHumanoid:ChangeState(Enum.HumanoidStateType.GettingUp) end
    end
    local function StopFling()
        if flingConnection then flingConnection:Disconnect() end
        flingConnection = nil; flingSpinSpeed = 0; flingCooldown = 0
        local char = player.Character
        if char then
            local hrp = char:FindFirstChild("HumanoidRootPart")
            if hrp then
                for _, n in ipairs({"FlingAngular","FlingGyro","FlingVelocity"}) do
                    local o = hrp:FindFirstChild(n); if o then o:Destroy() end
                end
            end
            local h = char:FindFirstChildOfClass("Humanoid"); if h then h:ChangeState(Enum.HumanoidStateType.GettingUp) end
        end
    end
    local function StartFling()
        local char = player.Character; if not char then return end
        local hrp = char:FindFirstChild("HumanoidRootPart")
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not hrp or not humanoid then return end
        humanoid:ChangeState(Enum.HumanoidStateType.Physics)
        local ang = hrp:FindFirstChild("FlingAngular")
        if not ang then
            ang = Instance.new("BodyAngularVelocity"); ang.Name = "FlingAngular"
            ang.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            ang.AngularVelocity = Vector3.new(50000, 50000, 50000); ang.Parent = hrp
        end
        local gyro = hrp:FindFirstChild("FlingGyro")
        if not gyro then
            gyro = Instance.new("BodyGyro"); gyro.Name = "FlingGyro"
            gyro.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
            gyro.P = 100000; gyro.D = 1000; gyro.CFrame = hrp.CFrame; gyro.Parent = hrp
        end
        local vel = hrp:FindFirstChild("FlingVelocity")
        if not vel then
            vel = Instance.new("BodyVelocity"); vel.Name = "FlingVelocity"
            vel.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
            vel.Velocity = Vector3.new(0, 0, 0); vel.Parent = hrp
        end
        if flingConnection then flingConnection:Disconnect() end
        flingConnection = RunService.Heartbeat:Connect(function(dt)
            if not flingEnabled then return end
            local cChar = player.Character; if not cChar then return end
            local cHrp = cChar:FindFirstChild("HumanoidRootPart"); if not cHrp then return end
            local cAng = cHrp:FindFirstChild("FlingAngular")
            local cGyro = cHrp:FindFirstChild("FlingGyro")
            local cVel = cHrp:FindFirstChild("FlingVelocity")
            if not cAng or not cGyro or not cVel then return end
            flingSpinSpeed = math.min(flingSpinSpeed + 2000, 500000)
            cAng.AngularVelocity = Vector3.new(flingSpinSpeed, flingSpinSpeed, flingSpinSpeed)
            cGyro.CFrame = CFrame.new(cHrp.Position)
            cVel.Velocity = Vector3.new(0, 0, 0)
            if flingCooldown > 0 then flingCooldown = flingCooldown - dt; return end
            local target = FindTarget()
            if target and target.Character then
                local tHrp = target.Character:FindFirstChild("HumanoidRootPart")
                local tHumanoid = target.Character:FindFirstChildOfClass("Humanoid")
                if tHrp and tHumanoid then
                    local dir = cHrp.Position - tHrp.Position
                    if dir.Magnitude < 0.5 then dir = Vector3.new(0, 0, 1) end
                    cHrp.CFrame = CFrame.new(tHrp.Position + dir.Unit * 2.5 + Vector3.new(0, 2, 0))
                    tHumanoid.PlatformStand = true
                    for _, n in ipairs({"FlingPush","FlingSpin","FlingForce"}) do
                        local o = tHrp:FindFirstChild(n); if o then o:Destroy() end
                    end
                    tHrp.CFrame = tHrp.CFrame + Vector3.new(math.random(-50,50), math.random(100,200), math.random(-50,50))
                    local force = Instance.new("BodyForce"); force.Name = "FlingForce"
                    force.Force = Vector3.new(math.random(-500000,500000), math.random(800000,1500000), math.random(-500000,500000))
                    force.Parent = tHrp
                    local push = Instance.new("BodyVelocity"); push.Name = "FlingPush"
                    push.MaxForce = Vector3.new(math.huge, math.huge, math.huge)
                    push.Velocity = Vector3.new(math.random(-100000,100000), math.random(200000,500000), math.random(-100000,100000))
                    push.Parent = tHrp
                    local spin = Instance.new("BodyAngularVelocity"); spin.Name = "FlingSpin"
                    spin.MaxTorque = Vector3.new(math.huge, math.huge, math.huge)
                    spin.AngularVelocity = Vector3.new(100000, 100000, 100000); spin.Parent = tHrp
                    task.delay(1.5, function() CleanupTarget(target.Character) end)
                    flingCooldown = 0.5
                end
            else
                flingCooldown = math.max(0, flingCooldown - dt)
            end
        end)
    end
    FlingToggle.MouseButton1Click:Connect(function()
        flingEnabled = not flingEnabled
        if flingEnabled then flingSpinSpeed = 50000; StartFling() else StopFling() end
    end)
end

-- MOVEMENT
local MovementContent = sectionContents["Movement"]
if MovementContent then
    local ML = MovementContent:FindFirstChildOfClass("TextLabel"); if ML then ML.Text = "" end
    local function CreateToggle(name, defaultState, callback, parent)
        local f = makeFrame(parent, 24)
        local l = Instance.new("TextLabel")
        l.Size = UDim2.new(1, -40, 1, 0); l.Position = UDim2.new(0, 6, 0, 0)
        l.BackgroundTransparency = 1; l.Text = name; l.TextColor3 = Color3.fromRGB(230, 230, 240)
        l.TextXAlignment = Enum.TextXAlignment.Left; l.Font = Enum.Font.Gotham; l.TextSize = 11
        l.ZIndex = 4; l.Parent = f
        local btn = Instance.new("TextButton")
        btn.Size = UDim2.new(0, 28, 0, 14); btn.Position = UDim2.new(1, -34, 0.5, -7)
        btn.BackgroundColor3 = defaultState and Color3.fromRGB(80, 80, 100) or Color3.fromRGB(50, 50, 66)
        btn.BorderSizePixel = 0; btn.Text = ""; btn.ZIndex = 4; btn.Parent = f
        Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 7)
        local circle = Instance.new("Frame")
        circle.Size = UDim2.new(0, 10, 0, 10)
        circle.Position = defaultState and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)
        circle.BackgroundColor3 = Color3.fromRGB(230, 230, 240); circle.BorderSizePixel = 0
        circle.ZIndex = 5; circle.Parent = btn
        Instance.new("UICorner", circle).CornerRadius = UDim.new(0, 5)
        local on = defaultState
        callback(on)
        btn.MouseButton1Click:Connect(function()
            on = not on
            TweenService:Create(btn, TweenInfo.new(0.2), {BackgroundColor3 = on and Color3.fromRGB(80, 80, 100) or Color3.fromRGB(50, 50, 66)}):Play()
            TweenService:Create(circle, TweenInfo.new(0.2), {Position = on and UDim2.new(1, -12, 0.5, -5) or UDim2.new(0, 2, 0.5, -5)}):Play()
            callback(on)
        end)
    end

    -- COPY MOVEMENTS
    local copyEnabled = false
    local copyConnection = nil
    local copyTarget = nil
    local CopyFrame = makeFrame(MovementContent, 68)
    makeLabel(CopyFrame, "Copy Movements", true)
    local CopyInput = Instance.new("TextBox")
    CopyInput.Size = UDim2.new(1, -50, 0, 20)
    CopyInput.Position = UDim2.new(0, 6, 0, 22)
    CopyInput.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    CopyInput.BorderSizePixel = 0
    CopyInput.PlaceholderText = "Ник цели..."
    CopyInput.Text = ""
    CopyInput.TextColor3 = Color3.fromRGB(230, 230, 240)
    CopyInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
    CopyInput.Font = Enum.Font.Gotham
    CopyInput.TextSize = 10
    CopyInput.ClearTextOnFocus = false
    CopyInput.ZIndex = 4
    CopyInput.Parent = CopyFrame
    Instance.new("UICorner", CopyInput).CornerRadius = UDim.new(0, 4)
    local CopyPad = Instance.new("UIPadding", CopyInput); CopyPad.PaddingLeft = UDim.new(0, 6)
    local CopyToggle = makeToggle(CopyFrame)

    local function DisableCopy()
        copyEnabled = false
        if copyConnection then copyConnection:Disconnect() end
        copyConnection = nil
        copyTarget = nil
        CopyToggle.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
        local c = CopyToggle:FindFirstChildOfClass("Frame")
        if c then c.Position = UDim2.new(0, 2, 0.5, -5) end
    end

    CopyToggle.MouseButton1Click:Connect(function()
        copyEnabled = not copyEnabled
        if copyEnabled then
            local targetName = CopyInput.Text:lower()
            copyTarget = nil
            for _, p in ipairs(Players:GetPlayers()) do
                if p ~= player and (p.Name:lower() == targetName or p.DisplayName:lower() == targetName or p.Name:lower():find(targetName)) then
                    copyTarget = p
                    break
                end
            end
            if not copyTarget then
                DisableCopy()
                return
            end

            if copyConnection then copyConnection:Disconnect() end
            copyConnection = RunService.RenderStepped:Connect(function()
                if not copyEnabled then return end
                if not copyTarget or not copyTarget.Character then DisableCopy(); return end
                local myChar = player.Character
                if not myChar then return end
                local myHrp = myChar:FindFirstChild("HumanoidRootPart")
                local tHrp = copyTarget.Character:FindFirstChild("HumanoidRootPart")
                if myHrp and tHrp then
                    local backPos = tHrp.CFrame * CFrame.new(0, 0, 3)
                    myHrp.CFrame = backPos
                    myHrp.Velocity = Vector3.new(0, 0, 0)
                end
            end)
        else
            DisableCopy()
        end
    end)

    -- CLICK TELEPORT
    local clickTpEnabled = false
    local clickTpConnection = nil
    local ClickFrame = makeFrame(MovementContent, 44, 72)
    makeLabel(ClickFrame, "Click Teleport (Tap)", true)

    local ClickToggle = makeToggle(ClickFrame, -34)
    local clickTpActive = false

    ClickToggle.MouseButton1Click:Connect(function()
        clickTpEnabled = not clickTpEnabled
        if clickTpEnabled then
            if clickTpConnection then clickTpConnection:Disconnect() end
            clickTpConnection = UserInputService.InputBegan:Connect(function(input, gameProcessed)
                if gameProcessed then return end
                if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
                    if clickTpEnabled and not clickTpActive then
                        clickTpActive = true
                        local touchPos = input.Position
                        local camera = workspace.CurrentCamera
                        local ray = camera:ScreenPointToRay(touchPos.X, touchPos.Y)
                        local raycastParams = RaycastParams.new()
                        raycastParams.FilterType = Enum.RaycastFilterType.Exclude
                        raycastParams.FilterDescendantsInstances = {player.Character, workspace.CurrentCamera}
                        local result = workspace:Raycast(ray.Origin, ray.Direction * 10000, raycastParams)
                        if result then
                            local char = player.Character
                            if char then
                                local hrp = char:FindFirstChild("HumanoidRootPart")
                                if hrp then
                                    task.wait(0.2)
                                    hrp.CFrame = CFrame.new(result.Position + Vector3.new(0, 3, 0))
                                end
                            end
                        end
                        task.wait(1)
                        clickTpActive = false
                    end
                end
            end)
        else
            if clickTpConnection then clickTpConnection:Disconnect() end
            clickTpConnection = nil
            clickTpActive = false
        end
    end)
end

-- MISC
local MiscContent = sectionContents["Misc"]
if MiscContent then
    local ML = MiscContent:FindFirstChildOfClass("TextLabel"); if ML then ML.Text = "" end

    -- FAKE DEATH
    local fakeDeathEnabled = false
    local fakeDeathConnection = nil
    local fakeDeathHealthStore = nil

    local FD_Frame = makeFrame(MiscContent, 24)
    local FD_Label = Instance.new("TextLabel")
    FD_Label.Size = UDim2.new(1, -40, 1, 0)
    FD_Label.Position = UDim2.new(0, 6, 0, 0)
    FD_Label.BackgroundTransparency = 1
    FD_Label.Text = "Fake Death"
    FD_Label.TextColor3 = Color3.fromRGB(230, 230, 240)
    FD_Label.TextXAlignment = Enum.TextXAlignment.Left
    FD_Label.Font = Enum.Font.Gotham
    FD_Label.TextSize = 11
    FD_Label.ZIndex = 4
    FD_Label.Parent = FD_Frame
    local FD_Toggle = Instance.new("TextButton")
    FD_Toggle.Size = UDim2.new(0, 28, 0, 14)
    FD_Toggle.Position = UDim2.new(1, -34, 0.5, -7)
    FD_Toggle.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    FD_Toggle.BorderSizePixel = 0
    FD_Toggle.Text = ""
    FD_Toggle.ZIndex = 4
    FD_Toggle.Parent = FD_Frame
    Instance.new("UICorner", FD_Toggle).CornerRadius = UDim.new(0, 7)
    local FD_Circle = Instance.new("Frame")
    FD_Circle.Size = UDim2.new(0, 10, 0, 10)
    FD_Circle.Position = UDim2.new(0, 2, 0.5, -5)
    FD_Circle.BackgroundColor3 = Color3.fromRGB(230, 230, 240)
    FD_Circle.BorderSizePixel = 0
    FD_Circle.ZIndex = 5
    FD_Circle.Parent = FD_Toggle
    Instance.new("UICorner", FD_Circle).CornerRadius = UDim.new(0, 5)

    local function StartFakeDeath()
        fakeDeathEnabled = true
        local char = player.Character
        if not char then return end
        local humanoid = char:FindFirstChildOfClass("Humanoid")
        if not humanoid then return end
        fakeDeathHealthStore = humanoid.Health
        if fakeDeathConnection then fakeDeathConnection:Disconnect() end
        fakeDeathConnection = RunService.Heartbeat:Connect(function()
            if not fakeDeathEnabled then return end
            local c = player.Character
            if not c then return end
            local h = c:FindFirstChildOfClass("Humanoid")
            if not h then return end
            if h.Health > 0 then
                h.Health = math.max(0.1, math.min(h.Health, 0.1))
            end
        end)
    end

    local function StopFakeDeath()
        fakeDeathEnabled = false
        if fakeDeathConnection then fakeDeathConnection:Disconnect() end
        fakeDeathConnection = nil
        local char = player.Character
        if char then
            local humanoid = char:FindFirstChildOfClass("Humanoid")
            if humanoid and fakeDeathHealthStore then
                humanoid.Health = fakeDeathHealthStore
            end
        end
        fakeDeathHealthStore = nil
    end

    FD_Toggle.MouseButton1Click:Connect(function()
        if fakeDeathEnabled then
            StopFakeDeath()
            TweenService:Create(FD_Toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(50, 50, 66)}):Play()
            TweenService:Create(FD_Circle, TweenInfo.new(0.2), {Position = UDim2.new(0, 2, 0.5, -5)}):Play()
        else
            StartFakeDeath()
            TweenService:Create(FD_Toggle, TweenInfo.new(0.2), {BackgroundColor3 = Color3.fromRGB(80, 80, 100)}):Play()
            TweenService:Create(FD_Circle, TweenInfo.new(0.2), {Position = UDim2.new(1, -12, 0.5, -5)}):Play()
        end
    end)
end

-- COLLAPSE
local isCollapsed = false
local function ToggleCollapse()
    isCollapsed = not isCollapsed
    MinimizeBtn.Text = isCollapsed and "+" or "—"
    TweenService:Create(Main, TweenInfo.new(0.4, Enum.EasingStyle.Quart, Enum.EasingDirection.Out), {
        Size = UDim2.new(0, 460, 0, isCollapsed and 30 or 260)
    }):Play()
end
MinimizeBtn.MouseButton1Click:Connect(ToggleCollapse)

-- OTHER
local OtherContent = sectionContents["Other"]
if OtherContent then
    local OL = OtherContent:FindFirstChildOfClass("TextLabel"); if OL then OL.Text = "" end

    -- FPS UNLOCKER
    local FPSFrame = makeFrame(OtherContent, 44)
    makeLabel(FPSFrame, "Unlock FPS", true)

    local FPSToggle = makeToggle(FPSFrame, -34)
    local FPSInput = Instance.new("TextBox")
    FPSInput.Size = UDim2.new(1, -50, 0, 18)
    FPSInput.Position = UDim2.new(0, 6, 0, 22)
    FPSInput.BackgroundColor3 = Color3.fromRGB(26, 26, 34)
    FPSInput.BorderSizePixel = 0
    FPSInput.PlaceholderText = "FPS limit"
    FPSInput.Text = "240"
    FPSInput.TextColor3 = Color3.fromRGB(230, 230, 240)
    FPSInput.PlaceholderColor3 = Color3.fromRGB(120, 120, 130)
    FPSInput.Font = Enum.Font.Gotham
    FPSInput.TextSize = 10
    FPSInput.ClearTextOnFocus = false
    FPSInput.ZIndex = 4
    FPSInput.Parent = FPSFrame
    Instance.new("UICorner", FPSInput).CornerRadius = UDim.new(0, 4)
    local FPSPad = Instance.new("UIPadding", FPSInput); FPSPad.PaddingLeft = UDim.new(0, 6)

    local FPSConnection = nil
    FPSToggle.MouseButton1Click:Connect(function()
        if FPSConnection then
            FPSConnection:Disconnect()
            FPSConnection = nil
            if setfpscap then pcall(setfpscap, 60) end
        else
            if setfpscap then
                FPSConnection = RunService.RenderStepped:Connect(function()
                    local fps = tonumber(FPSInput.Text)
                    if fps and fps > 0 then
                        pcall(setfpscap, fps)
                    end
                end)
            end
        end
    end)

    -- SERVER HOP
    local ServerHopFrame = makeFrame(OtherContent, 24, 48)
    local SHLabel = Instance.new("TextLabel")
    SHLabel.Size = UDim2.new(1, -40, 1, 0)
    SHLabel.Position = UDim2.new(0, 6, 0, 0)
    SHLabel.BackgroundTransparency = 1
    SHLabel.Text = "Server Hop (Low Players)"
    SHLabel.TextColor3 = Color3.fromRGB(230, 230, 240)
    SHLabel.TextXAlignment = Enum.TextXAlignment.Left
    SHLabel.Font = Enum.Font.Gotham
    SHLabel.TextSize = 11
    SHLabel.ZIndex = 4
    SHLabel.Parent = ServerHopFrame

    local SHBtn = Instance.new("TextButton")
    SHBtn.Size = UDim2.new(0, 28, 0, 14)
    SHBtn.Position = UDim2.new(1, -34, 0.5, -7)
    SHBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 66)
    SHBtn.BorderSizePixel = 0
    SHBtn.Text = ">"
    SHBtn.TextColor3 = Color3.fromRGB(230, 230, 240)
    SHBtn.Font = Enum.Font.GothamBold
    SHBtn.TextSize = 12
    SHBtn.ZIndex = 4
    SHBtn.Parent = ServerHopFrame
    Instance.new("UICorner", SHBtn).CornerRadius = UDim.new(0, 7)

    SHBtn.MouseButton1Click:Connect(function()
        SHBtn.Text = "..."
        local success, err = pcall(function()
            local placeId = game.PlaceId
            local cursor = ""
            local bestServer = nil
            local lowestPlayers = math.huge

            for i = 1, 3 do
                local url = "https://games.roblox.com/v1/games/" .. placeId .. "/servers/Public?sortOrder=Asc&limit=100"
                if cursor ~= "" then
                    url = url .. "&cursor=" .. cursor
                end

                local response = HttpService:JSONDecode(game:HttpGet(url))
                if response and response.data then
                    for _, server in ipairs(response.data) do
                        if server.playing < lowestPlayers and server.id ~= game.JobId then
                            lowestPlayers = server.playing
                            bestServer = server.id
                            if lowestPlayers <= 1 then break end
                        end
                    end
                    cursor = response.nextPageCursor or ""
                    if cursor == "" or lowestPlayers <= 1 then break end
                end
            end

            if bestServer then
                TeleportService:TeleportToPlaceInstance(placeId, bestServer, player)
            else
                SHBtn.Text = "Err"
                task.wait(1)
                SHBtn.Text = ">"
            end
        end)
        if not success then
            SHBtn.Text = "Err"
            task.wait(1)
            SHBtn.Text = ">"
        end
    end)

    local HideFrame = makeFrame(OtherContent, 24, 80)
    local HL = Instance.new("TextLabel")
    HL.Size = UDim2.new(1, -40, 1, 0); HL.Position = UDim2.new(0, 6, 0, 0)
    HL.BackgroundTransparency = 1; HL.Text = "Скрыть меню"; HL.TextColor3 = Color3.fromRGB(230, 230, 240)
    HL.TextXAlignment = Enum.TextXAlignment.Left; HL.Font = Enum.Font.Gotham; HL.TextSize = 11
    HL.ZIndex = 4; HL.Parent = HideFrame
    local HideBtn = Instance.new("TextButton")
    HideBtn.Size = UDim2.new(0, 28, 0, 14); HideBtn.Position = UDim2.new(1, -34, 0.5, -7)
    HideBtn.BackgroundColor3 = Color3.fromRGB(50, 50, 66); HideBtn.BorderSizePixel = 0
    HideBtn.Text = ">"; HideBtn.TextColor3 = Color3.fromRGB(230, 230, 240)
    HideBtn.Font = Enum.Font.GothamBold; HideBtn.TextSize = 12; HideBtn.ZIndex = 4
    HideBtn.Parent = HideFrame
    Instance.new("UICorner", HideBtn).CornerRadius = UDim.new(0, 7)
    HideBtn.MouseButton1Click:Connect(ToggleCollapse)
end
