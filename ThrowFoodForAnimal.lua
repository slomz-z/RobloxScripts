--[[
    Custom TFFA Hub V3 (One-Click Master Auto)
    Compatible with Delta Executor (Mobile)
--]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "TFFA Master Hub",
   LoadingTitle = "Loading Script...",
   LoadingSubtitle = "One-Click Automation",
   ConfigurationSaving = {Enabled = true, FolderName = "TFFA_Hub", FileName = "Config"},
   KeySystem = false
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

-- البحث عن مجلد الريموتس الحقيقي
local Remotes
for _, obj in pairs(ReplicatedStorage:GetDescendants()) do
    if obj.Name == "Remotes" and obj:IsA("Folder") then
        Remotes = obj
        break
    end
end

if not Remotes then
    for _, obj in pairs(game:GetDescendants()) do
        if obj.Name == "Remotes" and obj:IsA("Folder") and obj:FindFirstChild("ThrowBegin") then
            Remotes = obj
            break
        end
    end
end

if not Remotes then
    Rayfield:Notify({Title = "خطأ", Content = "لم يتم العثور على أوامر اللعبة. تأكد من أنك داخل اللعبة.", Duration = 5})
    return
end

local function getHRP()
    local char = LocalPlayer.Character
    return char and char:FindFirstChild("HumanoidRootPart")
end

-- //===================================================\\
-- //                  TAB 1: MASTER AUTO              \\
-- //===================================================\\
local MasterTab = Window:CreateTab("الماستر أوتو (كلشي)", 4483362458)

-- الزر الشامل الذي يفعل كل شيء
MasterTab:CreateToggle({
   Name = "⭐ تشغيل كل شيء أوتوماتيكياً (One-Click)",
   CurrentValue = false,
   Flag = "MasterAuto",
   Callback = function(Value)
       getgenv().MasterAuto = Value
       if Value then
           Rayfield:Notify({Title = "تم التفعيل", Content = "السكربت الآن يقوم بكل شيء تلقائياً...", Duration = 3})
       end
       
       task.spawn(function()
           while getgenv().MasterAuto do
               task.wait(1)
               
               -- 1. الترقية (Upgrade Bar & Base)
               pcall(function()
                   for _, v in pairs(Remotes:GetDescendants()) do
                       if v:IsA("RemoteEvent") and string.find(v.Name:lower(), "upgrade") then
                           v:FireServer("Bar")
                           v:FireServer("Base")
                           v:FireServer("Plot")
                       end
                   end
               end)
               task.wait(1)

               -- 2. شراء أفضل طعام (Buy Best Food)
               pcall(function()
                   for _, v in pairs(Remotes:GetDescendants()) do
                       if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "buy") or string.find(v.Name:lower(), "food")) then
                           v:FireServer("Best")
                       end
                   end
               end)
               task.wait(1)
               
               -- 3. التمرين (Pull Up)
               if Remotes:FindFirstChild("PullUpStart") then
                   pcall(function() Remotes.PullUpStart:FireServer() end)
                   task.wait(3) -- يظل يتمرن لمدة 3 ثواني
                   if Remotes:FindFirstChild("PullUpStop") then
                       pcall(function() Remotes.PullUpStop:FireServer() end)
                   end
               end
               task.wait(1)

               -- 4. الرمي المثالي (Perfect Throw)
               if Remotes:FindFirstChild("ThrowBegin") and Remotes:FindFirstChild("ThrowFinish") then
                   pcall(function()
                       Remotes.ThrowBegin:FireServer(true) -- true = Perfect
                       task.wait(0.7) -- التوقيت المثالي
                       Remotes.ThrowFinish:FireServer()
                   end)
               end
               task.wait(2)

               -- 5. وضع الحيوانات في القلم (Place/Equip)
               if Remotes:FindFirstChild("PenEquipBest") then
                   pcall(function() Remotes.PenEquipBest:FireServer() end)
               end
               
               task.wait(2) -- استراحة قصيرة قبل تكرار الحلقة
           end
       end)
   end,
})


-- //===================================================\\
-- //                  TAB 2: CUSTOM FARM              \\
-- //===================================================\\
local FarmTab = Window:CreateTab("تحكم يدوي", 4483362458)

FarmTab:CreateToggle({
   Name = "Auto Throw (رمي تلقائي)",
   CurrentValue = false,
   Callback = function(Value)
       getgenv().AutoThrow = Value
       task.spawn(function()
           while getgenv().AutoThrow do
               task.wait(0.5)
               if Remotes:FindFirstChild("ThrowBegin") and Remotes:FindFirstChild("ThrowFinish") then
                   pcall(function()
                       Remotes.ThrowBegin:FireServer(true)
                       task.wait(0.7)
                       Remotes.ThrowFinish:FireServer()
                   end)
               end
           end
       end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Train (تمرين تلقائي)",
   CurrentValue = false,
   Callback = function(Value)
       getgenv().AutoTrain = Value
       task.spawn(function()
           while getgenv().AutoTrain do
               task.wait(1)
               if Remotes:FindFirstChild("PullUpStart") then
                   pcall(function() Remotes.PullUpStart:FireServer() end)
               end
               task.wait(3)
               if Remotes:FindFirstChild("PullUpStop") then
                   pcall(function() Remotes.PullUpStop:FireServer() end)
               end
           end
       end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Buy Food (شراء طعام)",
   CurrentValue = false,
   Callback = function(Value)
       getgenv().AutoBuyFood = Value
       task.spawn(function()
           while getgenv().AutoBuyFood do
               task.wait(3)
               for _, obj in pairs(Remotes:GetDescendants()) do
                   if obj:IsA("RemoteEvent") and (string.find(obj.Name:lower(), "buy") or string.find(obj.Name:lower(), "food")) then
                       pcall(function() obj:FireServer("Best") end)
                   end
               end
           end
       end)
   end,
})


-- //===================================================\\
-- //                  TAB 3: PLAYER                   \\
-- //===================================================\\
local PlayerTab = Window:CreateTab("اللاعب", 4483362458)

PlayerTab:CreateSlider({
   Name = "WalkSpeed",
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

PlayerTab:CreateSlider({
   Name = "JumpPower",
   Range = {50, 300},
   Increment = 1,
   Suffix = "JP",
   CurrentValue = 50,
   Callback = function(Value)
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           LocalPlayer.Character.Humanoid.JumpPower = Value
           LocalPlayer.Character.Humanoid.UseJumpPower = true
       end
   end,
})

PlayerTab:CreateToggle({
   Name = "Fly (طيران)",
   CurrentValue = false,
   Callback = function(Value)
       getgenv().Fly = Value
       local Character = LocalPlayer.Character
       if not Character then return end
       local HRP = Character:FindFirstChild("HumanoidRootPart")
       
       if Value and HRP then
           local BV = Instance.new("BodyVelocity", HRP)
           BV.Name = "FlyBV"
           BV.MaxExtents = Vector3.new(9e9, 9e9, 9e9)
           BV.Velocity = Vector3.new(0,0,0)
           
           RunService.RenderStepped:Connect(function()
               if not getgenv().Fly then BV:Destroy() return end
               local Camera = Workspace.CurrentCamera
               local MoveDir = Camera.CFrame.LookVector * (UserInputService:IsKeyDown(Enum.KeyCode.W) and 1 or 0) + Camera.CFrame.RightVector * (UserInputService:IsKeyDown(Enum.KeyCode.D) and 1 or 0) - Camera.CFrame.LookVector * (UserInputService:IsKeyDown(Enum.KeyCode.S) and 1 or 0) - Camera.CFrame.RightVector * (UserInputService:IsKeyDown(Enum.KeyCode.A) and 1 or 0)
               BV.Velocity = MoveDir * 50
           end)
       else
           if HRP and HRP:FindFirstChild("FlyBV") then HRP.FlyBV:Destroy() end
       end
   end,
})

PlayerTab:CreateToggle({
   Name = "Noclip (اختراق الجدران)",
   CurrentValue = false,
   Callback = function(Value)
       getgenv().Noclip = Value
       RunService.Stepped:Connect(function()
           if getgenv().Noclip and LocalPlayer.Character then
               for _, v in pairs(LocalPlayer.Character:GetDescendants()) do
                   if v:IsA("BasePart") and v.CanCollide then
                       v.CanCollide = false
                   end
               end
           end
       end)
   end,
})

PlayerTab:CreateToggle({
   Name = "Anti-AFK",
   CurrentValue = true,
   Callback = function(Value)
       getgenv().AntiAfk = Value
       task.spawn(function()
           while getgenv().AntiAfk do
               task.wait(60)
               pcall(function()
                   game:GetService("VirtualUser"):CaptureController()
                   game:GetService("VirtualUser"):ClickButton1(Vector2.new(0,0))
               end)
           end
       end)
   end,
})


-- //===================================================\\
-- //                  TAB 4: MISC                     \\
-- //===================================================\\
local MiscTab = Window:CreateTab("أخرى", 4483362458)

MiscTab:CreateButton({
   Name = "Rejoin Server (إعادة الانضمام)",
   Callback = function()
       game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
   end,
})

MiscTab:CreateButton({
   Name = "Reset Character (إعادة تعيين)",
   Callback = function()
       if LocalPlayer.Character then
           LocalPlayer.Character:BreakJoints()
       end
   end,
})

MiscTab:CreateButton({
   Name = "Destroy UI (إغلاق)",
   Callback = function()
       Rayfield:Destroy()
   end,
})

Rayfield:Notify({
   Title = "تم التحميل",
   Content = "افتح التبويب الأول واضغط على الماستر أوتو!",
   Duration = 5,
})
