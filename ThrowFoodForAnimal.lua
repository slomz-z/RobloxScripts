--[[
    Custom Script for Throw Food For Animals
    Created for Mobile & Delta Executor
    No Key System - Includes Super Throw
--]]

-- Load Rayfield UI Library
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Window = Rayfield:CreateWindow({
   Name = "Custom TFFA Hub",
   LoadingTitle = "Loading Custom Script...",
   LoadingSubtitle = "Made by DeepSeek",
   ConfigurationSaving = {Enabled = false},
   KeySystem = false
})

local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

-- Variables for Super Throw
getgenv().ThrowValue = 9999999 

-- //===================================================\\
-- //                  TAB 1: AUTO FARM                \\
-- //===================================================\\
local FarmTab = Window:CreateTab("Auto Farm", 4483362458)

-- Super Throw Value Slider
FarmTab:CreateSlider({
   Name = "Super Throw Power Value",
   Range = {20, 10000000},
   Increment = 100,
   Suffix = "Power",
   CurrentValue = 9999999,
   Flag = "SuperThrowValue",
   Callback = function(Value)
       getgenv().ThrowValue = Value
   end,
})

-- Super Throw Toggle
FarmTab:CreateToggle({
   Name = "⚡ SUPER THROW (Huge Power)",
   CurrentValue = false,
   Flag = "SuperThrow",
   Callback = function(Value)
       getgenv().SuperThrow = Value
       task.spawn(function()
           while getgenv().SuperThrow do
               task.wait(0.05) -- Spams very fast
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   -- Looks for the throw remote and sends the massive value
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "throw") or string.find(v.Name:lower(), "food") or string.find(v.Name:lower(), "power") or string.find(v.Name:lower(), "click")) then
                       pcall(function() v:FireServer(getgenv().ThrowValue) end)
                   end
               end
           end
       end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Train (Pull-up Bar)",
   CurrentValue = false,
   Flag = "AutoTrain",
   Callback = function(Value)
       getgenv().AutoTrain = Value
       task.spawn(function()
           while getgenv().AutoTrain do
               task.wait(1)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "train") or string.find(v.Name:lower(), "pull") or string.find(v.Name:lower(), "rep")) then
                       pcall(function() v:FireServer() end)
                   end
               end
           end
       end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Buy Best Food",
   CurrentValue = false,
   Flag = "AutoBuyFood",
   Callback = function(Value)
       getgenv().AutoBuyFood = Value
       task.spawn(function()
           while getgenv().AutoBuyFood do
               task.wait(2)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "buy") or string.find(v.Name:lower(), "food") or string.find(v.Name:lower(), "shop")) then
                       pcall(function() v:FireServer("Best") end)
                   end
               end
           end
       end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Sell Weak Animals",
   CurrentValue = false,
   Flag = "AutoSell",
   Callback = function(Value)
       getgenv().AutoSell = Value
       task.spawn(function()
           while getgenv().AutoSell do
               task.wait(3)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "sell") or string.find(v.Name:lower(), "remove")) then
                       pcall(function() v:FireServer("Weak") end)
                   end
               end
           end
       end)
   end,
})

FarmTab:CreateToggle({
   Name = "Auto Place Animals",
   CurrentValue = false,
   Flag = "AutoPlace",
   Callback = function(Value)
       getgenv().AutoPlace = Value
       task.spawn(function()
           while getgenv().AutoPlace do
               task.wait(2)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "place") or string.find(v.Name:lower(), "pen") or string.find(v.Name:lower(), "equip")) then
                       pcall(function() v:FireServer() end)
                   end
               end
           end
       end)
   end,
})


-- //===================================================\\
-- //                  TAB 2: UPGRADES                 \\
-- //===================================================\\
local UpgradeTab = Window:CreateTab("Upgrades", 4483362458)

local autoUpgradeBar = UpgradeTab:CreateToggle({
   Name = "Auto Upgrade Pull-up Bar",
   CurrentValue = false,
   Flag = "AutoUpBar",
   Callback = function(Value)
       getgenv().AutoUpBar = Value
       task.spawn(function()
           while getgenv().AutoUpBar do
               task.wait(2)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "upgrade") or string.find(v.Name:lower(), "bar")) then
                       pcall(function() v:FireServer("Bar") end)
                   end
               end
           end
       end)
   end,
})

local autoUpgradeBase = UpgradeTab:CreateToggle({
   Name = "Auto Upgrade Base Size",
   CurrentValue = false,
   Flag = "AutoUpBase",
   Callback = function(Value)
       getgenv().AutoUpBase = Value
       task.spawn(function()
           while getgenv().AutoUpBase do
               task.wait(2)
               for _, v in pairs(ReplicatedStorage:GetDescendants()) do
                   if v:IsA("RemoteEvent") and (string.find(v.Name:lower(), "upgrade") or string.find(v.Name:lower(), "base")) then
                       pcall(function() v:FireServer("Base") end)
                   end
               end
           end
       end)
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

local flyToggle = PlayerTab:CreateToggle({
   Name = "Fly (BETA)",
   CurrentValue = false,
   Flag = "FlyToggle",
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

local noclip = PlayerTab:CreateToggle({
   Name = "Noclip",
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
-- //                  TAB 4: MISC                     \\
-- //===================================================\\
local MiscTab = Window:CreateTab("Misc", 4483362458)

MiscTab:CreateButton({
   Name = "Rejoin Server",
   Callback = function()
       game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
   end,
})

MiscTab:CreateButton({
   Name = "Server Hop",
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
   Name = "Reset Character",
   Callback = function()
       if LocalPlayer.Character then
           LocalPlayer.Character:BreakJoints()
       end
   end,
})

MiscTab:CreateButton({
   Name = "Destroy UI",
   Callback = function()
       Rayfield:Destroy()
   end,
})


-- Notify User
Rayfield:Notify({
   Title = "Script Loaded",
   Content = "Super Throw feature added successfully!",
   Duration = 5,
   Image = 4483362458,
})
