--// Services
local Players = game:GetService("Players")
local VirtualUser = game:GetService("VirtualUser")
local VIM = game:GetService("VirtualInputManager")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera
local ReplicatedStorage = game:GetService("ReplicatedStorage")

--// Wind UI
local Icons = loadstring(game:HttpGetAsync(
    "https://raw.githubusercontent.com/Footagesus/Icons/main/Main-v2.lua"
))()

local WindUI = loadstring(game:HttpGet(
    "https://github.com/Footagesus/WindUI/releases/latest/download/main.lua"
))()

--// Window
local Window = WindUI:CreateWindow({
    Title = "XapVerseHub - Nama Game | v0.0.0.1",
    Folder = "NamaGame",

	Size = UDim2.fromOffset(580, 460),
    MinSize = Vector2.new(560, 350),
    MaxSize = Vector2.new(850, 560),
    Transparent = true,
    Theme = "Dark",
    Resizable = true,
    IconSize = 28,
    SideBarWidth = 220,
    BackgroundImageTransparency = 0.42,
    HideSearchBar = false,
    ScrollBarEnabled = false,

    User = {
        Enabled = true,
        Anonymous = false,
        Callback = function()
            print("clicked")
        end,
    },

    Topbar = {
        Height = 44,
        ButtonsType = "Mac", -- Default or Mac
    },
})


WindUI:Notify({
	Title = "Welcome",
	Content = "XapVerse Loaded",
	Icon = "rbxassetid://135878568033396",
	Duration = 5,
	CanClose = false,
})

-- Disable default open button
pcall(function()
    Window:EditOpenButton({ Enabled = false })
end)

-- Services
local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer

-- Create ScreenGui
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "XapVerseHub_Toggle"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

-- Create Icon Button
local ToggleButton = Instance.new("ImageButton")
ToggleButton.Parent = ScreenGui
ToggleButton.Size = UDim2.fromOffset(55, 55)

-- Posisi kiri atas (dengan sedikit jarak dari edge)
ToggleButton.Position = UDim2.new(0, 20, 0, 50)

ToggleButton.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
ToggleButton.BackgroundTransparency = 0
ToggleButton.Image = "rbxassetid://135878568033396"
ToggleButton.ImageColor3 = Color3.fromRGB(255,255,255)
ToggleButton.ZIndex = 999

-- Sudut rounded (tidak tajam tapi tidak bulat penuh)
local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 12) -- 12px rounded
UICorner.Parent = ToggleButton

-- Optional: Stroke biar clean
local UIStroke = Instance.new("UIStroke")
UIStroke.Thickness = 1
UIStroke.Color = Color3.fromRGB(60, 60, 60)
UIStroke.Parent = ToggleButton

-- Drag Logic (PC + Mobile Support)
local dragging = false
local dragInput = nil
local dragStart = nil
local startPos = nil

local function update(input)
    local delta = input.Position - dragStart
    ToggleButton.Position = UDim2.new(
        startPos.X.Scale,
        startPos.X.Offset + delta.X,
        startPos.Y.Scale,
        startPos.Y.Offset + delta.Y
    )
end

ToggleButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        
        dragging = true
        dragStart = input.Position
        startPos = ToggleButton.Position
        dragInput = input

        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

ToggleButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch then
        dragInput = input
    end
end)

UIS.InputChanged:Connect(function(input)
    if input == dragInput and dragging then
        update(input)
    end
end)

-- Toggle Window (menggunakan method resmi)
ToggleButton.MouseButton1Click:Connect(function()
    Window:Toggle() -- pakai method resmi
end)

-- Pastikan icon ilang saat window di-destroy
Window:OnDestroy(function()
    if ScreenGui then
        ScreenGui:Destroy()
    end
end)

--// TAB MAIN
local MainTab = Window:Tab({
    Title = "Main",
    Icon = Icons.home
})

--// VARIABLES
local AutoRoll = false

--// AUTO ROLL TOGGLE
MainTab:Toggle({
    Title = "Win",
    Default = false,
    Callback = function(state)
        AutoRoll = state

        if state then
            task.spawn(function()
                while AutoRoll do
                    pcall(function()
                        -- isi dibawah ini
						local args = {
							"Win",
							"Increment",
							8,
							12
						}
						game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("InvokeServerAction"):InvokeServer(unpack(args))


                    end)

                    task.wait(0.1)
                end
            end)
        end
    end
})

--// VARIABLES
local AutoRoll1 = false

--// AUTO ROLL TOGGLE
MainTab:Toggle({
    Title = "egg",
    Default = false,
    Callback = function(state)
        AutoRoll1 = state

        if state then
            task.spawn(function()
                while AutoRoll1 do
                    pcall(function()
                        -- isi dibawah ini
						local args = {
							"Eggs",
							"RequestPurchase",
							{
								PetsToAutoDelete = {
									"Virus Bunny",
									"Zombie Bear",
									"Zombie Dragon",
									"Zombie Parrot"
								},
								EggAmount = "max",
								EggName = "Zombie"
							}
						}
						game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("InvokeServerAction"):InvokeServer(unpack(args))


                    end)

                    task.wait()
                end
            end)
        end
    end
})

--// VARIABLES
local AutoRoll11 = false

--// AUTO ROLL TOGGLE
MainTab:Toggle({
    Title = "egg kiri",
    Default = false,
    Callback = function(state)
        AutoRoll11 = state

        if state then
            task.spawn(function()
                while AutoRoll11 do
                    pcall(function()
                        -- isi dibawah ini
						local args = {
							"Eggs",
							"RequestPurchase",
							{
								PetsToAutoDelete = {
									"Pumpkin Elephant",
									"Witch",
									"Jack O' Lantern",
									"Candy Corn Axolotl"
								},
								EggAmount = "max",
								EggName = "Pumpkin Basket"
							}
						}
						game:GetService("ReplicatedStorage"):WaitForChild("Events"):WaitForChild("InvokeServerAction"):InvokeServer(unpack(args))



                    end)

                    task.wait()
                end
            end)
        end
    end
})


--------------------------------------------------
--// TOGGLE ANTI AFK
--------------------------------------------------
local AntiAFK = false
local IdleConn

local AntiAFKToggle = MainTab:Toggle({
    Title = "Anti AFK",
    Desc = "Anti Kick Idle 20 menit",
    Value = false,
    Callback = function(v)
        AntiAFK = v

        if v then
            if not IdleConn then
                IdleConn = LocalPlayer.Idled:Connect(function()
                    -- cancel roblox idle
                    VirtualUser:Button2Down(Vector2.new(0,0), Camera.CFrame)
                    task.wait(0.2)
                    VirtualUser:Button2Up(Vector2.new(0,0), Camera.CFrame)
                end)
            end
        else
            if IdleConn then
                IdleConn:Disconnect()
                IdleConn = nil
            end
        end
    end
})

--// INPUT LOOP (INI KUNCI UTAMA)
task.spawn(function()
    while task.wait(60) do -- < 900 detik AMAN
        if not AntiAFK then continue end

        -- fake key (InputBegan TERPICU)
        VIM:SendKeyEvent(true, Enum.KeyCode.Unknown, false, game)
        task.wait(0.05)
        VIM:SendKeyEvent(false, Enum.KeyCode.Unknown, false, game)
    end
end)



task.defer(function()
    AntiAFKToggle:Set(true)

end)
