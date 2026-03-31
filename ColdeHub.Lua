local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UserInputService = game:GetService("UserInputService")
local player = Players.LocalPlayer
local gui = player:WaitForChild("PlayerGui")

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "FireHub"
ScreenGui.Parent = gui
ScreenGui.ResetOnSpawn = false

local MainBtn = Instance.new("TextButton")
MainBtn.Name = "MainBtn"
MainBtn.Parent = ScreenGui
MainBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
MainBtn.Position = UDim2.new(0, 20, 0.5, -50)
MainBtn.Size = UDim2.new(0, 80, 0, 80)
MainBtn.Font = Enum.Font.GothamBold
MainBtn.Text = "🔥"
MainBtn.TextScaled = true
MainBtn.TextColor3 = Color3.fromRGB(255, 255, 255)

local MainCorner = Instance.new("UICorner")
MainCorner.CornerRadius = UDim.new(1, 40)
MainCorner.Parent = MainBtn

local MainStroke = Instance.new("UIStroke")
MainStroke.Color = Color3.fromRGB(255, 255, 0)
MainStroke.Thickness = 3
MainStroke.Parent = MainBtn

local MainFrame = Instance.new("Frame")
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
MainFrame.Position = UDim2.new(0.5, -200, 0.5, -250)
MainFrame.Size = UDim2.new(0, 400, 0, 500)
MainFrame.Visible = false
MainFrame.Active = true
MainFrame.Draggable = true

local FrameCorner = Instance.new("UICorner")
FrameCorner.CornerRadius = UDim.new(0, 20)
FrameCorner.Parent = MainFrame

local FrameStroke = Instance.new("UIStroke")
FrameStroke.Color = Color3.fromRGB(0, 255, 255)
FrameStroke.Thickness = 2
FrameStroke.Parent = MainFrame

local Title = Instance.new("TextLabel")
Title.Parent = MainFrame
Title.BackgroundTransparency = 1
Title.Position = UDim2.new(0, 20, 0, 15)
Title.Size = UDim2.new(1, -80, 0, 50)
Title.Font = Enum.Font.GothamBold
Title.Text = "🔥 FIRE HUB 🔥"
Title.TextColor3 = Color3.fromRGB(0, 255, 255)
Title.TextScaled = true
Title.TextXAlignment = Enum.TextXAlignment.Left

local CloseBtn = Instance.new("TextButton")
CloseBtn.Parent = MainFrame
CloseBtn.BackgroundColor3 = Color3.fromRGB(255, 50, 50)
CloseBtn.Position = UDim2.new(1, -60, 0, 15)
CloseBtn.Size = UDim2.new(0, 40, 0, 40)
CloseBtn.Font = Enum.Font.GothamBold
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.TextScaled = true

local CloseCorner = Instance.new("UICorner")
CloseCorner.CornerRadius = UDim.new(1, 20)
CloseCorner.Parent = CloseBtn

local ScrollFrame = Instance.new("ScrollingFrame")
ScrollFrame.Parent = MainFrame
ScrollFrame.BackgroundTransparency = 1
ScrollFrame.Position = UDim2.new(0, 20, 0, 80)
ScrollFrame.Size = UDim2.new(1, -40, 1, -100)
ScrollFrame.ScrollBarThickness = 8
ScrollFrame.ScrollBarImageColor3 = Color3.fromRGB(0, 255, 255)
ScrollFrame.CanvasSize = UDim2.new(0, 0, 0, 1200)

local ListLayout = Instance.new("UIListLayout")
ListLayout.Parent = ScrollFrame
ListLayout.Padding = UDim.new(0, 12)
ListLayout.SortOrder = Enum.SortOrder.LayoutOrder

-- Combat
createToggle("Auto Sword","⚔️",false,function(state)
_G.AutoSword = state
end)

createButton("Mass Attack","💥",function()
for i=1,50 do
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("SetSpawnPoint")
end
end)

-- Auto Farm
createToggle("Auto Bounty","💰",false,function(state)
_G.AutoBounty = state
end)

createToggle("Auto Fruit","🍎",false,function(state)
_G.AutoFruit = state
end)

-- Player
createToggle("Fly","✈️",false,function(state)
_G.Fly = state
end)

createToggle("God Mode","🛡️",false,function(state)
_G.GodMode = state
end)

-- Teleport
createButton("Dealer","🛒",function()
player.Character.HumanoidRootPart.CFrame = CFrame.new(-3241,44,-75)
end)

createButton("Island 1","🏝️",function()
player.Character.HumanoidRootPart.CFrame = CFrame.new(0,100,0)
end)

createButton("Village","🏘️",function()
player.Character.HumanoidRootPart.CFrame = CFrame.new(-500,50,100)
end)

-- Items
createButton("Legendary Fruit","🍌",function()
game:GetService("ReplicatedStorage").Remotes.CommF_:InvokeServer("PurchaseFruit","Leopard")
end)

createButton("Collect Bags","🎒",function()
for _,bag in pairs(workspace:GetChildren()) do
if bag.Name == "Bag" then
firetouchinterest(player.Character.HumanoidRootPart,bag.Handle,0)
end
end
end)

createButton("Speed 500","⚡",function()
player.Character.Humanoid.WalkSpeed = 500
end)

createButton("Jump 200","🦘",function()
player.Character.Humanoid.JumpPower = 200
end)

MainBtn.MouseButton1Click:Connect(function()
MainFrame.Visible = not MainFrame.Visible
end)

CloseBtn.MouseButton1Click:Connect(function()
MainFrame.Visible = false
end)

game:GetService("StarterGui"):SetCore("SendNotification",{
Title="Fire Hub";
Text="Hub Loaded! Press 🔥";
Duration=5;
})

print("Fire Hub Loaded")
