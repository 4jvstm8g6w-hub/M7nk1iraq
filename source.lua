task.wait(0.1)
game.StarterGui:SetCore("SendNotification", {
    Title = "M7nk & Gemini";
    Text = "Version 3.0 | Fixed Edition Loaded!";
    Duration = 5;
})

-- تنظيف الواجهات القديمة
for _, v in pairs(game:GetService("CoreGui"):GetChildren()) do
    if v:IsA("ScreenGui") and v.Name == "M7nk_Gemini_UI" then
        v:Destroy()
    end
end

local player = game.Players.LocalPlayer
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")

-- إنشاء الواجهة الأساسية
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "M7nk_Gemini_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = game:GetService("CoreGui")

-- اللوحة الرئيسية
local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 360, 0, 440)
MainFrame.Position = UDim2.new(0.5, -180, 0.5, -220)
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 20, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 10)
FrameCorner.Parent = MainFrame

-- العنوان
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 45)
Title.BackgroundColor3 = Color3.fromRGB(20, 35, 65)
Title.TextColor3 = Color3.fromRGB(100, 200, 255)
Title.Text = "  M7nk & Gemini | Steal Brainrot"
Title.TextSize = 17
Title.Font = Enum.Font.SourceSansBold
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = MainFrame

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

-- زر إغلاق القائمة (X)
local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 40, 0, 45)
CloseBtn.Position = UDim2.new(1, -40, 0, 0)
CloseBtn.BackgroundTransparency = 1
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextSize = 20
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.Parent = MainFrame
CloseBtn.MouseButton1Click:Connect(function() ScreenGui:Destroy() end)

-- حاوية الأزرار (Scrolling)
local ScrollPage = Instance.new("ScrollingFrame")
ScrollPage.Size = UDim2.new(1, -20, 1, -65)
ScrollPage.Position = UDim2.new(0, 10, 0, 55)
ScrollPage.BackgroundTransparency = 1
ScrollPage.CanvasSize = UDim2.new(0, 0, 0, 850)
ScrollPage.ScrollBarThickness = 4
ScrollPage.Parent = MainFrame

local UIList = Instance.new("UIListLayout")
UIList.Parent = ScrollPage
UIList.Padding = UDim.new(0, 8)

-- دالة صناعة الأزرار التوجل
local function CreateToggle(name, default, callback)
    local state = default
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 38)
    Button.BackgroundColor3 = state and Color3.fromRGB(25, 85, 180) or Color3.fromRGB(35, 35, 35)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Text = name .. " : " .. (state and "ON" or "OFF")
    Button.TextSize = 14
    Button.Font = Enum.Font.SourceSansBold
    Button.Parent = ScrollPage
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 6)
    BtnCorner.Parent = Button
    Button.MouseButton1Click:Connect(function()
        state = not state
        Button.BackgroundColor3 = state and Color3.fromRGB(25, 85, 180) or Color3.fromRGB(35, 35, 35)
        Button.Text = name .. " : " .. (state and "ON" or "OFF")
        callback(state)
    end)
end

-- دالة صناعة الأزرار العادية
local function CreateButton(name, callback)
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1, -10, 0, 32)
    Button.BackgroundColor3 = Color3.fromRGB(45, 55, 75)
    Button.TextColor3 = Color3.fromRGB(255, 255, 255)
    Button.Text = name
    Button.TextSize = 13
    Button.Font = Enum.Font.SourceSans
    Button.Parent = ScrollPage
    local BtnCorner = Instance.new("UICorner")
    BtnCorner.CornerRadius = UDim.new(0, 5)
    BtnCorner.Parent = Button
    Button.MouseButton1Click:Connect(callback)
end

------------------------------------------------
-- 🧱 ميزة الـ Platform الذكية والمطورة في كل الاتجاهات
------------------------------------------------
local platformActive = false
local currentPlatform = nil

CreateToggle("🧱 Infinite Platform (ممشى جوي شامل)", false, function(Value)
    platformActive = Value
    if not Value and currentPlatform then
        currentPlatform:Destroy()
        currentPlatform = nil
    end
end)

-- تحديث مكان البلوكة بشكل مستمر تحت اللاعب في أي اتجاه يروح له
RunService.Heartbeat:Connect(function()
    if platformActive and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
        local root = player.Character.HumanoidRootPart
        
        -- إذا لم تكن البلوكة موجودة، ننشئها بحجم كبير وآمن
        if not currentPlatform then
            currentPlatform = Instance.new("Part")
            currentPlatform.Size = Vector3.new(10, 1, 10) -- كبرنا الحجم عشان ما تطيح
            currentPlatform.Anchored = true
            currentPlatform.CanCollide = true
            currentPlatform.Material = Enum.Material.Neon
            currentPlatform.Color = Color3.fromRGB(0, 255, 150)
            currentPlatform.Transparency = 0.5
            currentPlatform.Parent = Workspace
        end
        
        -- البلوكة تتبع إحداثيات اللاعب الأفَقية والعمودية وين ما يروح ويمشي
        currentPlatform.Position = root.Position - Vector3.new(0, 3.5, 0)
    else
        if currentPlatform then
            currentPlatform:Destroy()
            currentPlatform = nil
        end
    end
end)

------------------------------------------------
-- 🤡 قسم التحكم في البراينروت الوهمي (المصلح والمحدث للماب)
------------------------------------------------
local fakeBrainrot = false
local currentSelectedBrainrot = "Random"

CreateToggle("🤪 Fake Brainrot (تشغيل التجميع الوهمي)", false, function(Value)
    fakeBrainrot = Value
    
    task.spawn(function()
        while fakeBrainrot do
            task.wait(0.1)
            pcall(function()
                -- تعديل جميع العدادات المحتملة للماب (تحديث جذري لـ Steal Brainrot)
                local leaderstats = player:FindFirstChild("leaderstats")
                if leaderstats then
                    -- البحث عن العدادات الفعلية بداخل السيرفر وتعديلها وهمياً لشاشتك
                    for _, stat in pairs(leaderstats:GetChildren()) do
                        if stat:IsA("NumberValue") or stat:IsA("IntValue") then
                            stat.Value = stat.Value + math.random(5, 25)
                        end
                    end
                end
                
                -- إظهار الـ Effects فوق الرأس للتصوير
                local char = player.Character
                if char and char:FindFirstChild("HumanoidRootPart") then
                    local p = Instance.new("Part")
                    p.Size = Vector3.new(3, 1, 3)
                    p.Position = char.HumanoidRootPart.Position + Vector3.new(math.random(-4,4), math.random(3,7), math.random(-4,4))
                    p.Anchored = true
                    p.CanCollide = false
                    p.Material = Enum.Material.Neon
                    
                    local textLabel = Instance.new("BillboardGui")
                    textLabel.Size = UDim2.new(0, 250, 0, 50)
                    textLabel.AlwaysOnTop = true
                    textLabel.Parent = p
                    
                    local txt = Instance.new("TextLabel")
                    txt.Size = UDim2.new(1, 0, 1, 0)
                    txt.BackgroundTransparency = 1
                    txt.TextSize = 16
                    txt.Font = Enum.Font.SourceSansBold
                    txt.Parent = textLabel
                    
                    if currentSelectedBrainrot == "Skibidi" then
                        p.Color = Color3.fromRGB(150, 150, 150)
                        txt.Text = "🚽 Skibidi Toilet! +500"
                        txt.TextColor3 = Color3.fromRGB(220, 220, 220)
                    elseif currentSelectedBrainrot == "Strawberry" then
                        p.Color = Color3.fromRGB(255, 50, 100)
                        txt.Text = "🍓 Strawberry Elephant! +1000"
                        txt.TextColor3 = Color3.fromRGB(255, 100, 150)
                    elseif currentSelectedBrainrot == "TungTung" then
                        p.Color = Color3.fromRGB(30, 255, 30)
                        txt.Text = "🐘 Tung Tung Sahur! +2500"
                        txt.TextColor3 = Color3.fromRGB(100, 255, 100)
                    else
                        p.Color = Color3.fromHSV(math.random(), 1, 1)
                        txt.Text = "🤪 BRAINROT COLLECTED!"
                        txt.TextColor3 = Color3.fromRGB(255, 255, 255)
                    end
                    
                    p.Parent = Workspace
                    game:GetService("TweenService"):Create(p, TweenInfo.new(0.6), {Position = p.Position + Vector3.new(0, 4, 0), Transparency = 1}):Play()
                    game:GetService("Debris"):AddItem(p, 0.6)
                end
            end)
        end
    end)
end)

local SectionTitle = Instance.new("TextLabel")
SectionTitle.Size = UDim2.new(1, -10, 0, 25)
SectionTitle.BackgroundTransparency = 1
SectionTitle.Text = "👇 اختر نوع ميم الماب الوهمي 👇"
SectionTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
SectionTitle.Font = Enum.Font.SourceSansBold
SectionTitle.TextSize = 14
SectionTitle.Parent = ScrollPage

CreateButton("🚽 تحديد: Skibidi Toilet", function() currentSelectedBrainrot = "Skibidi" end)
CreateButton("🍓 تحديد: Strawberry Elephant", function() currentSelectedBrainrot = "Strawberry" end)
CreateButton("🐘 تحديد: Tung Tung Sahur", function() currentSelectedBrainrot = "TungTung" end)
CreateButton("🤪 تحديد: عشوائي ومخلوط", function() currentSelectedBrainrot = "Random" end)

------------------------------------------------
-- باقة الجلد التلقائي والسرعة
------------------------------------------------
local autoCollect = false
CreateToggle("🔥 Auto Collect (تجميع حقيقي للمقربين)", false, function(Value)
    autoCollect = Value
    while autoCollect do
        task.wait(0.3)
        pcall(function()
            local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
            if root then
                for _, v in pairs(Workspace:GetChildren()) do
                    if v:IsA("Tool") or (v:IsA("BasePart") and v:FindFirstChild("TouchTransmitter")) then
                        v.CFrame = root.CFrame
                    end
                end
            end
        end)
    end
end)

local autoBat = false
CreateToggle("🏏 Auto Bat (ضرب تلقائي للمقربين)", false, function(Value)
    autoBat = Value
    while autoBat do
        task.wait(0.1)
        pcall(function()
            local char = player.Character
            local root = char and char:FindFirstChild("HumanoidRootPart")
            local bat = char:FindFirstChild("Bat") or player.Backpack:FindFirstChild("Bat")
            if root and bat then
                if bat.Parent == player.Backpack then bat.Parent = char end
                for _, v in pairs(game.Players:GetPlayers()) do
                    if v ~= player and v.Character and v.Character:FindFirstChild("HumanoidRootPart") then
                        if (root.Position - v.Character.HumanoidRootPart.Position).Magnitude <= 12 then
                            bat:Activate()
                        end
                    end
                end
            end
        end)
    end
end)

local infStamina = false
CreateToggle("⚡ Infinite Stamina (طاقة لانهائية)", false, function(Value)
    infStamina = Value
    RunService.Heartbeat:Connect(function()
        if infStamina and player.Character then
            local stam = player.Character:FindFirstChild("Stamina") or player:FindFirstChild("Stamina")
            if stam and stam:IsA("NumberValue") then stam.Value = 100 end
        end
    end)
end)

CreateToggle("Boost Speed (سرعة 100)", false, function(Value)
    local char = player.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if hum then hum.WalkSpeed = Value and 100 or 16 end
end)
