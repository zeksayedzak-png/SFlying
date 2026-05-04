--[[
    SPEED FLY - FIXED VERSION
    ✅ إصلاح حفظ الموقع
    ✅ إصلاح زر الطيران
    ✅ تحسين نظام الـ Anti-Disappear
]]--

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local player = Players.LocalPlayer

local savedPosition = nil
local flySpeed = 5 -- زيادة السرعة الافتراضية لتكون أوضح
local isEnabled = false 
local isFlying = false 

-- ==================== دالة الحصول على الشخصية ====================
local function getChar()
    return player.Character or player.CharacterAdded:Wait()
end

local function getRoot()
    local char = getChar()
    return char:WaitForChild("HumanoidRootPart")
end

-- ==================== نظام الطيران المطور ====================
local function flyToPosition(targetPosition)
    if isFlying or not targetPosition then return end
    
    local char = getChar()
    local root = getRoot()
    local hum = char:FindFirstChildOfClass("Humanoid")
    
    if not root or not hum then return end
    
    isFlying = true
    
    -- إنشاء قوة دفع مستقرة
    local bv = Instance.new("BodyVelocity")
    bv.MaxForce = Vector3.new(1e6, 1e6, 1e6)
    bv.Velocity = Vector3.new(0, 0, 0)
    bv.Parent = root
    
    -- تجميد الجاذبية للشخصية فقط
    local bg = Instance.new("BodyGyro")
    bg.MaxTorque = Vector3.new(1e6, 1e6, 1e6)
    bg.CFrame = root.CFrame
    bg.Parent = root

    while isFlying and (root.Position - targetPosition).Magnitude > 2 do
        if not char.Parent or hum.Health <= 0 then break end
        
        local direction = (targetPosition - root.Position).Unit
        bv.Velocity = direction * (flySpeed * 20) -- معادلة السرعة
        
        -- لجعل اللاعب ينظر باتجاه الهدف أثناء الطيران
        bg.CFrame = CFrame.new(root.Position, targetPosition)
        
        RunService.Heartbeat:Wait()
    end
    
    bv:Destroy()
    bg:Destroy()
    isFlying = false
    
    -- وضع اللاعب في المكان بدقة عند الوصول
    if hum.Health > 0 then
        root.CFrame = CFrame.new(targetPosition)
    end
end

-- ==================== بناء الواجهة (GUI) ====================
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "SpeedFlyFixed"
screenGui.ResetOnSpawn = false
screenGui.Parent = player:WaitForChild("PlayerGui")

local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 180, 0, 240)
mainFrame.Position = UDim2.new(0.5, -90, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
mainFrame.BorderSizePixel = 2
mainFrame.Active = true
mainFrame.Draggable = true -- تفعيل السحب الافتراضي
mainFrame.Parent = screenGui

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 10)
corner.Parent = mainFrame

local title = Instance.new("TextLabel")
title.Text = "⚡ SPEED FLY PRO"
title.Size = UDim2.new(1, 0, 0, 30)
title.TextColor3 = Color3.fromRGB(255, 255, 255)
title.BackgroundTransparency = 1
title.Font = Enum.Font.GothamBold
title.Parent = mainFrame

-- زر حفظ الموقع
local saveBtn = Instance.new("TextButton")
saveBtn.Text = "💾 حفظ الموقع"
saveBtn.Size = UDim2.new(0.9, 0, 0, 35)
saveBtn.Position = UDim2.new(0.05, 0, 0.15, 0)
saveBtn.BackgroundColor3 = Color3.fromRGB(0, 150, 255)
saveBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
saveBtn.Font = Enum.Font.GothamBold
saveBtn.Parent = mainFrame

-- زر التشغيل/الإيقاف
local toggleBtn = Instance.new("TextButton")
toggleBtn.Text = "الحالة: OFF"
toggleBtn.Size = UDim2.new(0.9, 0, 0, 35)
toggleBtn.Position = UDim2.new(0.05, 0, 0.32, 0)
toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
toggleBtn.Font = Enum.Font.GothamBold
toggleBtn.Parent = mainFrame

-- تحكم السرعة
local speedDisplay = Instance.new("TextLabel")
speedDisplay.Text = "السرعة: " .. flySpeed
speedDisplay.Size = UDim2.new(1, 0, 0, 20)
speedDisplay.Position = UDim2.new(0, 0, 0.5, 0)
speedDisplay.TextColor3 = Color3.fromRGB(200, 200, 200)
speedDisplay.BackgroundTransparency = 1
speedDisplay.Parent = mainFrame

local minusBtn = Instance.new("TextButton")
minusBtn.Text = "-"
minusBtn.Size = UDim2.new(0.2, 0, 0, 30)
minusBtn.Position = UDim2.new(0.15, 0, 0.6, 0)
minusBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
minusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
minusBtn.Parent = mainFrame

local plusBtn = Instance.new("TextButton")
plusBtn.Text = "+"
plusBtn.Size = UDim2.new(0.2, 0, 0, 30)
plusBtn.Position = UDim2.new(0.65, 0, 0.6, 0)
plusBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
plusBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
plusBtn.Parent = mainFrame

-- زر الطيران (المهم)
local flyBtn = Instance.new("TextButton")
flyBtn.Text = "🚀 انطلق الآن"
flyBtn.Size = UDim2.new(0.9, 0, 0, 40) -- تم إصلاح الحجم هنا
flyBtn.Position = UDim2.new(0.05, 0, 0.78, 0)
flyBtn.BackgroundColor3 = Color3.fromRGB(0, 200, 100)
flyBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
flyBtn.Font = Enum.Font.GothamBold
flyBtn.Visible = false -- يظهر فقط عند الحفظ والتشغيل
flyBtn.Parent = mainFrame

-- ==================== البرمجة (Logic) ====================

saveBtn.MouseButton1Click:Connect(function()
    local root = getRoot()
    if root then
        savedPosition = root.Position
        saveBtn.Text = "✅ تم الحفظ!"
        wait(1)
        saveBtn.Text = "💾 حفظ الموقع"
        if isEnabled then flyBtn.Visible = true end
    end
end)

toggleBtn.MouseButton1Click:Connect(function()
    isEnabled = not isEnabled
    if isEnabled then
        toggleBtn.Text = "الحالة: ON"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        if savedPosition then flyBtn.Visible = true end
    else
        toggleBtn.Text = "الحالة: OFF"
        toggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        flyBtn.Visible = false
        isFlying = false
    end
end)

plusBtn.MouseButton1Click:Connect(function()
    flySpeed = flySpeed + 2
    speedDisplay.Text = "السرعة: " .. flySpeed
end)

minusBtn.MouseButton1Click:Connect(function()
    if flySpeed > 1 then
        flySpeed = flySpeed - 2
        speedDisplay.Text = "السرعة: " .. flySpeed
    end
end)

flyBtn.MouseButton1Click:Connect(function()
    if isEnabled and savedPosition then
        flyToPosition(savedPosition)
    end
end)

-- حماية ضد الاختفاء عند الموت
player.CharacterAdded:Connect(function()
    wait(1)
    if not screenGui or not screenGui.Parent then
        screenGui.Parent = player.PlayerGui
    end
end)

print("✅ Speed Fly Script Fixed & Loaded!")
