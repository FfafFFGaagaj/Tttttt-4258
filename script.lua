-- GG Hub | ปุ่มลอยกดย่อรัวตามค่าความเร็ว (ลากไม่กดเอง) - ส่วนที่ 1: สร้าง UI

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local CoreGui = game:GetService("CoreGui")
local LocalPlayer = Players.LocalPlayer

pcall(function()
    if gethui and gethui():FindFirstChild("GG_GuiCrouchUI") then
        gethui().GG_GuiCrouchUI:Destroy()
    end
    if CoreGui:FindFirstChild("GG_GuiCrouchUI") then
        CoreGui.GG_GuiCrouchUI:Destroy()
    end
    if LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("GG_GuiCrouchUI") then
        LocalPlayer.PlayerGui.GG_GuiCrouchUI:Destroy()
    end
end)

local DefaultMainPos = UDim2.new(0.5, -135, 0.12, 0)
local DefaultLogoPos = UDim2.new(0.04, 0, 0.2, 0)
local DefaultFloatingPos = UDim2.new(0.76, 0, 0.56, 0)
local StartLogoSize = 52

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "GG_GuiCrouchUI"
ScreenGui.ResetOnSpawn = false
ScreenGui.IgnoreGuiInset = false
ScreenGui.DisplayOrder = 9999

local parentOk = pcall(function()
    if gethui then
        ScreenGui.Parent = gethui()
    else
        ScreenGui.Parent = CoreGui
    end
end)
if not parentOk then
    ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
end

-- ปุ่มโลโก้ GG สีเขียว (ปรับขนาดได้ 1 - 100)
local LogoButton = Instance.new("TextButton")
LogoButton.Name = "GG_LogoButton"
LogoButton.Size = UDim2.new(0, StartLogoSize, 0, StartLogoSize)
LogoButton.Position = DefaultLogoPos
LogoButton.BackgroundColor3 = Color3.fromRGB(34, 177, 76)
LogoButton.Text = "GG"
LogoButton.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoButton.Font = Enum.Font.GothamBlack
LogoButton.TextSize = math.clamp(math.floor(StartLogoSize * 0.38), 5, 38)
LogoButton.AutoButtonColor = true
LogoButton.ZIndex = 20
LogoButton.Parent = ScreenGui

local LogoCorner = Instance.new("UICorner")
LogoCorner.CornerRadius = UDim.new(0, math.max(1, math.floor(StartLogoSize * 0.23)))
LogoCorner.Parent = LogoButton

local LogoStroke = Instance.new("UIStroke")
LogoStroke.Color = Color3.fromRGB(20, 110, 45)
LogoStroke.Thickness = 2
LogoStroke.Parent = LogoButton

-- ปุ่มลอยกดย่อ (ลากย้ายได้ไม่กดเอง + กดตรงๆ เพื่อเปิด/ปิดย่อรัวตามค่าความเร็ว)
local FloatingCrouchBtn = Instance.new("TextButton")
FloatingCrouchBtn.Name = "GG_FloatingCrouchBtn"
FloatingCrouchBtn.Size = UDim2.new(0, 64, 0, 64)
FloatingCrouchBtn.Position = DefaultFloatingPos
FloatingCrouchBtn.BackgroundColor3 = Color3.fromRGB(45, 50, 48)
FloatingCrouchBtn.BackgroundTransparency = 0.1
FloatingCrouchBtn.Text = "ย่อ\nOFF"
FloatingCrouchBtn.TextColor3 = Color3.fromRGB(225, 235, 230)
FloatingCrouchBtn.Font = Enum.Font.GothamBlack
FloatingCrouchBtn.TextSize = 14
FloatingCrouchBtn.AutoButtonColor = true
FloatingCrouchBtn.Visible = false
FloatingCrouchBtn.ZIndex = 22
FloatingCrouchBtn.Parent = ScreenGui

local FloatCorner = Instance.new("UICorner")
FloatCorner.CornerRadius = UDim.new(1, 0)
FloatCorner.Parent = FloatingCrouchBtn

local FloatStroke = Instance.new("UIStroke")
FloatStroke.Color = Color3.fromRGB(34, 177, 76)
FloatStroke.Thickness = 2
FloatStroke.Parent = FloatingCrouchBtn

-- หน้าต่างหลัก
local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Size = UDim2.new(0, 270, 0, 326)
MainFrame.Position = DefaultMainPos
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 30, 28)
MainFrame.BorderSizePixel = 0
MainFrame.Visible = true
MainFrame.ZIndex = 10
MainFrame.Parent = ScreenGui

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(0, 12)
MainCorner.Parent = MainFrame

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(34, 177, 76)
MainStroke.Thickness = 2
MainStroke.Parent = MainFrame

-- แถบหัวข้อ + ปุ่มปิด [X]
local Header = Instance.new("Frame")
Header.Name = "Header"
Header.Size = UDim2.new(1, 0, 0, 36)
Header.BackgroundColor3 = Color3.fromRGB(34, 177, 76)
Header.BorderSizePixel = 0
Header.ZIndex = 11
Header.Parent = MainFrame

local HeaderCorner = Instance.new("UICorner")
HeaderCorner.CornerRadius = UDim.new(0, 12)
HeaderCorner.Parent = Header

local HeaderCover = Instance.new("Frame")
HeaderCover.Size = UDim2.new(1, 0, 0, 10)
HeaderCover.Position = UDim2.new(0, 0, 1, -10)
HeaderCover.BackgroundColor3 = Color3.fromRGB(34, 177, 76)
HeaderCover.BorderSizePixel = 0
HeaderCover.ZIndex = 11
HeaderCover.Parent = Header

local TitleLabel = Instance.new("TextLabel")
TitleLabel.Size = UDim2.new(1, -50, 1, 0)
TitleLabel.Position = UDim2.new(0, 12, 0, 0)
TitleLabel.BackgroundTransparency = 1
TitleLabel.Text = "GG HUB | กดย่อ + ปุ่มลอย"
TitleLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
TitleLabel.Font = Enum.Font.GothamBold
TitleLabel.TextSize = 12
TitleLabel.TextXAlignment = Enum.TextXAlignment.Left
TitleLabel.ZIndex = 12
TitleLabel.Parent = Header

local CloseButton = Instance.new("TextButton")
CloseButton.Name = "CloseButton"
CloseButton.Size = UDim2.new(0, 30, 0, 26)
CloseButton.Position = UDim2.new(1, -36, 0, 5)
CloseButton.BackgroundColor3 = Color3.fromRGB(20, 110, 45)
CloseButton.Text = "X"
CloseButton.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseButton.Font = Enum.Font.GothamBlack
CloseButton.TextSize = 13
CloseButton.ZIndex = 15
CloseButton.Parent = Header

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(0, 6)
CloseCorner.Parent = CloseButton

local DragHandle = Instance.new("TextButton")
DragHandle.Name = "DragHandle"
DragHandle.Size = UDim2.new(1, -44, 1, 0)
DragHandle.BackgroundTransparency = 1
DragHandle.Text = ""
DragHandle.AutoButtonColor = false
DragHandle.ZIndex = 13
DragHandle.Parent = Header

-- ปุ่มเปิด/ปิด กดย่อรัว
local ToggleButton = Instance.new("TextButton")
ToggleButton.Name = "GuiCrouchToggle"
ToggleButton.Size = UDim2.new(0.9, 0, 0, 36)
ToggleButton.Position = UDim2.new(0.05, 0, 0, 42)
ToggleButton.BackgroundColor3 = Color3.fromRGB(45, 50, 48)
ToggleButton.Text = "กดย่อรัว: ปิด [OFF]"
ToggleButton.TextColor3 = Color3.fromRGB(220, 220, 220)
ToggleButton.Font = Enum.Font.GothamBold
ToggleButton.TextSize = 12
ToggleButton.ZIndex = 12
ToggleButton.Parent = MainFrame

local ToggleCorner = Instance.new("UICorner")
ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleButton

-- ปุ่มเปิด/ปิด แสดงปุ่มลอยกดย่อ
local FloatToggleButton = Instance.new("TextButton")
FloatToggleButton.Name = "FloatToggleButton"
FloatToggleButton.Size = UDim2.new(0.9, 0, 0, 34)
FloatToggleButton.Position = UDim2.new(0.05, 0, 0, 84)
FloatToggleButton.BackgroundColor3 = Color3.fromRGB(32, 70, 48)
FloatToggleButton.Text = "ปุ่มลอยกดย่อ: ซ่อน [OFF]"
FloatToggleButton.TextColor3 = Color3.fromRGB(190, 255, 210)
FloatToggleButton.Font = Enum.Font.GothamBold
FloatToggleButton.TextSize = 12
FloatToggleButton.ZIndex = 12
FloatToggleButton.Parent = MainFrame

local FloatBtnCorner = Instance.new("UICorner")
FloatBtnCorner.CornerRadius = UDim.new(0, 8)
FloatBtnCorner.Parent = FloatToggleButton

-- ช่องปรับความเร็ว 1 - 500
local SpeedLabel = Instance.new("TextLabel")
SpeedLabel.Name = "SpeedLabel"
SpeedLabel.Size = UDim2.new(0.9, 0, 0, 18)
SpeedLabel.Position = UDim2.new(0.05, 0, 0, 124)
SpeedLabel.BackgroundTransparency = 1
SpeedLabel.Text = "ความเร็วกดย่อ: 20 (1 - 500)"
SpeedLabel.TextColor3 = Color3.fromRGB(180, 255, 200)
SpeedLabel.Font = Enum.Font.GothamSemibold
SpeedLabel.TextSize = 11
SpeedLabel.TextXAlignment = Enum.TextXAlignment.Left
SpeedLabel.ZIndex = 12
SpeedLabel.Parent = MainFrame

local SpeedInput = Instance.new("TextBox")
SpeedInput.Name = "SpeedInput"
SpeedInput.Size = UDim2.new(0.9, 0, 0, 32)
SpeedInput.Position = UDim2.new(0.05, 0, 0, 144)
SpeedInput.BackgroundColor3 = Color3.fromRGB(38, 44, 41)
SpeedInput.PlaceholderText = "ใส่ความเร็ว 1 - 500..."
SpeedInput.Text = "20"
SpeedInput.TextColor3 = Color3.fromRGB(255, 255, 255)
SpeedInput.Font = Enum.Font.GothamBold
SpeedInput.TextSize = 13
SpeedInput.ClearTextOnFocus = false
SpeedInput.ZIndex = 12
SpeedInput.Parent = MainFrame

local InputCorner = Instance.new("UICorner")
InputCorner.CornerRadius = UDim.new(0, 8)
InputCorner.Parent = SpeedInput

local InputStroke = Instance.new("UIStroke")
InputStroke.Color = Color3.fromRGB(34, 177, 76)
InputStroke.Thickness = 1
InputStroke.Parent = SpeedInput

-- ช่องปรับขนาดโลโก้ GG 1 - 100
local LogoSizeLabel = Instance.new("TextLabel")
LogoSizeLabel.Name = "LogoSizeLabel"
LogoSizeLabel.Size = UDim2.new(0.9, 0, 0, 18)
LogoSizeLabel.Position = UDim2.new(0.05, 0, 0, 182)
LogoSizeLabel.BackgroundTransparency = 1
LogoSizeLabel.Text = "ขนาดโลโก้ GG: " .. tostring(StartLogoSize) .. " (1 - 100)"
LogoSizeLabel.TextColor3 = Color3.fromRGB(180, 255, 200)
LogoSizeLabel.Font = Enum.Font.GothamSemibold
LogoSizeLabel.TextSize = 11
LogoSizeLabel.TextXAlignment = Enum.TextXAlignment.Left
LogoSizeLabel.ZIndex = 12
LogoSizeLabel.Parent = MainFrame

local LogoSizeInput = Instance.new("TextBox")
LogoSizeInput.Name = "LogoSizeInput"
LogoSizeInput.Size = UDim2.new(0.9, 0, 0, 32)
LogoSizeInput.Position = UDim2.new(0.05, 0, 0, 202)
LogoSizeInput.BackgroundColor3 = Color3.fromRGB(38, 44, 41)
LogoSizeInput.PlaceholderText = "ใส่ขนาดโลโก้ 1 - 100..."
LogoSizeInput.Text = tostring(StartLogoSize)
LogoSizeInput.TextColor3 = Color3.fromRGB(255, 255, 255)
LogoSizeInput.Font = Enum.Font.GothamBold
LogoSizeInput.TextSize = 13
LogoSizeInput.ClearTextOnFocus = false
LogoSizeInput.ZIndex = 12
LogoSizeInput.Parent = MainFrame

local LogoSizeCorner = Instance.new("UICorner")
LogoSizeCorner.CornerRadius = UDim.new(0, 8)
LogoSizeCorner.Parent = LogoSizeInput

local LogoSizeStroke = Instance.new("UIStroke")
LogoSizeStroke.Color = Color3.fromRGB(34, 177, 76)
LogoSizeStroke.Thickness = 1
LogoSizeStroke.Parent = LogoSizeInput

-- ปุ่มสแกนหาปุ่มย่อ + สถานะ
local ScanButton = Instance.new("TextButton")
ScanButton.Name = "ScanButton"
ScanButton.Size = UDim2.new(0.9, 0, 0, 30)
ScanButton.Position = UDim2.new(0.05, 0, 0, 242)
ScanButton.BackgroundColor3 = Color3.fromRGB(32, 70, 48)
ScanButton.Text = "สแกนหาปุ่มย่อในเกม"
ScanButton.TextColor3 = Color3.fromRGB(190, 255, 210)
ScanButton.Font = Enum.Font.GothamBold
ScanButton.TextSize = 11
ScanButton.ZIndex = 12
ScanButton.Parent = MainFrame

local ScanCorner = Instance.new("UICorner")
ScanCorner.CornerRadius = UDim.new(0, 8)
ScanCorner.Parent = ScanButton

local StatusLabel = Instance.new("TextLabel")
StatusLabel.Name = "StatusLabel"
StatusLabel.Size = UDim2.new(0.9, 0, 0, 28)
StatusLabel.Position = UDim2.new(0.05, 0, 0, 278)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "ปุ่มที่เจอ: ยังไม่ได้สแกน"
StatusLabel.TextColor3 = Color3.fromRGB(165, 185, 175)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextWrapped = true
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.ZIndex = 12
StatusLabel.Parent = MainFrame

_G.GG_GuiCrouch = {
    ScreenGui = ScreenGui,
    MainFrame = MainFrame,
    LogoButton = LogoButton,
    LogoCorner = LogoCorner,
    FloatingCrouchBtn = FloatingCrouchBtn,
    DragHandle = DragHandle,
    CloseButton = CloseButton,
    ToggleButton = ToggleButton,
    FloatToggleButton = FloatToggleButton,
    SpeedLabel = SpeedLabel,
    SpeedInput = SpeedInput,
    LogoSizeLabel = LogoSizeLabel,
    LogoSizeInput = LogoSizeInput,
    ScanButton = ScanButton,
    StatusLabel = StatusLabel,
    DefaultMainPos = DefaultMainPos,
    DefaultLogoPos = DefaultLogoPos,
    DefaultFloatingPos = DefaultFloatingPos,
    Enabled = false,
    FloatingVisible = false,
    Speed = 20,
    MinSpeed = 1,
    MaxSpeed = 500,
    LogoSize = StartLogoSize,
    MinLogoSize = 1,
    MaxLogoSize = 100
}
-- GG Hub | ปุ่มลอยกดย่อรัวตามค่าความเร็ว (ลากไม่กดเอง) - ส่วนที่ 2: ระบบควบคุม

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Ref = _G.GG_GuiCrouch

if not Ref or not Ref.MainFrame then
    warn("กรุณารันส่วนที่ 1 ก่อนครับ")
    return
end

local function AttachCleanDrag(handleGui, moveTargetGui, onTapCallback)
    local activeInput = nil
    local startInputPos = nil
    local startGuiPos = nil
    local wasDragged = false

    handleGui.InputBegan:Connect(function(input)
        if activeInput then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeInput = input
            startInputPos = Vector2.new(input.Position.X, input.Position.Y)
            startGuiPos = moveTargetGui.Position
            wasDragged = false
        end
    end)

    UserInputService.InputChanged:Connect(function(input)
        if input ~= activeInput then return end
        if input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch then
            local cur = Vector2.new(input.Position.X, input.Position.Y)
            local delta = cur - startInputPos
            if delta.Magnitude > 12 then
                wasDragged = true
            end
            if wasDragged then
                moveTargetGui.Position = UDim2.new(
                    startGuiPos.X.Scale,
                    startGuiPos.X.Offset + delta.X,
                    startGuiPos.Y.Scale,
                    startGuiPos.Y.Offset + delta.Y
                )
            end
        end
    end)

    local function FinishInput(input)
        if input == activeInput then
            local finishedAsTap = not wasDragged
            activeInput = nil
            startInputPos = nil
            startGuiPos = nil
            if finishedAsTap and onTapCallback then
                onTapCallback()
            end
            wasDragged = false
        end
    end

    handleGui.InputEnded:Connect(FinishInput)
    UserInputService.InputEnded:Connect(FinishInput)
end

local function RefreshCrouchVisuals()
    if Ref.Enabled then
        Ref.ToggleButton.Text = "กดย่อรัว: เปิด [ON]"
        Ref.ToggleButton.BackgroundColor3 = Color3.fromRGB(34, 177, 76)
        Ref.ToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)

        Ref.FloatingCrouchBtn.Text = "ย่อ\nON"
        Ref.FloatingCrouchBtn.BackgroundColor3 = Color3.fromRGB(34, 177, 76)
        Ref.FloatingCrouchBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        Ref.ToggleButton.Text = "กดย่อรัว: ปิด [OFF]"
        Ref.ToggleButton.BackgroundColor3 = Color3.fromRGB(45, 50, 48)
        Ref.ToggleButton.TextColor3 = Color3.fromRGB(220, 220, 220)

        Ref.FloatingCrouchBtn.Text = "ย่อ\nOFF"
        Ref.FloatingCrouchBtn.BackgroundColor3 = Color3.fromRGB(45, 50, 48)
        Ref.FloatingCrouchBtn.TextColor3 = Color3.fromRGB(225, 235, 230)
    end
end

-- ลากแถบหัวข้อหน้าต่าง
AttachCleanDrag(Ref.DragHandle, Ref.MainFrame, nil)

-- ลากโลโก้ GG หรือแตะตรงๆ เพื่อเปิด/ปิดหน้าต่าง
AttachCleanDrag(Ref.LogoButton, Ref.LogoButton, function()
    Ref.MainFrame.Visible = not Ref.MainFrame.Visible
end)

Ref.CloseButton.MouseButton1Click:Connect(function()
    Ref.MainFrame.Visible = false
end)

local FoundButtons = {}
local Keywords = {"crouch", "slide", "duck", "prone", "low"}

local function ScanCrouchButtons()
    FoundButtons = {}
    local playerGui = LocalPlayer:FindFirstChild("PlayerGui")
    if not playerGui then return FoundButtons end

    for _, obj in ipairs(playerGui:GetDescendants()) do
        if obj:IsA("ImageButton") or obj:IsA("TextButton") then
            local fullText = string.lower(obj.Name .. " " .. (obj:IsA("TextButton") and obj.Text or ""))
            for _, kw in ipairs(Keywords) do
                if string.find(fullText, kw) then
                    table.insert(FoundButtons, obj)
                    break
                end
            end
        end
    end

    if #FoundButtons == 0 then
        local cam = workspace.CurrentCamera
        local vp = cam and cam.ViewportSize or Vector2.new(1280, 720)
        for _, obj in ipairs(playerGui:GetDescendants()) do
            if (obj:IsA("ImageButton") or obj:IsA("TextButton")) and obj.Visible then
                local pos = obj.AbsolutePosition
                local size = obj.AbsoluteSize
                local cx = pos.X + (size.X * 0.5)
                local cy = pos.Y + (size.Y * 0.5)
                if cx > vp.X * 0.55 and cy > vp.Y * 0.65 and size.X >= 32 and size.Y >= 32 then
                    table.insert(FoundButtons, obj)
                end
            end
        end
    end

    return FoundButtons
end

local function TriggerGuiButtons()
    if #FoundButtons == 0 then
        ScanCrouchButtons()
    end

    for _, btn in ipairs(FoundButtons) do
        if btn and btn.Parent then
            pcall(function()
                if firesignal then
                    firesignal(btn.MouseButton1Down)
                    firesignal(btn.Activated)
                    firesignal(btn.MouseButton1Up)
                end
            end)
        end
    end
end

-- ปุ่มลอยกดย่อ: ลากย้ายได้ไม่กดเอง / กดตรงๆ เพื่อเปิดหรือปิดการย่อรัวตามค่าความเร็ว
AttachCleanDrag(Ref.FloatingCrouchBtn, Ref.FloatingCrouchBtn, function()
    Ref.Enabled = not Ref.Enabled
    RefreshCrouchVisuals()
end)

Ref.FloatToggleButton.MouseButton1Click:Connect(function()
    Ref.FloatingVisible = not Ref.FloatingVisible
    Ref.FloatingCrouchBtn.Visible = Ref.FloatingVisible
    if Ref.FloatingVisible then
        Ref.FloatToggleButton.Text = "ปุ่มลอยกดย่อ: แสดง [ON]"
        Ref.FloatToggleButton.BackgroundColor3 = Color3.fromRGB(34, 177, 76)
        Ref.FloatToggleButton.TextColor3 = Color3.fromRGB(255, 255, 255)
    else
        Ref.FloatToggleButton.Text = "ปุ่มลอยกดย่อ: ซ่อน [OFF]"
        Ref.FloatToggleButton.BackgroundColor3 = Color3.fromRGB(32, 70, 48)
        Ref.FloatToggleButton.TextColor3 = Color3.fromRGB(190, 255, 210)
    end
end)

Ref.ToggleButton.MouseButton1Click:Connect(function()
    Ref.Enabled = not Ref.Enabled
    RefreshCrouchVisuals()
end)

Ref.SpeedInput.FocusLost:Connect(function()
    local num = tonumber(Ref.SpeedInput.Text)
    if num then
        num = math.clamp(math.floor(num), Ref.MinSpeed, Ref.MaxSpeed)
        Ref.Speed = num
        Ref.SpeedInput.Text = tostring(num)
        Ref.SpeedLabel.Text = "ความเร็วกดย่อ: " .. tostring(num) .. " (1 - 500)"
    else
        Ref.SpeedInput.Text = tostring(Ref.Speed)
    end
end)

local function ApplyLogoSize(newSize)
    local clamped = math.clamp(math.floor(newSize), Ref.MinLogoSize, Ref.MaxLogoSize)
    Ref.LogoSize = clamped
    Ref.LogoButton.Size = UDim2.new(0, clamped, 0, clamped)
    Ref.LogoButton.TextSize = math.clamp(math.floor(clamped * 0.38), 5, 38)
    if Ref.LogoCorner then
        Ref.LogoCorner.CornerRadius = UDim.new(0, math.max(1, math.floor(clamped * 0.23)))
    end
    Ref.LogoSizeInput.Text = tostring(clamped)
    Ref.LogoSizeLabel.Text = "ขนาดโลโก้ GG: " .. tostring(clamped) .. " (1 - 100)"
end

Ref.LogoSizeInput.FocusLost:Connect(function()
    local num = tonumber(Ref.LogoSizeInput.Text)
    if num then
        ApplyLogoSize(num)
    else
        Ref.LogoSizeInput.Text = tostring(Ref.LogoSize)
    end
end)

Ref.ScanButton.MouseButton1Click:Connect(function()
    local list = ScanCrouchButtons()
    if #list > 0 then
        local names = {}
        for i = 1, math.min(3, #list) do
            table.insert(names, list[i].Name)
        end
        Ref.StatusLabel.Text = "เจอ " .. tostring(#list) .. " ปุ่ม: " .. table.concat(names, ", ")
    else
        Ref.StatusLabel.Text = "ไม่พบปุ่มย่อใน PlayerGui"
    end
end)

RefreshCrouchVisuals()

-- ลูปแยกอิสระ ไม่เขียนทับการเดิน วิ่ง หมุนกล้อง หรือการกระโดด
task.spawn(function()
    while Ref.ScreenGui and Ref.ScreenGui.Parent do
        if Ref.Enabled then
            TriggerGuiButtons()
            local delaySec = math.max(0.025, 1 / math.max(1, Ref.Speed))
            task.wait(delaySec)
        else
            task.wait(0.08)
        end
    end
end)
