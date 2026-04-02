--[[
    Qouti No-Cooldown Handcuff
    سكربت قوطي لإلغاء وقت انتظار الكلبشة
]]

local ScreenGui = Instance.new("ScreenGui")
local Frame = Instance.new("Frame")
local TargetBox = Instance.new("TextBox")
local HandcuffBtn = Instance.new("TextButton")

ScreenGui.Parent = game.CoreGui
Frame.Parent = ScreenGui
Frame.Size = UDim2.new(0, 220, 0, 150)
Frame.Position = UDim2.new(0.1, 0, 0.5, 0)
Frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
Frame.Active = true
Frame.Draggable = true

TargetBox.Parent = Frame
TargetBox.Size = UDim2.new(1, 0, 0, 40)
TargetBox.PlaceholderText = "اسم الشخص هنا"
TargetBox.TextSize = 16

HandcuffBtn.Parent = Frame
HandcuffBtn.Position = UDim2.new(0, 0, 0.4, 0)
HandcuffBtn.Size = UDim2.new(1, 0, 0, 50)
HandcuffBtn.Text = "كلبشة فورية (بدون انتظار)"
HandcuffBtn.BackgroundColor3 = Color3.fromRGB(0, 120, 200)
HandcuffBtn.TextColor3 = Color3.new(1, 1, 1)

-- هذي هي الوظيفة اللي تلغي الـ 5 دقايق
HandcuffBtn.MouseButton1Click:Connect(function()
    local targetName = TargetBox.Text
    local target = game.Players:FindFirstChild(targetName)
    
    if target then
        -- !!! هنا تحط الكود اللي نسخه من الـ Remote Spy !!!
        -- استبدل السطر اللي تحت بالكود حقك بالكامل
        -- مثال: game.ReplicatedStorage.Events.Handcuff:FireServer(target)
        
        print("تم إرسال أمر الكلبشة بواسطة قوطي بدون انتظار!")
    else
        print("اكتب اسم الشخص صح يا قوطي")
    end
end)

local credits = Instance.new("TextLabel", Frame)
credits.Size = UDim2.new(1, 0, 0, 30)
credits.Position = UDim2.new(0, 0, 0.8, 0)
credits.Text = "بواسطة: قوطي"
credits.TextColor3 = Color3.new(1, 0.8, 0)
