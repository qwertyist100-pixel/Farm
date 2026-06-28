local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

local Settings = {
    AutoFarm = false,
    Speed = false,
    AutoRebirth = false,
}

local farmConn, speedConn

-- Ищем RemoteEvent колец и вызываем напрямую
local function startAutoFarm()
    task.spawn(function()
        while Settings.AutoFarm do
            pcall(function()
                -- Способ 1: вызов через RemoteEvent
                for _, remote in ipairs(game:GetDescendants()) do
                    if not Settings.AutoFarm then break end
                    if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
                        local n = remote.Name:lower()
                        if n:find("collect") or n:find("ring") or n:find("step") or n:find("touch") then
                            pcall(function()
                                if remote:IsA("RemoteEvent") then
                                    remote:FireServer()
                                elseif remote:IsA("RemoteFunction") then
                                    remote:InvokeServer()
                                end
                            end)
                        end
                    end
                end

                -- Способ 2: симуляция касания через touched
                local char = LocalPlayer.Character
                local hrp = char and char:FindFirstChild("HumanoidRootPart")
                if hrp then
                    for _, obj in ipairs(workspace:GetDescendants()) do
                        if not Settings.AutoFarm then break end
                        if obj:IsA("BasePart") then
                            local name = obj.Name:lower()
                            if name:find("ring") or name:find("step") or name:find("hoop") or name:find("collect") then
                                pcall(function()
                                    hrp.CFrame = CFrame.new(obj.Position + Vector3.new(0, 3, 0))
                                end)
                                task.wait(0.08)
                            end
                        end
                    end
                end
            end)
            task.wait(0.1)
        end
    end)
end

local function stopAutoFarm()
    Settings.AutoFarm = false
end

local function startSpeed()
    local function apply(char)
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 200 end
    end
    if LocalPlayer.Character then apply(LocalPlayer.Character) end
    speedConn = LocalPlayer.CharacterAdded:Connect(function(c)
        if Settings.Speed then apply(c) end
    end)
end

local function stopSpeed()
    if speedConn then speedConn:Disconnect() speedConn = nil end
    local char = LocalPlayer.Character
    if char then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.WalkSpeed = 16 end
    end
end

-- GUI
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "SpeedMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer.PlayerGui

local ShowBtn = Instance.new("TextButton")
ShowBtn.Size = UDim2.new(0, 110, 0, 36)
ShowBtn.Position = UDim2.new(0, 8, 0, 8)
ShowBtn.BackgroundColor3 = Color3.fromRGB(255, 140, 0)
ShowBtn.BackgroundTransparency = 0.1
ShowBtn.Text = "⚡ MENU"
ShowBtn.TextColor3 = Color3.new(1,1,1)
ShowBtn.TextScaled = true
ShowBtn.Font = Enum.Font.GothamBold
ShowBtn.ZIndex = 999
ShowBtn.Parent = ScreenGui
Instance.new("UICorner", ShowBtn).CornerRadius = UDim.new(0, 8)

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0.28, 0, 0.75, 0)
Main.Position = UDim2.new(0.01, 0, 0.10, 0)
Main.BackgroundColor3 = Color3.fromRGB(8, 5, 2)
Main.BackgroundTransparency = 0.15
Main.BorderSizePixel = 0
Main.Active = true
Main.Draggable = true
Main.ZIndex = 10
Main.ClipsDescendants = true
Main.Parent = ScreenGui
Instance.new("UICorner", Main).CornerRadius = UDim.new(0, 16)

local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(160, 70, 0)),
    ColorSequenceKeypoint.new(0.45, Color3.fromRGB(8, 5, 2)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 40, 0)),
})
grad.Rotation = 145
grad.Parent = Main

local stroke = Instance.new("UIStroke")
stroke.Color = Color3.fromRGB(255, 190, 0)
stroke.Thickness = 2
stroke.Transparency = 0.15
stroke.Parent = Main

local Header = Instance.new("Frame")
Header.Size = UDim2.new(1, 0, 0.10, 0)
Header.BackgroundColor3 = Color3.fromRGB(180, 90, 0)
Header.BackgroundTransparency = 0.15
Header.BorderSizePixel = 0
Header.ZIndex = 11
Header.Parent = Main
Instance.new("UICorner", Header).CornerRadius = UDim.new(0, 16)

local TitleLbl = Instance.new("TextLabel")
TitleLbl.Size = UDim2.new(1, 0, 1, 0)
TitleLbl.BackgroundTransparency = 1
TitleLbl.Text = "⚡ LEGEND OF SPEED"
TitleLbl.TextColor3 = Color3.fromRGB(255, 240, 180)
TitleLbl.TextScaled = true
TitleLbl.Font = Enum.Font.GothamBold
TitleLbl.ZIndex = 12
TitleLbl.Parent = Header

local Stickers = Instance.new("TextLabel")
Stickers.Size = UDim2.new(1, 0, 0.05, 0)
Stickers.Position = UDim2.new(0, 0, 0.11, 0)
Stickers.BackgroundTransparency = 1
Stickers.Text = "🏃 💨 🔥 💰 ⭐ 🏆 💫"
Stickers.TextColor3 = Color3.fromRGB(255, 200, 50)
Stickers.TextScaled = true
Stickers.Font = Enum.Font.Gotham
Stickers.ZIndex = 11
Stickers.Parent = Main

local Div = Instance.new("Frame")
Div.Size = UDim2.new(0.88, 0, 0, 2)
Div.Position = UDim2.new(0.06, 0, 0.17, 0)
Div.BackgroundColor3 = Color3.fromRGB(255, 160, 0)
Div.BackgroundTransparency = 0.25
Div.BorderSizePixel = 0
Div.ZIndex = 11
Div.Parent = Main

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Size = UDim2.new(0.90, 0, 0.72, 0)
ScrollFrame.Position = UDim2.new(0.05, 0, 0.19, 0)
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.BorderSizePixel = 0
ScrollFrame.ScrollBarThickness = 3
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(255, 160, 0)
ScrollFrame.ZIndex = 11
ScrollFrame.Parent = Main

local List = Instance.new("UIListLayout")
List.Padding = UDim.new(0, 8)
List.Parent = ScrollFrame

List:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, List.AbsoluteContentSize.Y + 10)
end)

local StatusLbl

local function MakeToggle(icon, label, key, onToggle)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 0, 52)
    btn.BackgroundColor3 = Color3.fromRGB(50, 25, 0)
    btn.BackgroundTransparency = 0.25
    btn.BorderSizePixel = 0
    btn.Font = Enum.Font.GothamBold
    btn.TextScaled = true
    btn.ZIndex = 12
    btn.Parent = ScrollFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 10)

    local bs = Instance.new("UIStroke")
    bs.Color = Color3.fromRGB(200, 110, 0)
    bs.Thickness = 1.5
    bs.Parent = btn

    local dot = Instance.new("Frame")
    dot.Size = UDim2.new(0, 12, 0, 12)
    dot.Position = UDim2.new(0.88, 0, 0.5, -6)
    dot.BackgroundColor3 = Color3.fromRGB(255, 55, 55)
    dot.BorderSizePixel = 0
    dot.ZIndex = 13
    dot.Parent = btn
    Instance.new("UICorner", dot).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local on = Settings[key]
        btn.Text = icon .. "  " .. label .. (on and "  ✓" or "")
        btn.TextColor3 = on and Color3.fromRGB(255, 230, 120) or Color3.fromRGB(210, 175, 110)
        btn.BackgroundColor3 = on and Color3.fromRGB(70, 45, 0) or Color3.fromRGB(50, 25, 0)
        dot.BackgroundColor3 = on and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(255, 55, 55)
        bs.Color = on and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(200, 110, 0)
    end

    refresh()
    btn.MouseButton1Click:Connect(function()
        Settings[key] = not Settings[key]
        refresh()
        if onToggle then onToggle(Settings[key]) end
    end)
end

MakeToggle("💰", "Авто Фарм", "AutoFarm", function(on)
    if on then startAutoFarm() end
    StatusLbl.Text = on and "💰 Фарм идёт..." or "⚡ Готов"
    StatusLbl.TextColor3 = on and Color3.fromRGB(255, 200, 0) or Color3.fromRGB(200, 160, 80)
end)

MakeToggle("💨", "Speed x12", "Speed", function(on)
    if on then startSpeed() else stopSpeed() end
    StatusLbl.Text = on and "💨 Speed x12" or "⚡ Готов"
end)

MakeToggle("🔁", "Авто Rebirth", "AutoRebirth", function(on)
    StatusLbl.Text = on and "🔁 Rebirth авто" or "⚡ Готов"
    if on then
        task.spawn(function()
            while Settings.AutoRebirth do
                pcall(function()
                    for _, gui in ipairs(LocalPlayer.PlayerGui:GetDescendants()) do
                        if gui:IsA("TextButton") then
                            local t = gui.Text:lower()
                            if t:find("rebirth") or t:find("reborn") then
                                gui.MouseButton1Click:Fire()
                            end
                        end
                    end
                end)
                task.wait(0.8)
            end
        end)
    end
end)

local StatusFrame = Instance.new("Frame")
StatusFrame.Size = UDim2.new(0.90, 0, 0.07, 0)
StatusFrame.Position = UDim2.new(0.05, 0, 0.92, 0)
StatusFrame.BackgroundColor3 = Color3.fromRGB(25, 12, 0)
StatusFrame.BackgroundTransparency = 0.25
StatusFrame.BorderSizePixel = 0
StatusFrame.ZIndex = 11
StatusFrame.Parent = Main
Instance.new("UICorner", StatusFrame).CornerRadius = UDim.new(0, 8)

StatusLbl = Instance.new("TextLabel")
StatusLbl.Size = UDim2.new(1, 0, 1, 0)
StatusLbl.BackgroundTransparency = 1
StatusLbl.Text = "⚡ Готов"
StatusLbl.TextColor3 = Color3.fromRGB(255, 180, 50)
StatusLbl.TextScaled = true
StatusLbl.Font = Enum.Font.Gotham
StatusLbl.ZIndex = 12
StatusLbl.Parent = StatusFrame

local menuVisible = true
ShowBtn.MouseButton1Click:Connect(function()
    menuVisible = not menuVisible
    Main.Visible = menuVisible
    ShowBtn.Text = menuVisible and "✖ HIDE" or "⚡ MENU"
    ShowBtn.BackgroundColor3 = menuVisible
        and Color3.fromRGB(255, 140, 0)
        or Color3.fromRGB(150, 70, 0)
end)

LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.5)
    if Settings.Speed then startSpeed() end
    if Settings.AutoFarm then startAutoFarm() end
end)
