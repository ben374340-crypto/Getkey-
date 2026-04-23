local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")

-- CONFIG
local correctKey = "BANANA-9999"
local keyLink = "https://sub2unlock.io/yourlink"
local saveFile = "banana_key.txt"

-- SAVE / LOAD KEY
local function SaveKey(key)
    if writefile then
        writefile(saveFile, key)
    end
end

local function LoadKey()
    if isfile and isfile(saveFile) then
        return readfile(saveFile)
    end
    return nil
end

-- GUI
local ScreenGui = Instance.new("ScreenGui", CoreGui)
ScreenGui.Name = "BananaHub"

local Main = Instance.new("Frame", ScreenGui)
Main.Size = UDim2.new(0, 400, 0, 250)
Main.Position = UDim2.new(0.5,-200,0.5,-125)
Main.BackgroundColor3 = Color3.fromRGB(20,20,20)
Main.Active = true
Main.Draggable = true
Instance.new("UICorner", Main)

-- Title
local Title = Instance.new("TextLabel", Main)
Title.Size = UDim2.new(1,0,0,40)
Title.Text = "🍌 BANANA HUB KEY SYSTEM"
Title.TextColor3 = Color3.new(1,1,1)
Title.BackgroundTransparency = 1
Title.Font = Enum.Font.GothamBold
Title.TextSize = 18

-- Tab container
local Tab = Instance.new("Frame", Main)
Tab.Size = UDim2.new(1,0,1,-40)
Tab.Position = UDim2.new(0,0,0,40)
Tab.BackgroundTransparency = 1

-- Input
local Box = Instance.new("TextBox", Tab)
Box.Size = UDim2.new(0.8,0,0,40)
Box.Position = UDim2.new(0.1,0,0.1,0)
Box.PlaceholderText = "Enter your key..."
Box.BackgroundColor3 = Color3.fromRGB(35,35,35)
Box.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", Box)

-- Status
local Status = Instance.new("TextLabel", Tab)
Status.Size = UDim2.new(1,0,0,30)
Status.Position = UDim2.new(0,0,0.3,0)
Status.BackgroundTransparency = 1
Status.TextColor3 = Color3.new(1,1,1)

-- Button Check
local Check = Instance.new("TextButton", Tab)
Check.Size = UDim2.new(0.35,0,0,40)
Check.Position = UDim2.new(0.1,0,0.6,0)
Check.Text = "CHECK"
Check.BackgroundColor3 = Color3.fromRGB(0,170,255)
Check.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", Check)

-- Button Get Key
local Get = Instance.new("TextButton", Tab)
Get.Size = UDim2.new(0.35,0,0,40)
Get.Position = UDim2.new(0.55,0,0.6,0)
Get.Text = "GET KEY"
Get.BackgroundColor3 = Color3.fromRGB(0,200,100)
Get.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", Get)

-- Toggle Button
local Toggle = Instance.new("TextButton", ScreenGui)
Toggle.Size = UDim2.new(0,120,0,35)
Toggle.Position = UDim2.new(0,10,0,10)
Toggle.Text = "🍌 Open Hub"
Toggle.BackgroundColor3 = Color3.fromRGB(50,50,50)
Toggle.TextColor3 = Color3.new(1,1,1)
Instance.new("UICorner", Toggle)

Toggle.MouseButton1Click:Connect(function()
    Main.Visible = not Main.Visible
end)

-- Animation function
local function Notify(text, color)
    Status.Text = text
    Status.TextColor3 = color or Color3.new(1,1,1)
    
    Status.TextTransparency = 1
    TweenService:Create(Status, TweenInfo.new(0.3), {TextTransparency = 0}):Play()
end

-- Load saved key
local saved = LoadKey()
if saved then
    Box.Text = saved
end

-- Get key
Get.MouseButton1Click:Connect(function()
    if setclipboard then
        setclipboard(keyLink)
        Notify("📋 Copied link!", Color3.fromRGB(0,255,150))
    else
        Notify("❌ Executor không hỗ trợ copy!", Color3.fromRGB(255,0,0))
    end
end)

-- Fake HWID (demo)
local function GetHWID()
    return "USER-"..game.Players.LocalPlayer.UserId
end

-- Check key
Check.MouseButton1Click:Connect(function()
    if Box.Text == correctKey then
        SaveKey(Box.Text)
        Notify("✅ Key Correct! Loading...", Color3.fromRGB(0,255,100))

        wait(1)

        Main:Destroy()

        -- LOAD SCRIPT CHÍNH
        print("BANANA HUB LOADED")
        
    else
        Notify("❌ Wrong Key!", Color3.fromRGB(255,50,50))
    end
end)