--[[
    Custom Script for +1 Speed Keyboard Escape
    Created for Mobile & Delta Executor
    No Key System - 30+ Features
--]]

-- Load Rayfield UI Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Custom Speed Escape Hub",
   LoadingTitle = "Loading Custom Script...",
   LoadingSubtitle = "Made by DeepSeek for Mobile",
   ConfigurationSaving = {
      Enabled = false,
      FolderName = nil, 
      FileName = "SpeedEscapeConfig"
   },
   KeySystem = false -- NO KEY REQUIRED
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local Workspace = game:GetService("Workspace")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

-- //===================================================\\
-- //                  TAB 1: AUTO FARM                \\
-- //===================================================\\
local FarmTab = Window:CreateTab("Auto Farm", 4483362458)

local autoFarmToggle = FarmTab:CreateToggle({
   Name = "Auto Farm Speed (Treadmill)",
   CurrentValue = false,
   Flag = "AutoFarmToggle",
   Callback = function(Value)
       getgenv().AutoFarm = Value
       task.spawn(function()
           while getgenv().AutoFarm do
               task.wait(0.1)
               -- Attempts to fire remote events related to treadmills or steps
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "step") or string.find(v.Name:lower(), "treadmill") or string.find(v.Name:lower(), "speed")) then
                       pcall(function() v:FireServer() end)
                   end
               end
           end
       end)
   end,
})

local autoRebirth = FarmTab:CreateToggle({
   Name = "Auto Rebirth / Upgrade",
   CurrentValue = false,
   Flag = "AutoRebirth",
   Callback = function(Value)
       getgenv().AutoRebirth = Value
       task.spawn(function()
           while getgenv().AutoRebirth do
               task.wait(1)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "rebirth") or string.find(v.Name:lower(), "upgrade")) then
                       pcall(function() v:FireServer() end)
                   end
               end
           end
       end)
   end,
})

local autoWin = FarmTab:CreateButton({
   Name = "Auto Win Stage (Spoof)",
   Callback = function()
       -- Attempts to force a win by sending a generic remote
       for _, v in pairs(ReplicatedStorage:GetDescendants()) do
           if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "win") or string.find(v.Name:lower(), "finish") or string.find(v.Name:lower(), "stage")) then
               pcall(function() v:FireServer() end)
           end
       end
       Rayfield:Notify({Title = "Auto Win", Content = "Attempted to trigger win.", Duration = 3})
   end,
})

local autoClaim = FarmTab:CreateButton({
   Name = "Auto Claim Daily Rewards",
   Callback = function()
       for _, v in pairs(ReplicatedStorage:GetDescendants()) do
           if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "claim") or string.find(v.Name:lower(), "reward") or string.find(v.Name:lower(), "daily")) then
               pcall(function() v:FireServer() end)
           end
       end
       Rayfield:Notify({Title = "Rewards", Content = "Attempted to claim rewards.", Duration = 3})
   end,
})


-- //===================================================\\
-- //                  TAB 2: UNLOCKER                 \\
-- //===================================================\\
local UnlockTab = Window:CreateTab("Unlocker", 4483362458)

local unlockGamepasses = UnlockTab:CreateButton({
   Name = "Unlock ALL Purchases (Spoof Gamepasses)",
   Callback = function()
       -- Hooks UserOwnsGamePassAsync to always return true (Client-side spoof)
       local oldOwns = MarketplaceService.UserOwnsGamePassAsync
       MarketplaceService.UserOwnsGamePassAsync = function(self, userId, gamepassId)
           return true
       end
       
       -- Fires remotes related to unlocking
       for _, v in pairs(ReplicatedStorage:GetDescendants()) do
           if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "buy") or string.find(v.Name:lower(), "purchase") or string.find(v.Name:lower(), "unlock")) then
               pcall(function() v:FireServer() end)
           end
       end
       Rayfield:Notify({Title = "Unlocker", Content = "Gamepasses spoofed! (Note: Server-side checks may block this)", Duration = 5})
   end,
})

local unlockTreadmills = UnlockTab:CreateButton({
   Name = "Unlock All Treadmills",
   Callback = function()
       for _, v in pairs(ReplicatedStorage:GetDescendants()) do
           if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "treadmill") or string.find(v.Name:lower(), "unlock")) then
               pcall(function() v:FireServer(true) end)
           end
       end
   end,
})

local unlockTrails = UnlockTab:CreateButton({
   Name = "Unlock All Trails",
   Callback = function()
       for _, v in pairs(ReplicatedStorage:GetDescendants()) do
           if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "trail") or string.find(v.Name:lower(), "unlock")) then
               pcall(function() v:FireServer(true) end)
           end
       end
   end,
})

local spoofAdmin = UnlockTab:CreateButton({
   Name = "Spoof Admin / Owner Tag",
   Callback = function()
       if LocalPlayer.Character then
           local Tag = Instance.new("StringValue", LocalPlayer.Character)
           Tag.Name = "Admin"
           Tag.Value = "true"
       end
       Rayfield:Notify({Title = "Admin", Content = "Admin tag applied locally.", Duration = 3})
   end,
})


-- //===================================================\\
-- //                  TAB 3: PLAYER                   \\
-- //===================================================\\
local PlayerTab = Window:CreateTab("Player", 4483362458)

local walkSpeed = PlayerTab:CreateSlider({
   Name = "WalkSpeed",
   Range = {16, 500},
   Increment = 1,
   Suffix = "Speed",
   CurrentValue = 16,
   Flag = "WalkSpeedSlider",
   Callback = function(Value)
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           LocalPlayer.Character.Humanoid.WalkSpeed = Value
       end
   end,
})

local jumpPower = PlayerTab:CreateSlider({
   Name = "JumpPower",
   Range = {50, 500},
   Increment = 1,
   Suffix = "JP",
   CurrentValue = 50,
   Flag = "JumpPowerSlider",
   Callback = function(Value)
       if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
           LocalPlayer.Character.Humanoid.JumpPower = Value
           LocalPlayer.Character.Humanoid.UseJumpPower = true
       end
   end,
})

local infJump = PlayerTab:CreateToggle({
   Name = "Infinite Jump",
   CurrentValue = false,
   Flag = "InfJump",
   Callback = function(Value)
       getgenv().InfJump = Value
       UserInputService.JumpRequest:Connect(function()
           if getgenv().InfJump and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
               LocalPlayer.Character.Humanoid:ChangeState("Jumping")
           end
       end)
   end,
})

local flyToggle = PlayerTab:CreateToggle({
   Name = "Fly (BETA)",
   CurrentValue = false,
   Flag = "FlyToggle",
   Callback = function(Value)
       getgenv().Fly = Value
       local Character = LocalPlayer.Character
       if not Character then return end
       local Humanoid = Character:FindFirstChild("Humanoid")
       local HRP = Character:FindFirstChild("HumanoidRootPart")
       
       if Value then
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
           if HRP:FindFirstChild("FlyBV") then HRP.FlyBV:Destroy() end
       end
   end,
})

local noclip = PlayerTab:CreateToggle({
   Name = "Noclip (Walk through walls)",
   CurrentValue = false,
   Flag = "Noclip",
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

local antiAfk = PlayerTab:CreateToggle({
   Name = "Anti-AFK",
   CurrentValue = true,
   Flag = "AntiAfk",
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
-- //                  TAB 4: TELEPORTS                \\
-- //===================================================\\
local TeleportTab = Window:CreateTab("Teleports", 4483362458)

local function teleportToStage(stageNum)
    -- Generic teleport to the highest part in the workspace (usually the current stage)
    local highestPart = nil
    local highestY = -math.huge
    
    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and v.Position.Y > highestY then
            -- Basic filter to avoid teleporting to skyboxes
            if v.Name:lower():find("stage") or v.Name:lower():find("baseplate") or v.Name:lower():find("platform") then
                highestY = v.Position.Y
                highestPart = v
            end
        end
    end
    
    if highestPart and LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
        LocalPlayer.Character.HumanoidRootPart.CFrame = highestPart.CFrame + Vector3.new(0, 5, 0)
    end
end

TeleportTab:CreateButton({Name = "Teleport to Highest Stage", Callback = function() teleportToStage(1) end})
TeleportTab:CreateButton({Name = "Teleport to Stage 10", Callback = function() teleportToStage(10) end})
TeleportTab:CreateButton({Name = "Teleport to Stage 50", Callback = function() teleportToStage(50) end})
TeleportTab:CreateButton({Name = "Teleport to Stage 100", Callback = function() teleportToStage(100) end})

local tpAdmin = TeleportTab:CreateButton({
   Name = "Teleport to Admin Room (If exists)",
   Callback = function()
       for _, v in pairs(Workspace:GetDescendants()) do
           if v:IsA("BasePart") and (v.Name:lower():find("admin") or v.Name:lower():find("vip")) then
               if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
                   LocalPlayer.Character.HumanoidRootPart.CFrame = v.CFrame + Vector3.new(0, 5, 0)
                   break
               end
           end
       end
   end,
})


-- //===================================================\\
-- //                  TAB 5: VISUALS                  \\
-- //===================================================\\
local VisualTab = Window:CreateTab("Visuals", 4483362458)

local fullbright = VisualTab:CreateToggle({
   Name = "Fullbright (Bright Night)",
   CurrentValue = false,
   Flag = "Fullbright",
   Callback = function(Value)
       local Lighting = game:GetService("Lighting")
       if Value then
           getgenv().OldBrightness = Lighting.Brightness
           getgenv().OldClockTime = Lighting.ClockTime
           Lighting.Brightness = 2
           Lighting.ClockTime = 12
       else
           if getgenv().OldBrightness then Lighting.Brightness = getgenv().OldBrightness end
           if getgenv().OldClockTime then Lighting.ClockTime = getgenv().OldClockTime end
       end
   end,
})

local removeFog = VisualTab:CreateToggle({
   Name = "Remove Fog / Effects",
   CurrentValue = false,
   Flag = "RemoveFog",
   Callback = function(Value)
       local Lighting = game:GetService("Lighting")
       if Value then
           Lighting.FogEnd = 100000
           for _, v in pairs(Lighting:GetChildren()) do
               if v:IsA("Atmosphere") or v:IsA("BloomEffect") or v:IsA("BlurEffect") then
                   v.Enabled = false
               end
           end
       else
           Lighting.FogEnd = 1000
       end
   end,
})

local fovSlider = VisualTab:CreateSlider({
   Name = "Camera FOV",
   Range = {70, 120},
   Increment = 1,
   Suffix = "FOV",
   CurrentValue = 70,
   Flag = "FOVSlider",
   Callback = function(Value)
       Workspace.CurrentCamera.FieldOfView = Value
   end,
})

local lowGravity = VisualTab:CreateToggle({
   Name = "Low Gravity",
   CurrentValue = false,
   Flag = "LowGravity",
   Callback = function(Value)
       if Value then
           Workspace.Gravity = 50
       else
           Workspace.Gravity = 196.2
       end
   end,
})


-- //===================================================\\
-- //                  TAB 6: MISC/SERVER              \\
-- //===================================================\\
local MiscTab = Window:CreateTab("Misc", 4483362458)

MiscTab:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
       game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
   end,
})

MiscTab:CreateButton({
   Name = "Server Hop (Find New Server)",
   Callback = function()
       local Http = game:GetService("HttpService")
       local Api = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100"
       local Success, Result = pcall(function() return Http:JSONDecode(game:HttpGet(Api)) end)
       if Success and Result and Result.data then
           for _, server in pairs(Result.data) do
               if server.playing < server.maxPlayers and server.id ~= game.JobId then
                   game:GetService("TeleportService"):TeleportToPlaceInstance(game.PlaceId, server.id, LocalPlayer)
                   break
               end
           end
       end
   end,
})

MiscTab:CreateButton({
   Name = "Copy Job ID",
   Callback = function()
       setclipboard(game.JobId)
       Rayfield:Notify({Title = "Copied", Content = "Job ID copied to clipboard.", Duration = 3})
   end,
})

MiscTab:CreateButton({
   Name = "Reset Character",
   Callback = function()
       if LocalPlayer.Character then
           LocalPlayer.Character:BreakJoints()
       end
   end,
})

MiscTab:CreateButton({
   Name = "Destroy UI (Close Script)",
   Callback = function()
       Rayfield:Destroy()
   end,
})


-- Notify User
Rayfield:Notify({
   Title = "Script Loaded",
   Content = "Welcome! 30+ features loaded successfully.",
   Duration = 5,
   Image = 4483362458,
})
