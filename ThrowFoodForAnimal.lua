--[[
    Custom TFFA Hub V4 (Mobile Fixed + Smart Clicker)
    Compatible with Delta Executor
--]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "TFFA V4 (Mobile Fixed)",
   LoadingTitle = "Loading Script...",
   LoadingSubtitle = "Fixed Fly & Auto Clicker",
   ConfigurationSaving = {Enabled = true, FolderName = "TFFA_Hub", FileName = "ConfigV4"},
   KeySystem = false
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")
local VirtualUser = game:GetService("VirtualUser")

-- إعدادات الطيران
getgenv().FlySpeed = 50

-- البحث عن الريموتس
local Remotes
for _, obj in pairs(ReplicatedStorage:GetDescendants()) do
    if obj.Name == "Remotes" and obj:IsA("Folder") then
        Remotes = obj
        break
    end
end

-- دالة النقر الذكي (لمحاكاة لمس الشاشة)
local function SmartClick()
    pcall(function()
        VirtualUser:Button1Down(Vector2.new(math.random(100, 800), math.random(100, 800)))
        task.wait(0.1)
        VirtualUser:Button1Up(Vector2.new(math.random(100, 800), math.random(100, 800)))
    end)
end

-- //===================================================\\
-- //                  TAB 1: MASTER AUTO              \\
-- //===================================================\\
local MasterTab = Window:CreateTab("الماستر أوتو (كلشي)", 4483362458)

MasterTab:CreateToggle({
   Name = "⭐ تشغيل كل شيء أوتوماتيكياً (One-Click)",
   CurrentValue = false,
   Flag = "MasterAuto",
   Callback = function(Value)
       getgenv().MasterAuto = Value
       if Value then
           Rayfield:Notify({Title = "تم التفعيل", Content = "السكربت الآن يلمس الشاشة ويطبق كل شيء...", Duration = 3})
       end
       
       task.spawn(function()
           while getgenv().MasterAuto do
               task.wait(1)
               
               -- 1. النقر العشوائي (يجبر اللعبة على التمرين أو الرمي)
               SmartClick()
               task.wait(0.5)
               
               -- 2. إرسال أوامر الترقية والشراء (إذا كانت موجودة)
               if Remotes then
                   pcall(function()
                       for _, v in pairs(Remotes:GetDescendants()) do
                           if v:IsA("RemoteEvent") then
                               local n = string.lower(v.Name)
                               if string.find(n, "upgrade") or string.find(n, "buy") or string.find(n, "train") or string.find(n, "throw") then
                                   v:FireServer()
                                   v:FireServer("Best")
                                   v:FireServer(true)
                               end
                           end
                       end
                   end)
               end
               
               task.wait(2) 
           end
       end)
   end,
})


-- //===================================================\\
-- //                  TAB 2: PLAYER (الطيران)          \\
-- //===================================================\\
local PlayerTab = Window:CreateTab("اللاعب والطيران", 4483362458)

PlayerTab:CreateSlider({
   Name = "سرعة الطيران (Fly Speed)",
   Range = {10, 200},
   Increment = 5,
   Suffix = "Speed",
   CurrentValue = 50,
   Callback = function(Value)
       getgenv().FlySpeed = Value
   end,
})

local flyConnection

PlayerTab:CreateToggle({
   Name = "Fly (طيران بالعصا)",
   CurrentValue = false,
   Callback = function(Value)
       getgenv().Fly = Value
       
       local Character = LocalPlayer.Character
       if not Character then return end
       local HRP = Character:FindFirstChild("HumanoidRootPart")
       local Humanoid = Character:FindFirstChild("Humanoid")
       
       if Value and HRP and Humanoid then
           -- إزالة أي طيران سابق
           if HRP:FindFirstChild("FlyBV") then HRP.FlyBV:Destroy() end
           if HRP:FindFirstChild("FlyBG") then HRP.FlyBG:Destroy() end
           
           local BV = Instance.new("BodyVelocity", HRP)
           BV.Name = "FlyBV"
           BV.MaxForce = Vector3.new(9e9, 9e9, 9e9)
           BV.Velocity = Vector3.new(0,0,0)
           
           local BG = Instance.new("BodyGyro", HRP)
           BG.Name = "FlyBG"
           BG.MaxTorque = Vector3.new(9e9, 9e9, 9e9)
           BG.P = 1000
           BG.D = 50
           
           if flyConnection then flyConnection:Disconnect() end
           
           flyConnection = RunService.RenderStepped:Connect(function()
               if not getgenv().Fly then
                   BV:Destroy()
                   BG:Destroy()
                   flyConnection:Disconnect()
                   return
               end
               
               local Camera = Workspace.CurrentCamera
               BG.CFrame = Camera.CFrame
               
               -- حركة الجوال (MoveDirection) تعمل مع عصا التحكم
               local MoveDir = Humanoid.MoveDirection
               local FlyDir = (Camera.CFrame.LookVector * MoveDir.Z) + (Camera.CFrame.RightVector * MoveDir.X)
               
               -- الصعود باستخدام زر القفز
               if UserInputService:IsKeyDown(Enum.KeyCode.Space) then
                   FlyDir = FlyDir + Vector3.new(0, 1, 0)
               end
               
               BV.Velocity = FlyDir * getgenv().FlySpeed
           end)
           
           Rayfield:Notify({Title = "الطيران", Content = "استخدم عصا التحكم للحركة وزر القفز للصعود", Duration = 3})
       else
           if flyConnection then flyConnection:Disconnect() end
           if HRP and HRP:FindFirstChild("FlyBV") then HRP.FlyBV:Destroy() end
           if HRP and HRP:FindFirstChild("FlyBG") then HRP.FlyBG:Destroy() end
       end
   end,
})

PlayerTab:CreateSlider({
   Name = "WalkSpeed (سرعة المشي)",
   Range = {16, 300},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Callback = function(Value)
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           LocalPlayer.Character.Humanoid.WalkSpeed = Value
       end
   end,
})

PlayerTab:CreateToggle({
   Name = "Anti-AFK (منع الطرد)",
   CurrentValue = true,
   Callback = function(Value)
       getgenv().AntiAfk = Value
       task.spawn(function()
           while getgenv().AntiAfk do
               task.wait(60)
               pcall(function()
                   VirtualUser:CaptureController()
                   VirtualUser:ClickButton1(Vector2.new(0,0))
               end)
           end
       end)
   end,
})


-- //===================================================\\
-- //                  TAB 3: MISC                     \\
-- //===================================================\\
local MiscTab = Window:CreateTab("أخرى", 4483362458)

MiscTab:CreateButton({
   Name = "Rejoin Server (إعادة الانضمام)",
   Callback = function()
       game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
   end,
})

MiscTab:CreateButton({
   Name = "Destroy UI (إغلاق)",
   Callback = function()
       Rayfield:Destroy()
   end,
})

Rayfield:Notify({
   Title = "TFFA V4 جاهز",
   Content = "تم إصلاح الطيران وإضافة النقر التلقائي. جرب الآن!",
   Duration = 5,
})
