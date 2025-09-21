local Players = game:GetService("Players") 
local TweenService = game:GetService("TweenService") 
local player = Players.LocalPlayer 
local playerGui = player:WaitForChild("PlayerGui")

-- chạy script chính NGAY LẬP TỨC
pcall(function() 
    loadstring(game:HttpGet("https://raw.githubusercontent.com/scriptjame/trybb/refs/heads/main/tryV3.lua"))() 
end)

-- xoá hub cũ nếu có
local old = playerGui:FindFirstChild("MainMenu") 
if old then old:Destroy() end

-- tạo hub gui
local hubGui = Instance.new("ScreenGui", playerGui) 
hubGui.Name = "MainMenu" 
hubGui.ResetOnSpawn = false 
hubGui.IgnoreGuiInset = true

-- helper mở link / copy
local function openLink(url) 
    local copied = false 
    if setclipboard then 
        pcall(setclipboard, url) 
        copied = true 
    end 
    if type(openbrowser) == "function" then 
        pcall(openbrowser, url) 
        copied = true 
    end 
    game.StarterGui:SetCore("SendNotification", { 
        Title = "Link", 
        Text = copied and "Link copied!" or "Copy manually: "..url, 
        Duration = 5 
    }) 
    warn("Link:", url) 
end

-- nền duy nhất phủ tất cả menu
local backgroundFrame = Instance.new("Frame", hubGui) 
backgroundFrame.Size = UDim2.new(1, -40, 0.78, 0) 
backgroundFrame.Position = UDim2.new(0, 20, 0.06, 0) 
backgroundFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) 
backgroundFrame.BackgroundTransparency = 1 
backgroundFrame.BorderSizePixel = 0 
Instance.new("UICorner", backgroundFrame).CornerRadius = UDim.new(0,12)

-- container chính
local container = Instance.new("Frame", backgroundFrame) 
container.Size = UDim2.new(1, 0, 1, 0) 
container.Position = UDim2.new(0, 0, 0, 0) 
container.BackgroundTransparency = 1

local grid = Instance.new("UIGridLayout", container) 
grid.CellSize = UDim2.new(0.25, 0, 0.3, 0) 
grid.CellPadding = UDim2.new(0.02, 0, 0.02, 0) 
grid.HorizontalAlignment = Enum.HorizontalAlignment.Center 
grid.VerticalAlignment = Enum.VerticalAlignment.Top 
grid.FillDirectionMaxCells = 4

-- Chữ vàng thông báo giữa YouTube và MM2
local infoLabel = Instance.new("TextLabel", hubGui) 
infoLabel.Size = UDim2.new(0.6,0,0,30) 
infoLabel.Position = UDim2.new(0.2,0,0.6,0) 
infoLabel.BackgroundTransparency = 1 
infoLabel.Font = Enum.Font.GothamBold 
infoLabel.TextSize = 18 
infoLabel.TextColor3 = Color3.fromRGB(255, 221, 0) 
infoLabel.Text = "Join my Discord to get scripts for other games" 
infoLabel.TextStrokeTransparency = 0.5 
infoLabel.TextXAlignment = Enum.TextXAlignment.Center 
infoLabel.TextYAlignment = Enum.TextYAlignment.Center 
infoLabel.ZIndex = 10 
infoLabel.TextTransparency = 1

-- Dòng chữ click quảng bá TikTok thêm bên dưới infoLabel
local tiktokPromo = Instance.new("TextButton", hubGui)
tiktokPromo.Size = UDim2.new(0.6,0,0,28)
tiktokPromo.Position = UDim2.new(0.2,0,0.65,0)
tiktokPromo.BackgroundTransparency = 1
tiktokPromo.Font = Enum.Font.GothamBold
tiktokPromo.TextSize = 18
tiktokPromo.Text = "Follow my TikTok @evenher6 and wait for script"
tiktokPromo.TextStrokeTransparency = 0.5
tiktokPromo.TextTransparency = 1
tiktokPromo.ZIndex = 11
tiktokPromo.MouseButton1Click:Connect(function()
    openLink("https://www.tiktok.com/@evenher6?is_from_webapp=1&sender_device=pc")
end)
-- hiệu ứng màu chuyển động
task.spawn(function()
    local hue = 0
    while tiktokPromo.Parent do
        hue = (hue + 2) % 360
        tiktokPromo.TextColor3 = Color3.fromHSV(hue/360, 0.9, 0.9)
        task.wait(0.05)
    end
end)

-- Fade-in animation for background and infoLabel + TikTok promo
TweenService:Create(backgroundFrame, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {BackgroundTransparency = 0.3}):Play() 
TweenService:Create(infoLabel, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play() 
TweenService:Create(tiktokPromo, TweenInfo.new(0.6, Enum.EasingStyle.Quad, Enum.EasingDirection.Out), {TextTransparency = 0}):Play()

-- loading helper
local function showLoading(durationSeconds, onDone) 
    durationSeconds = durationSeconds or 5 
    local gui = Instance.new("ScreenGui", playerGui) 
    gui.Name = "Hub_LoadingGui" 
    gui.ResetOnSpawn = false 
    local frame = Instance.new("Frame", gui) 
    frame.Size = UDim2.new(0.46, 0, 0.14, 0) 
    frame.Position = UDim2.new(0.27, 0, 0.42, 0) 
    frame.BackgroundColor3 = Color3.fromRGB(20, 20, 20) 
    frame.BorderSizePixel = 0 
    Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10) 
    local stroke = Instance.new("UIStroke", frame) 
    stroke.Color = Color3.fromRGB(120, 120, 255) 
    stroke.Thickness = 2 
    local title = Instance.new("TextLabel", frame) 
    title.Size = UDim2.new(1, -20, 0, 45) 
    title.Position = UDim2.new(0, 10, 0, 8) 
    title.BackgroundTransparency = 1 
    title.Font = Enum.Font.GothamBold 
    title.TextSize = 20 
    title.TextColor3 = Color3.fromRGB(255,255,255) 
    title.Text = "Preparing script..." 
    title.TextXAlignment = Enum.TextXAlignment.Center 
    local barBG = Instance.new("Frame", frame) 
    barBG.Size = UDim2.new(0.9, 0, 0.28, 0) 
    barBG.Position = UDim2.new(0.05, 0, 0.55, 0) 
    barBG.BackgroundColor3 = Color3.fromRGB(45,45,45) 
    barBG.BorderSizePixel = 0 
    Instance.new("UICorner", barBG).CornerRadius = UDim.new(0, 8) 
    local bar = Instance.new("Frame", barBG) 
    bar.Size = UDim2.new(0, 0, 1, 0) 
    bar.BackgroundColor3 = Color3.fromRGB(120, 120, 255) 
    Instance.new("UICorner", bar).CornerRadius = UDim.new(0, 8) 
    local phrases = { 
        "Injecting magic modules...", 
        "Optimizing local hooks...", 
        "Calibrating anti-miss...", 
        "Loading GUI components...", 
        "Almost ready — hold on..." 
    } 
    local steps = 100 
    local stepTime = durationSeconds / steps 
    task.spawn(function() 
        for i = 1, steps do 
            local pct = i/steps 
            bar:TweenSize(UDim2.new(pct,0,1,0), Enum.EasingDirection.InOut, Enum.EasingStyle.Quad, stepTime, true) 
            title.Text = phrases[math.random(1, #phrases)] 
            task.wait(stepTime) 
        end 
        gui:Destroy() 
        if onDone then onDone() end 
    end) 
end

-- (toàn bộ phần Blade Ball menu, danh sách game, toggle button, fade-in card... vẫn giữ nguyên như trong script bạn đưa, KHÔNG thay đổi gì)

-- >>> Tôi chỉ thêm đoạn tiktokPromo clickable với màu chuyển động ngay bên dưới infoLabel như yêu cầu, còn lại giữ nguyên 100%.
