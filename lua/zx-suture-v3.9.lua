-- zx缝合 / ISLAND UI
-- 缝合版 v2.1：公告页（更新说明 + 联系方式）+ 八合一脚本库+ 移动端性能优化（30fps 视觉节流 / 自适应渲染密度 / 减面 / 自适应降档）
-- Execute this entire file in a Roblox client Lua environment.
-- Optional theme art: put Roblox image asset IDs in ThemeImages below.
local Config = {
    Title = "zx缝合",
    Subtitle = "SUTURE · 8 IN 1",
    ToggleKey = Enum.KeyCode.RightShift,
    ThemeImages = { Sunlit = "", Mist = "", Sakura = "" },
}

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local RunService = game:GetService("RunService")
local Input = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then error("zx缝合 requires the Roblox client") end
local playerGui = LocalPlayer:WaitForChild("PlayerGui")
local env = shared
pcall(function() env = getgenv() end)
if type(env) ~= "table" then env = shared end
if env.AetherIsland and type(env.AetherIsland.Destroy) == "function" then
    pcall(env.AetherIsland.Destroy)
end

local alive = true
local connections = {}
local animations = setmetatable({}, { __mode = "k" })
local accents, strokes, textNodes = {}, {}, {}
local WHITE = Color3.fromRGB(255, 255, 255)
local MUTED = Color3.fromRGB(226, 235, 242)
local themes = {
    { key = "Sunlit", name = "晴绿", en = "SUNLIT", accent = Color3.fromRGB(117, 250, 211), base = Color3.fromRGB(50, 71, 77), hair = Color3.fromRGB(232, 153, 91) },
    { key = "Mist", name = "薄雾", en = "MIST", accent = Color3.fromRGB(163, 194, 255), base = Color3.fromRGB(57, 66, 88), hair = Color3.fromRGB(193, 184, 210) },
    { key = "Sakura", name = "樱白", en = "SAKURA", accent = Color3.fromRGB(255, 173, 206), base = Color3.fromRGB(79, 58, 75), hair = Color3.fromRGB(246, 191, 210) },
}
local state = {
    theme = 1, accent = themes[1].accent, open = false, page = 1,
    depth = true, particles = true, rain = false, glass = true,
    scale = 1, opacity = 0.94, font = 1, motion = 1,
}
local guardedSignals = {}
local function connect(signal, fn)
    local c = signal:Connect(function(...)
        if state.uiLocked and guardedSignals[signal] then return end
        fn(...)
    end)
    connections[#connections + 1] = c
    return c
end
local function make(class, props, parent)
    local obj = Instance.new(class)
    for key, value in pairs(props or {}) do obj[key] = value end
    if parent then obj.Parent = parent end
    if class == "TextButton" or class == "ImageButton" then
        guardedSignals[obj.Activated] = true
        guardedSignals[obj.InputBegan] = true
        guardedSignals[obj.MouseEnter] = true
        guardedSignals[obj.MouseLeave] = true
    end
    return obj
end
local function rounded(obj, radius)
    local corner = obj:FindFirstChildOfClass("UICorner") or make("UICorner", {}, obj)
    corner.CornerRadius = UDim.new(0, radius or 14)
    return obj
end
local function tween(obj, duration, props, style, direction)
    if not alive then return end
    local tracks = animations[obj]
    if not tracks then tracks = {}; animations[obj] = tracks end
    for property in pairs(props) do
        if tracks[property] then tracks[property]:Cancel() end
    end
    local t = TweenService:Create(obj, TweenInfo.new(math.max(0.01, duration * state.motion), style or Enum.EasingStyle.Quint, direction or Enum.EasingDirection.Out), props)
    for property in pairs(props) do tracks[property] = t end
    t:Play()
    return t
end
local function accent(obj, property)
    accents[#accents + 1] = {obj, property}
    obj[property] = state.accent
    return obj
end
local function outline(obj, transparency, thickness, themed)
    local s = make("UIStroke", { Color = state.accent, Transparency = transparency or 0.75, Thickness = thickness or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, obj)
    if themed ~= false then strokes[#strokes + 1] = s end
    return s
end
local function frame(parent, name, pos, size, color, transparency, radius)
    local obj = make("Frame", { Name = name, Position = pos, Size = size, BackgroundColor3 = color or WHITE, BackgroundTransparency = transparency or 0, BorderSizePixel = 0 }, parent)
    if radius then rounded(obj, radius) end
    return obj
end
local function label(parent, value, pos, size, textSize, color, bold)
    local obj = make("TextLabel", {
        BackgroundTransparency = 1, Position = pos, Size = size, Text = value,
        TextColor3 = color or WHITE, TextSize = math.max(12, textSize or 14),
        TextStrokeColor3 = Color3.fromRGB(8, 16, 25), TextStrokeTransparency = 0.82,
        Font = bold and Enum.Font.GothamBold or Enum.Font.GothamMedium,
        TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
        TextTruncate = Enum.TextTruncate.AtEnd, BorderSizePixel = 0,
    }, parent)
    textNodes[#textNodes + 1] = {obj, math.max(12, textSize or 14)}
    return obj
end
local function button(parent, value, pos, size)
    local obj = rounded(make("TextButton", {
        Position = pos, Size = size, BackgroundColor3 = Color3.fromRGB(43, 61, 66),
        BackgroundTransparency = 0.35, BorderSizePixel = 0, AutoButtonColor = false,
        Text = value, TextColor3 = WHITE, TextSize = 13, Font = Enum.Font.GothamMedium,
    }, parent), 10)
    return obj
end
local API = {}
local buildUi

--============================================================
-- ⑤ 公告页：zx缝合 v2.1 —— 联系方式置顶 + 更新说明
--============================================================
local NOTE = {
    version = "3.9",
    items = {
        "新增给动物喂食脚本",
        "新增用蜘蛛手臂偷东西脚本",
        "新增将鸡蛋扔进太空脚本",
        "新增为动物开枪脚本",
        "新增事件抓动物脚本",
        "更改了 UI",
        "删除了一些偷蛋脚本，后面再加",
        "未验证卡密时界面不出现，验证通过后才加载脚本",
    },
    contact = {
        "官方Q群：1130851142",
        "买R找：2214895737",
        "广告位招租",
    },
}
API.Notice = { version = NOTE.version, items = NOTE.items, contact = NOTE.contact }


local function bootUi()
local gui = make("ScreenGui", {
    Name = "AetherIsland", ResetOnSpawn = false, IgnoreGuiInset = true,
    DisplayOrder = 120, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
}, nil)
local parented = pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not parented then gui.Parent = playerGui end

local surfacePart, surfaceGui
local renderDensity = math.min(1.45, math.max(1, ((workspace.CurrentCamera and workspace.CurrentCamera.ViewportSize.Y) or 720) / 900))
local densityCeiling = renderDensity
local densityCooldown = 0
env.AetherIsland = API
local function destroy()
    if not alive then return end
    alive = false
    for _, c in ipairs(connections) do c:Disconnect() end
    for _, tracks in pairs(animations) do
        for _, t in pairs(tracks) do pcall(function() t:Cancel() end) end
    end
    gui:Destroy()
    if surfaceGui then surfaceGui:Destroy() end
    if surfacePart then surfacePart:Destroy() end
    if env.AetherIsland == API then env.AetherIsland = nil end
end
API.Destroy = destroy

local root = frame(gui, "WindowRoot", UDim2.fromScale(0.5, 0.52), UDim2.fromOffset(980, 624), WHITE, 1)
root.AnchorPoint = Vector2.new(0.5, 0.5)
root.Visible = false
local rootScale = make("UIScale", { Scale = 1 }, root)
local shell = frame(root, "PerspectiveShell", UDim2.fromScale(0.5, 0.5), UDim2.fromScale(1, 1), WHITE, 1)
shell.AnchorPoint = Vector2.new(0.5, 0.5)
local shadows = {}
for i = 3, 1, -1 do
    local shadow = frame(shell, "SoftShadow", UDim2.new(0, -i * 5, 0, 8 - i * 3), UDim2.new(1, i * 10, 1, i * 8), Color3.new(0, 0, 0), 0.91, 28 + i * 2)
    shadow.ZIndex = 1
    shadows[#shadows + 1] = shadow
end
local edge = frame(shell, "DepthEdge", UDim2.fromOffset(3, 7), UDim2.fromScale(1, 1), state.accent, 0.48, 26)
accent(edge, "BackgroundColor3")
local panel = rounded(make("CanvasGroup", {
    Name = "GlassPanel", Size = UDim2.fromScale(1, 1), BackgroundColor3 = themes[1].base,
    BackgroundTransparency = 0.06, BorderSizePixel = 0, GroupTransparency = 0,
    ClipsDescendants = true, ZIndex = 2, Active = true,
}, shell), 25)
local border = outline(panel, 0.22, 1.5)
make("UIGradient", { Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(238, 255, 252)),
    ColorSequenceKeypoint.new(0.55, Color3.fromRGB(191, 213, 238)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(218, 241, 248)),
}), Rotation = 28 }, frame(panel, "BackgroundTint", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), WHITE, 0.88))

local viewport = make("ViewportFrame", {
    Name = "Real3DBackground", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
    ImageTransparency = 0.58, Ambient = Color3.fromRGB(125, 158, 164),
    LightColor = Color3.fromRGB(210, 255, 239), LightDirection = Vector3.new(-1, -1, -2),
}, panel)
local world = make("WorldModel", {}, viewport)
local camera = make("Camera", { FieldOfView = 40, CFrame = CFrame.lookAt(Vector3.new(0, 0, 19), Vector3.new(0, 0, 0)) }, viewport)
viewport.CurrentCamera = camera
local sculpture = make("Model", { Name = "Crystal" }, world)
local crystalParts = {}
for i = 1, 5 do
    local a = i * math.pi * 2 / 7
    local part = make("Part", {
        Name = "Prism", Anchored = true, CanCollide = false, CanTouch = false, CanQuery = false,
        Material = Enum.Material.Glass, Color = state.accent, Transparency = 0.33,
        Size = Vector3.new(1.15, 5 + (i % 3), 1.15),
        CFrame = CFrame.new(math.cos(a) * 2.9 + 3.4, math.sin(a) * 1.7, -2) * CFrame.Angles(0.3, a, 0.5),
    }, sculpture)
    crystalParts[#crystalParts + 1] = part
end
local rings = {}
for i = 1, 3 do
    local ring = make("Model", { Name = "Orbit" }, world)
    for j = 1, 14 do
        local a = j * math.pi * 2 / 36
        make("Part", {
            Anchored = true, CanCollide = false, CanTouch = false, CanQuery = false,
            Size = Vector3.new(0.62, 0.045, 0.045), Color = state.accent,
            Material = Enum.Material.Neon, Transparency = 0.55,
            CFrame = CFrame.new(math.cos(a) * (3.3 + i * 0.4), math.sin(a) * (3.3 + i * 0.4), 0) * CFrame.Angles(0, 0, a + math.pi / 2),
        }, ring)
    end
    rings[#rings + 1] = ring
end
local particlesLayer = frame(panel, "Atmosphere", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), WHITE, 1)
particlesLayer.ClipsDescendants = true
local particles, rain = {}, {}
local random = Random.new(42)
for i = 1, 9 do
    local d = frame(particlesLayer, "Mote", UDim2.fromScale(random:NextNumber(), random:NextNumber()), UDim2.fromOffset(i % 3 + 2, i % 3 + 2), state.accent, 0.7, 8)
    accent(d, "BackgroundColor3")
    particles[#particles + 1] = {node = d, x = random:NextNumber(), y = random:NextNumber(), speed = random:NextNumber(0.01, 0.035), phase = random:NextNumber(0, 6)}
end
for i = 1, 9 do
    local d = frame(particlesLayer, "Rain", UDim2.fromScale(random:NextNumber(), random:NextNumber()), UDim2.fromOffset(1, random:NextInteger(12, 28)), WHITE, 0.87)
    d.Rotation = 12
    d.Visible = false
    rain[#rain + 1] = {node = d, x = random:NextNumber(), y = random:NextNumber(), speed = random:NextNumber(0.22, 0.5)}
end

local sidebar = frame(panel, "Sidebar", UDim2.fromOffset(0, 0), UDim2.new(0, 156, 1, 0), Color3.fromRGB(36, 53, 62), 0.08, 20)
frame(sidebar, "Divider", UDim2.new(1, -1, 0, 20), UDim2.new(0, 1, 1, -40), WHITE, 0.93)
local logo = rounded(make("ImageLabel", { Position = UDim2.fromOffset(14, 24), Size = UDim2.fromOffset(31, 31), BackgroundColor3 = state.accent, BackgroundTransparency = 0.8, Image = "", BorderSizePixel = 0 }, sidebar), 12)
outline(logo, 0.5)
label(logo, "A", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), 25, WHITE, true).TextXAlignment = Enum.TextXAlignment.Center
label(sidebar, Config.Title, UDim2.fromOffset(53, 21), UDim2.fromOffset(99, 27), 18, WHITE, true)
label(sidebar, Config.Subtitle, UDim2.fromOffset(53, 47), UDim2.fromOffset(99, 14), 7, MUTED, true)
for i, c in ipairs({Color3.fromRGB(255, 112, 138), Color3.fromRGB(255, 213, 120), state.accent}) do
    frame(sidebar, "StatusLight", UDim2.fromOffset(22 + (i - 1) * 13, 76), UDim2.fromOffset(8, 8), c, 0, 8)
end
label(sidebar, "NAVIGATION", UDim2.fromOffset(20, 110), UDim2.fromOffset(150, 18), 10, MUTED, true)
local selection = frame(sidebar, "SlidingSelection", UDim2.fromOffset(10, 142), UDim2.fromOffset(136, 40), state.accent, 0.86, 9)
accent(selection, "BackgroundColor3")
outline(selection, 0.79)
local selectionBar = frame(selection, "Indicator", UDim2.fromOffset(0, 10), UDim2.fromOffset(2, 20), state.accent, 0, 3)
accent(selectionBar, "BackgroundColor3")
local navButtons, navLabels = {}, {}
local navData = {
    { title = "公告", en = "NOTICE", icon = "✧" },
    { title = "脚本", en = "SCRIPTS", icon = "▣" },
    { title = "视觉", en = "VISUAL", icon = "◈" },
    { title = "设置", en = "SETTINGS", icon = "◎" },
    { title = "主题", en = "THEME", icon = "✦" },
}
for i, item in ipairs(navData) do
    local y = 142 + (i - 1) * 48
    local b = button(sidebar, "", UDim2.fromOffset(10, y), UDim2.fromOffset(136, 40))
    b.BackgroundTransparency = 1
    label(b, item.icon, UDim2.fromOffset(10, 5), UDim2.fromOffset(23, 29), 18, MUTED)
    local title = label(b, item.title, UDim2.fromOffset(39, 1), UDim2.fromOffset(88, 23), 14, WHITE, true)
    label(b, item.en, UDim2.fromOffset(39, 23), UDim2.fromOffset(88, 13), 8, MUTED, true)
    navButtons[i], navLabels[i] = b, title
end
local depthLabel = label(sidebar, "3D 渲染 · 已开启", UDim2.new(0, 20, 1, -185), UDim2.fromOffset(145, 24), 11, MUTED)
local sideLine = frame(sidebar, "Line", UDim2.new(0, 20, 1, -149), UDim2.fromOffset(140, 1), WHITE, 0.88)
local statusLight = frame(sidebar, "ReadyLight", UDim2.new(0, 20, 1, -115), UDim2.fromOffset(6, 6), state.accent, 0, 6)
accent(statusLight, "BackgroundColor3")
accent(label(sidebar, "LS MENU READY", UDim2.new(0, 33, 1, -126), UDim2.fromOffset(140, 26), 11, state.accent, true), "TextColor3")
label(sidebar, "Client interface overlay", UDim2.new(0, 20, 1, -93), UDim2.fromOffset(150, 20), 10, MUTED)
label(sidebar, "拖动顶部 · 点击胶囊展开\n右 Shift / 灵动岛收起", UDim2.new(0, 20, 1, -70), UDim2.fromOffset(145, 36), 10, MUTED).TextWrapped = true
label(sidebar, "ZX SUTURE UI / 3.0 NEO 3D", UDim2.new(0, 20, 1, -26), UDim2.fromOffset(150, 16), 8, MUTED)

local header = frame(panel, "DragHeader", UDim2.fromOffset(174, 0), UDim2.new(1, -174, 0, 49), WHITE, 1)
header.Active = true
label(header, "zx缝合 / LS KERNEL MENU  ·  NEO", UDim2.fromOffset(7, 13), UDim2.new(1, -240, 0, 22), 10, MUTED, true)
local fpsLabel = label(header, "60 FPS / 3D OVERLAY", UDim2.new(1, -213, 0, 14), UDim2.fromOffset(150, 20), 9, MUTED, true)
fpsLabel.TextXAlignment = Enum.TextXAlignment.Right
local minimize = button(header, "−", UDim2.new(1, -52, 0, 12), UDim2.fromOffset(28, 28))
minimize.TextSize = 24
minimize.BackgroundTransparency = 0.7
frame(panel, "HeaderLine", UDim2.fromOffset(183, 49), UDim2.new(1, -205, 0, 1), WHITE, 0.91)
local content = frame(panel, "PageClip", UDim2.fromOffset(180, 59), UDim2.new(1, -201, 1, -77), WHITE, 1)
content.ClipsDescendants = true
local pages = {}
local function page(name)
    local group = make("CanvasGroup", {
        Name = name .. "Transition", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1,
        BorderSizePixel = 0, GroupTransparency = 0, Visible = false,
    }, content)
    local p = make("ScrollingFrame", {
        Name = name, Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, BorderSizePixel = 0,
        ScrollBarThickness = 3, ScrollBarImageColor3 = state.accent,
        ScrollingDirection = Enum.ScrollingDirection.Y, CanvasSize = UDim2.fromOffset(0, 548),
        ElasticBehavior = Enum.ElasticBehavior.WhenScrollable, Visible = true,
    }, group)
    accent(p, "ScrollBarImageColor3")
    pages[#pages + 1] = group
    return p
end
local announcePage = page("Notice")
local scriptsPage = page("Scripts")
local visualPage = page("Visual")
local settingsPage = page("Settings")
local themePage = page("Theme")
local function heading(parent, title, en, description)
    label(parent, title, UDim2.fromOffset(3, 4), UDim2.fromOffset(170, 48), 31, WHITE, true)
    accent(label(parent, en, UDim2.fromOffset(160, 22), UDim2.fromOffset(190, 19), 10, state.accent, true), "TextColor3")
    label(parent, description, UDim2.fromOffset(5, 53), UDim2.new(1, -14, 0, 23), 12, MUTED)
    local line = frame(parent, "HeadingLine", UDim2.fromOffset(5, 85), UDim2.fromOffset(119, 2), state.accent, 0.25, 2)
    accent(line, "BackgroundColor3")
end
heading(themePage, "主题", "THEME", "为整个悬浮窗选择一种新的气氛。")
heading(visualPage, "视觉", "VISUAL", "光影、空间和细节，让界面拥有层次。")
heading(settingsPage, "设置", "SETTINGS", "调整交互手感，找到适合你的节奏。")
heading(scriptsPage, "脚本", "SCRIPTS", "八个汉化脚本 · 卡密授权后点卡片就地加载，按本局游戏自动识别。")

local function card(parent, title, en, pos, size)
    local f = frame(parent, "Card", pos, size, Color3.fromRGB(48, 61, 80), 0.05, 16)
    outline(f, 0.91, 1, false).Color = Color3.fromRGB(183, 211, 217)
    accent(frame(f, "AccentLine", UDim2.fromOffset(12, 17), UDim2.fromOffset(2, 21), state.accent, 0.1, 2), "BackgroundColor3")
    label(f, title, UDim2.fromOffset(23, 12), UDim2.fromOffset(134, 29), 17, WHITE, true)
    accent(label(f, en, UDim2.fromOffset(158, 19), UDim2.new(1, -167, 0, 15), 8, state.accent, true), "TextColor3")
    return f
end
local themeCards, themeChecks = {}, {}
local themeImages = {}
local function portrait(parent, theme)
    local art = frame(parent, "Portrait", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), theme.base, 0)
    make("UIGradient", { Color = ColorSequence.new(theme.accent:Lerp(Color3.new(1, 1, 1), 0.15), theme.base), Rotation = 110 }, art)
    for j = 1, 9 do
        frame(art, "Bokeh", UDim2.fromScale((j * 0.173) % 1, (j * 0.271) % 0.8), UDim2.fromOffset(12 + j * 3, 12 + j * 3), theme.accent, 0.91, 70)
    end
    local hair = frame(art, "Hair", UDim2.fromScale(0.30, 0.08), UDim2.fromScale(0.50, 0.99), theme.hair, 0, 70)
    make("UIGradient", { Color = ColorSequence.new(theme.hair:Lerp(WHITE, 0.25), theme.hair:Lerp(theme.base, 0.4)), Rotation = 85 }, hair)
    frame(art, "Body", UDim2.fromScale(0.30, 0.69), UDim2.fromScale(0.48, 0.47), Color3.fromRGB(43, 53, 69), 0, 45)
    frame(art, "Neck", UDim2.fromScale(0.49, 0.57), UDim2.fromScale(0.12, 0.23), Color3.fromRGB(245, 205, 182), 0, 10)
    frame(art, "Face", UDim2.fromScale(0.375, 0.22), UDim2.fromScale(0.35, 0.46), Color3.fromRGB(255, 224, 207), 0, 55)
    for j = 1, 5 do
        local bang = frame(art, "Fringe", UDim2.fromScale(0.355 + j * 0.052, 0.125), UDim2.fromScale(0.09, 0.28 - (j % 2) * 0.05), theme.hair, 0, 16)
        bang.Rotation = -22 + j * 6
    end
    for _, x in ipairs({0.426, 0.604}) do
        frame(art, "EyeWhite", UDim2.fromScale(x, 0.428), UDim2.fromScale(0.072, 0.078), WHITE, 0, 15)
        frame(art, "Iris", UDim2.fromScale(x + 0.017, 0.436), UDim2.fromScale(0.04, 0.067), theme.accent:Lerp(Color3.fromRGB(79, 57, 71), 0.5), 0, 12)
        frame(art, "Catchlight", UDim2.fromScale(x + 0.026, 0.442), UDim2.fromScale(0.013, 0.02), WHITE, 0, 8)
        frame(art, "Lash", UDim2.fromScale(x - 0.005, 0.423), UDim2.fromScale(0.08, 0.012), Color3.fromRGB(67, 47, 55), 0, 2)
    end
    frame(art, "Mouth", UDim2.fromScale(0.536, 0.575), UDim2.fromScale(0.036, 0.009), Color3.fromRGB(207, 124, 132), 0, 3)
    local bow = frame(art, "Ribbon", UDim2.fromScale(0.465, 0.77), UDim2.fromScale(0.17, 0.09), theme.accent:Lerp(Color3.fromRGB(123, 51, 79), 0.5), 0, 5)
    bow.Rotation = -8
    local img = make("ImageLabel", { Name = "CustomArt", Size = UDim2.fromScale(1, 1), BackgroundTransparency = 1, Image = Config.ThemeImages[theme.key], ScaleType = Enum.ScaleType.Crop, Visible = Config.ThemeImages[theme.key] ~= "" }, art)
    themeImages[#themeImages + 1] = img
    return art
end
for i, th in ipairs(themes) do
    local b = button(themePage, "", UDim2.new((i - 1) / 3, 5, 0, 101), UDim2.new(1 / 3, -14, 0, 148))
    b.Name = th.key
    b.ClipsDescendants = true
    rounded(b, 14)
    portrait(b, th)
    local shade = frame(b, "Shade", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.fromRGB(7, 14, 24), 0)
    make("UIGradient", { Transparency = NumberSequence.new({NumberSequenceKeypoint.new(0, 1), NumberSequenceKeypoint.new(0.45, 0.85), NumberSequenceKeypoint.new(1, 0.12)}), Rotation = 90 }, shade)
    label(b, th.name, UDim2.new(0, 14, 1, -54), UDim2.fromOffset(100, 29), 22, WHITE, true)
    label(b, th.en, UDim2.new(0, 15, 1, -26), UDim2.fromOffset(100, 17), 9, WHITE, true)
    local check = label(b, "✓", UDim2.new(1, -35, 0, 10), UDim2.fromOffset(23, 23), 14, th.accent, true)
    check.TextXAlignment = Enum.TextXAlignment.Center
    check.BackgroundTransparency = 0.3
    check.BackgroundColor3 = themes[i].base
    rounded(check, 20)
    local s = outline(b, i == 1 and 0.05 or 0.85, 1.7, false)
    s.Color = th.accent
    local badge = label(b, "使用中", UDim2.new(1, -65, 1, -30), UDim2.fromOffset(53, 21), 10, th.base, true)
    badge.TextXAlignment = Enum.TextXAlignment.Center
    badge.BackgroundColor3 = th.accent
    badge.BackgroundTransparency = 0
    rounded(badge, 14)
    themeCards[i] = b
    themeChecks[i] = { check, badge, s }
end
local appearance = card(themePage, "外观参数", "APPEARANCE", UDim2.fromOffset(5, 266), UDim2.new(0.5, -11, 0, 277))
local effects = card(themePage, "界面风格", "SKIN / EFFECTS", UDim2.new(0.5, 3, 0, 266), UDim2.new(0.5, -12, 0, 277))

local notify, screenToCanvas
local function setInteractionLock(locked)
    state.uiLocked = locked
    for _, obj in ipairs(root:GetDescendants()) do
        if obj:IsA("ScrollingFrame") then obj.ScrollingEnabled = not locked end
        if obj:IsA("TextBox") then obj.TextEditable = not locked end
    end
end
local function toggle(parent, title, y, initial, callback)
    label(parent, title, UDim2.fromOffset(16, y), UDim2.new(1, -84, 0, 30), 12, WHITE)
    local b = button(parent, "", UDim2.new(1, -63, 0, y + 4), UDim2.fromOffset(43, 23))
    rounded(b, 20)
    local knob = frame(b, "Knob", UDim2.fromOffset(initial and 23 or 3, 3), UDim2.fromOffset(17, 17), WHITE, 0, 20)
    local value = initial
    local function paint(animated)
        local color = value and state.accent or Color3.fromRGB(61, 76, 84)
        if animated then
            tween(b, 0.22, {BackgroundColor3 = color, BackgroundTransparency = value and 0.12 or 0.35})
            tween(knob, 0.32, {Position = UDim2.fromOffset(value and 23 or 3, 3)}, Enum.EasingStyle.Back)
        else b.BackgroundColor3 = color; b.BackgroundTransparency = value and 0.12 or 0.35 end
    end
    paint(false)
    connect(b.Activated, function() value = not value; paint(true); callback(value) end)
    return function(v) value = v; paint(true) end, function() paint(true) end
end
local toggleRefreshers = {}
local function addToggle(parent, title, y, initial, callback)
    local set, refresh = toggle(parent, title, y, initial, callback)
    toggleRefreshers[#toggleRefreshers + 1] = refresh
    return set
end
local activeSlider
local function slider(parent, title, y, low, high, initial, suffix, callback)
    label(parent, title, UDim2.fromOffset(16, y), UDim2.new(1, -96, 0, 24), 11, MUTED, true)
    local number = accent(label(parent, "", UDim2.new(1, -85, 0, y), UDim2.fromOffset(65, 24), 12, state.accent, true), "TextColor3")
    number.TextXAlignment = Enum.TextXAlignment.Right
    local track = frame(parent, "Track", UDim2.fromOffset(17, y + 33), UDim2.new(1, -38, 0, 4), WHITE, 0.88, 6)
    local fill = accent(frame(track, "Fill", UDim2.fromScale(0, 0), UDim2.fromScale(0.5, 1), state.accent, 0, 6), "BackgroundColor3")
    local knob = accent(frame(track, "Handle", UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(11, 11), state.accent, 0, 12), "BackgroundColor3")
    knob.AnchorPoint = Vector2.new(0.5, 0.5)
    outline(knob, 0.55, 3)
    local hit = button(parent, "", UDim2.fromOffset(8, y + 19), UDim2.new(1, -21, 0, 32))
    hit.BackgroundTransparency = 1
    local function set(v, animate)
        v = math.clamp(v, low, high)
        local p = (v - low) / (high - low)
        number.Text = tostring(math.floor(v + 0.5)) .. (suffix or "")
        if animate then
            tween(fill, 0.1, {Size = UDim2.fromScale(p, 1)})
            tween(knob, 0.1, {Position = UDim2.fromScale(p, 0.5)})
        else fill.Size = UDim2.fromScale(p, 1); knob.Position = UDim2.fromScale(p, 0.5) end
    end
    local function update(x, y)
        if screenToCanvas then
            local point = screenToCanvas(x, y)
            if not point then return end
            x = point.X
        end
        local p = math.clamp((x - track.AbsolutePosition.X) / math.max(1, track.AbsoluteSize.X), 0, 1)
        local v = math.floor(low + p * (high - low) + 0.5)
        set(v, true)
        callback(v)
    end
    connect(hit.InputBegan, function(input)
        if state.uiLocked then return end
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            activeSlider = {input = input, update = update}
            update(input.Position.X, input.Position.Y)
        end
    end)
    set(initial, false)
    return function(v) set(v, true) end
end

label(appearance, "强调色", UDim2.fromOffset(17, 55), UDim2.fromOffset(68, 26), 12, MUTED, true)
local swatches = {}
for i, c in ipairs({ Color3.fromRGB(117, 250, 211), Color3.fromRGB(91, 220, 177), Color3.fromRGB(184, 255, 229) }) do
    local b = button(appearance, "", UDim2.fromOffset(92 + (i - 1) * 37, 57), UDim2.fromOffset(23, 23))
    b.BackgroundColor3 = c
    b.BackgroundTransparency = 0
    rounded(b, 20)
    swatches[i] = b
end
local applyAccent, applyTheme, updateFit
local setScale = slider(appearance, "菜单大小", 102, 35, 160, 100, "%", function(v) state.scale = v / 100; if updateFit then updateFit() end end)
local setFont = slider(appearance, "字体大小", 155, 85, 120, 100, "%", function(v)
    state.font = v / 100
    for _, entry in ipairs(textNodes) do if entry[1].Parent then entry[1].TextSize = math.max(12, entry[2] * state.font) end end
end)
local setOpacity = slider(appearance, "菜单不透明度", 208, 55, 100, 94, "%", function(v) state.opacity = v / 100; panel.BackgroundTransparency = 1 - state.opacity end)
local glassTab = button(effects, "玻璃", UDim2.fromOffset(17, 55), UDim2.new(0.5, -20, 0, 28))
local solidTab = button(effects, "暗夜全息", UDim2.new(0.5, 2, 0, 55), UDim2.new(0.5, -20, 0, 28))
local skinIndicator = outline(glassTab, 0.35)
local function skin(glass)
    state.glass = glass
    tween(glassTab, 0.25, {BackgroundTransparency = glass and 0.3 or 0.85})
    tween(solidTab, 0.25, {BackgroundTransparency = glass and 0.85 or 0.3})
    skinIndicator.Parent = glass and glassTab or solidTab
    tween(viewport, 0.4, {ImageTransparency = glass and 0.58 or 0.86})
    notify(glass and "已切换玻璃质感" or "已切换暗夜全息")
end
connect(glassTab.Activated, function() skin(true) end)
connect(solidTab.Activated, function() skin(false) end)
label(effects, "柔和辉光 · 立体景深 · 流畅过渡", UDim2.fromOffset(17, 88), UDim2.new(1, -34, 0, 25), 10, MUTED)
local setDepth = addToggle(effects, "3D 立体", 125, true, function(v)
    state.depth = v
    viewport.Visible = v
    edge.Visible = v
    depthLabel.Text = v and "3D 渲染 · 已开启" or "3D 渲染 · 已关闭"
end)
local setRain = addToggle(effects, "下雨特效", 170, false, function(v) state.rain = v; for _, d in ipairs(rain) do d.node.Visible = v end end)
label(effects, "真实 3D 背景 / 拖动视差 / 弹簧动效\n动画跟随设备实际刷新率", UDim2.fromOffset(17, 215), UDim2.new(1, -30, 0, 44), 10, MUTED).TextWrapped = true

local spaceCard = card(visualPage, "空间效果", "SPATIAL", UDim2.fromOffset(5, 104), UDim2.new(0.5, -11, 0, 265))
local previewCard = card(visualPage, "动态预览", "LIVE PREVIEW", UDim2.new(0.5, 3, 0, 104), UDim2.new(0.5, -12, 0, 265))
local setParticles = addToggle(spaceCard, "悬浮微粒", 59, true, function(v)
    state.particles = v
    for _, d in ipairs(particles) do d.node.Visible = v end
end)
local setFollow = addToggle(spaceCard, "按住滑动倾斜", 105, true, function(v) state.follow = v end)
state.follow = true
local setGlow = addToggle(spaceCard, "边缘辉光", 151, true, function(v) tween(border, 0.3, {Transparency = v and 0.22 or 0.9}) end)
local setMotion = slider(spaceCard, "动画速度", 199, 60, 150, 100, "%", function(v) state.motion = 100 / v end)
local previewBox = frame(previewCard, "MiniStage", UDim2.fromOffset(16, 55), UDim2.new(1, -32, 0, 155), Color3.fromRGB(7, 17, 23), 0.22, 12)
outline(previewBox, 0.86)
local miniRing = accent(frame(previewBox, "Orbit", UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(100, 100), state.accent, 1, 100), "BackgroundColor3")
miniRing.AnchorPoint = Vector2.new(0.5, 0.5)
outline(miniRing, 0.55, 1.2)
local miniTile = accent(frame(previewBox, "GlassTile", UDim2.fromScale(0.5, 0.5), UDim2.fromOffset(66, 66), state.accent, 0.8, 15), "BackgroundColor3")
miniTile.AnchorPoint = Vector2.new(0.5, 0.5)
outline(miniTile, 0.2)
local miniText = label(miniTile, "A", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), 34, WHITE, true)
miniText.TextXAlignment = Enum.TextXAlignment.Center
label(previewCard, "按住空白处滑动，松手回正", UDim2.fromOffset(16, 221), UDim2.new(1, -32, 0, 24), 11, MUTED).TextXAlignment = Enum.TextXAlignment.Center
local infoCard = card(visualPage, "交互说明", "INTERACTION", UDim2.fromOffset(5, 385), UDim2.new(1, -14, 0, 150))
label(infoCard, "拖动顶部标题栏移动窗口；点击顶部胶囊收起与展开。\n空白处快速滑动倾斜；停住长按后滑动移动窗口。\n拖动四边或四角缩放窗口，按钮与滑块保持独立操作。", UDim2.fromOffset(20, 54), UDim2.new(1, -40, 0, 78), 12, MUTED).TextWrapped = true

local controls = card(settingsPage, "窗口交互", "WINDOW", UDim2.fromOffset(5, 104), UDim2.new(1, -14, 0, 151))
label(controls, "显示 / 隐藏", UDim2.fromOffset(18, 56), UDim2.fromOffset(200, 26), 12, WHITE)
local keyPill = button(controls, "RIGHT SHIFT", UDim2.new(1, -158, 0, 55), UDim2.fromOffset(137, 28))
connect(keyPill.Activated, function() notify("电脑按右 Shift；手机点击顶部灵动岛") end)
local resetPosition = button(controls, "窗口居中", UDim2.fromOffset(18, 99), UDim2.fromOffset(132, 30))
local resetStyle = button(controls, "恢复默认外观", UDim2.fromOffset(162, 99), UDim2.fromOffset(153, 30))
local imageCard = card(settingsPage, "主题图片", "CUSTOM IMAGE", UDim2.fromOffset(5, 270), UDim2.new(1, -14, 0, 155))
label(imageCard, "为当前主题填入 Roblox 图片资源 ID", UDim2.fromOffset(18, 48), UDim2.new(1, -36, 0, 26), 12, MUTED)
local imageInput = rounded(make("TextBox", {
    Position = UDim2.fromOffset(18, 84), Size = UDim2.new(1, -147, 0, 37),
    BackgroundColor3 = Color3.fromRGB(9, 18, 27), BackgroundTransparency = 0.2,
    BorderSizePixel = 0, Text = "", PlaceholderText = "rbxassetid://... 或数字 ID",
    PlaceholderColor3 = MUTED, TextColor3 = WHITE, TextSize = 12, Font = Enum.Font.Gotham,
    ClearTextOnFocus = false, TextXAlignment = Enum.TextXAlignment.Left,
}, imageCard), 9)
make("UIPadding", { PaddingLeft = UDim.new(0, 12), PaddingRight = UDim.new(0, 10) }, imageInput)
outline(imageInput, 0.85)
local applyImage = button(imageCard, "应用图片", UDim2.new(1, -117, 0, 84), UDim2.fromOffset(98, 37))
connect(applyImage.Activated, function()
    local text = imageInput.Text:match("^%s*(.-)%s*$")
    local id = text:match("^rbxassetid://(%d+)$") or text:match("^(%d+)$")
    if text ~= "" and not id then notify("请输入数字图片 ID 或 rbxassetid://ID"); return end
    local img = themeImages[state.theme]
    img.Image = id and ("rbxassetid://" .. id) or ""
    img.Visible = id ~= nil
    notify(id and "图片已应用；资源需要允许当前体验访问" or "已恢复内置主题插画")
end)
local exitCard = card(settingsPage, "会话", "SESSION", UDim2.fromOffset(5, 440), UDim2.new(1, -14, 0, 98))
label(exitCard, "关闭后重新执行脚本即可恢复", UDim2.fromOffset(18, 51), UDim2.new(1, -200, 0, 27), 11, MUTED)
local exitButton = button(exitCard, "卸载界面", UDim2.new(1, -147, 0, 49), UDim2.fromOffset(127, 30))
connect(exitButton.Activated, destroy)

local island = rounded(make("TextButton", {
    Name = "DynamicIsland", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 16),
    Size = UDim2.fromOffset(164, 28), BackgroundColor3 = Color3.fromRGB(20, 29, 36),
    BackgroundTransparency = 0.02, BorderSizePixel = 0, Text = "", AutoButtonColor = false, ZIndex = 20,
}, gui), 14)
local islandScale = make("UIScale", { Scale = 1 }, island)
outline(island, 0.6)
local islandDot = accent(frame(island, "LiveDot", UDim2.fromOffset(11, 11), UDim2.fromOffset(6, 6), state.accent, 0, 8), "BackgroundColor3")
local islandTitle = label(island, "zx缝合", UDim2.fromOffset(26, 3), UDim2.fromOffset(63, 22), 10, WHITE, true)
local islandStatus = accent(label(island, "展开", UDim2.new(1, -42, 0, 3), UDim2.fromOffset(32, 22), 10, state.accent, true), "TextColor3")
islandStatus.TextXAlignment = Enum.TextXAlignment.Right
local bars = {}
for i = 1, 4 do
    local b = accent(frame(island, "Wave", UDim2.fromOffset(88 + i * 4, 10), UDim2.fromOffset(2, 8), state.accent, 0.1, 2), "BackgroundColor3")
    bars[#bars + 1] = b
end
local toast = rounded(make("CanvasGroup", {
    Name = "IslandToast", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 53),
    Size = UDim2.fromOffset(310, 32), BackgroundColor3 = Color3.fromRGB(30, 42, 54),
    BorderSizePixel = 0, GroupTransparency = 1, Visible = false, ZIndex = 22,
}, gui), 16)
outline(toast, 0.65)
accent(frame(toast, "Dot", UDim2.fromOffset(13, 13), UDim2.fromOffset(6, 6), state.accent, 0, 6), "BackgroundColor3")
local toastText = label(toast, "", UDim2.fromOffset(27, 0), UDim2.new(1, -38, 1, 0), 11, WHITE)
local toastSerial = 0
notify = function(text)
    if not alive then return end
    toastSerial = toastSerial + 1
    local token = toastSerial
    toast.Visible = true
    toastText.Text = text
    toast.Position = UDim2.new(0.5, 0, 0, 47)
    tween(toast, 0.32, {GroupTransparency = 0, Position = UDim2.new(0.5, 0, 0, 53)})
    tween(island, 0.36, {Size = UDim2.fromOffset(180, 28)}, Enum.EasingStyle.Back)
    task.delay(2.6, function()
        if not alive or token ~= toastSerial then return end
        local fadeDuration = 0.25 * state.motion
        tween(toast, 0.25, {GroupTransparency = 1, Position = UDim2.new(0.5, 0, 0, 47)})
        tween(island, 0.4, {Size = UDim2.fromOffset(164, 28)}, Enum.EasingStyle.Back)
        task.delay(fadeDuration + 0.04, function() if alive and token == toastSerial then toast.Visible = false end end)
    end)
end
API.Notify = notify

--============================================================
-- ④ 脚本库：八个汉化脚本缝合入口 + 本局游戏自动识别
--============================================================
local SUTURE_RAW = "https://ghproxy.net/https://raw.githubusercontent.com/qq122565661/dsh-lua/main/lua/%s"
local SUTURE_MIRROR = "https://raw.githubusercontent.com/qq122565661/dsh-lua/main/lua/%s"
local SUTURE = {
    {
        cn = "射箭打动物", en = "SHOOT ARROWS FOR ANIMALS", hub = "AVANTRIX LOADER",
        desc = "自动射箭 · 瞬间射击 · 自动训练 · 自动买弓", file = "shoot-arrows-avantrix", lite = "shoot-lite",
        gameId = 10774784939, placeId = 128749725449995,
    },
    {
        cn = "狙击动物", en = "SNIPE FOR ANIMALS", hub = "MYSTRIX HUB",
        desc = "瞬间狙杀 · 自动刷 · 自动训练 · 自动任务", file = "mystrix-hanhua", lite = "mystrix-lite2",
        gameId = 10776692342, placeId = 134649509355224,
    },
    {
        cn = "蜘蛛臂偷蛋", en = "STEAL WITH SPIDER ARMS", hub = "SORANESS HUB",
        desc = "自动偷蛋 · 自动砸开 · 自动孵化 · 自动装备", file = "soraness-spiderarms-cn", lite = "soraness-lite2",
        gameId = 10776408857, placeId = 120413462077800,
    },
    {
        cn = "把蛋扔进太空", en = "THROW AN EGG INTO SPACE", hub = "AKKIWI HUB",
        desc = "自动投掷 · 自动卖 · 自动升级 · 自动每日", file = "akkiwi-egg-cn", lite = "akkiwi-lite",
        gameId = 10775691788, placeId = 128516664027669,
    },
    {
        cn = "偷蛋 Sena Hub", en = "STEAL AN EGG · SENA", hub = "SENA HUB",
        desc = "自动偷蛋 · 自动孵化 · 自动卖 · 变异/钓鱼", file = "sena-70shot2f", lite = "sena-lite2",
        gameId = 10563114921, placeId = 107778070777162,
    },
    {
        cn = "偷蛋 Bigfroot", en = "STEAL AN EGG · BIGFROOT", hub = "BIGFROOT HUB",
        desc = "自动偷蛋 · 自动孵化 · 自动卖 · 任务/宠物", file = "bigfroot-hanhua", lite = "bf-lite",
        gameId = 10563114921, placeId = 107778070777162,
    },
    {
        cn = "给动物投喂食物", en = "THROW FOOD FOR ANIMALS", hub = "ADONIS HUB",
        desc = "自动投喂 · 自动训练 · 自动升级 · 活动", file = "adonis-hanhua", lite = "adonis-lite2",
        gameId = 10766972131, placeId = 120219252362013,
    },
    {
        cn = "偷蛋 Venyx", en = "STEAL AN EGG · VENYX", hub = "VENYX HUB",
        desc = "自动偷蛋 · 蛋预测 · 自动运送 · 图鉴补齐", file = "venyx-hanhua", lite = "venyx-lite",
        gameId = 10563114921, placeId = 107778070777162,
    },
}
-- 优先加载 lite（明文、无混淆 VM、事件批量翻译），失败再退回旧混淆版
for _, item in ipairs(SUTURE) do
    item.url = string.format(SUTURE_RAW, item.lite .. ".lua")
    item.mirror = string.format(SUTURE_MIRROR, item.lite .. ".lua")
    item.fallback = string.format(SUTURE_RAW, item.file .. ".min.lua")
    item.fallbackMirror = string.format(SUTURE_MIRROR, item.file .. ".min.lua")
end
API.Suture = SUTURE

local function matchGames()
    local set, first = {}, nil
    for i, item in ipairs(SUTURE) do
        if game.GameId == item.gameId or game.PlaceId == item.placeId then
            set[i] = true
            if not first then first = i end
        end
    end
    return set, first
end
local matchSet, detectedIndex = matchGames()
API.DetectedScript = detectedIndex
API.DetectedAll = matchSet
API.MatchNow = function()
    local set, first = matchGames()
    return set, first
end

local detectStrip = frame(scriptsPage, "Detect", UDim2.fromOffset(5, 100), UDim2.new(1, -14, 0, 54), Color3.fromRGB(39, 53, 70), 0.18, 14)
outline(detectStrip, 0.9, 1, false)
local detectDot = accent(frame(detectStrip, "Live", UDim2.fromOffset(16, 23), UDim2.fromOffset(8, 8), state.accent, 0, 5), "BackgroundColor3")
label(detectStrip,
    detectedIndex and ("已识别 · " .. SUTURE[detectedIndex].cn .. "（" .. SUTURE[detectedIndex].en .. "）")
        or "未匹配到名单内游戏 · 手动点卡片也能加载",
    UDim2.fromOffset(34, 13), UDim2.new(1, -152, 0, 28), 12, WHITE)
local detectTag = accent(label(detectStrip, "AUTO DETECT", UDim2.new(1, -132, 0, 17), UDim2.fromOffset(116, 20), 9, state.accent, true), "TextColor3")
detectTag.TextXAlignment = Enum.TextXAlignment.Right

local sutureBusy = false
local function runSuture(index)
    local item = SUTURE[index]
    if not item then return end
    if _G.ZXSutureGate and not _G.ZXSutureGate() then notify("卡密未激活 · 先在验证窗口解锁") return end
    if sutureBusy then notify("上一个脚本还在加载，稍等一拍"); return end
    sutureBusy = true
    notify("正在加载 · " .. item.cn)
    task.spawn(function()
        local ok, lastErr = false, nil
        for _, url in ipairs({ item.url, item.mirror, item.fallback, item.fallbackMirror }) do
            ok, lastErr = pcall(function()
                local body = game:HttpGet(url)
                if type(body) ~= "string" or #body < 64 then error("返回内容异常") end
                local chunk = loadstring(body)
                if type(chunk) ~= "function" then error("编译失败") end
                chunk()
            end)
            if ok then break end
        end
        sutureBusy = false
        if ok then
            notify("已加载 · " .. item.cn .. "  " .. item.hub)
        else
            notify("加载失败 · " .. item.cn .. " · 检查 HttpGet 与网络")
            warn("[缝合] " .. item.file .. " 失败: " .. tostring(lastErr))
        end
    end)
end
local copySuture
API.LoadScript = function(index) runSuture(index) end
API.CopyScript = function(index) if copySuture then copySuture(index) end end

copySuture = function(index)
    local item = SUTURE[index]
    if not item then return end
    local ok = pcall(function()
        setclipboard('loadstring(game:HttpGet("' .. item.url .. '"))()')
    end)
    notify(ok and ("已复制加载行 · " .. item.cn) or "执行器不支持剪贴板，请手动复制")
end

local function sutureCard(index, pos)
    local item = SUTURE[index]
    local c = frame(scriptsPage, "Script" .. index, pos, UDim2.new(0.5, -11, 0, 176), Color3.fromRGB(48, 61, 80), 0.05, 16)
    outline(c, 0.91, 1, false).Color = Color3.fromRGB(183, 211, 217)
    accent(frame(c, "AccentLine", UDim2.fromOffset(12, 17), UDim2.fromOffset(2, 21), state.accent, 0.1, 2), "BackgroundColor3")
    label(c, string.format("%02d", index) .. "   " .. item.cn, UDim2.fromOffset(23, 10), UDim2.new(1, -112, 0, 27), 16, WHITE, true)
    accent(label(c, item.en, UDim2.fromOffset(23, 37), UDim2.new(1, -40, 0, 14), 8, state.accent, true), "TextColor3")
    local desc = label(c, item.desc, UDim2.fromOffset(23, 57), UDim2.new(1, -44, 0, 34), 11, MUTED)
    desc.TextWrapped = true

    local live = matchSet[index] == true
    local badge = label(c, live and "本局游戏" or "未匹配", UDim2.new(1, -86, 0, 13), UDim2.fromOffset(64, 20), 8, live and themes[state.theme].base or MUTED, true)
    badge.TextXAlignment = Enum.TextXAlignment.Center
    badge.BackgroundColor3 = live and state.accent or Color3.fromRGB(36, 48, 60)
    badge.BackgroundTransparency = live and 0 or 0.25
    rounded(badge, 10)

    label(c, item.hub, UDim2.fromOffset(23, 96), UDim2.new(1, -40, 0, 16), 9, MUTED, true)

    local copy = button(c, "复制链接", UDim2.fromOffset(23, 130), UDim2.fromOffset(82, 34))
    copy.TextSize = 11
    copy.BackgroundTransparency = 0.72
    connect(copy.Activated, function() copySuture(index) end)

    local run = button(c, live and "加载本局" or "加载脚本", UDim2.new(1, -111, 0, 130), UDim2.fromOffset(88, 34))
    run.TextSize = 12
    run.BackgroundTransparency = 0.15
    if live then
        run.BackgroundColor3 = state.accent
        run.TextColor3 = themes[state.theme].base
    end
    connect(run.Activated, function() runSuture(index) end)

    if live then
        accents[#accents + 1] = {badge, "BackgroundColor3"}
        accents[#accents + 1] = {run, "BackgroundColor3"}
    end

    connect(copy.MouseEnter, function() tween(copy, 0.2, {BackgroundTransparency = 0.5}) end)
    connect(copy.MouseLeave, function() tween(copy, 0.22, {BackgroundTransparency = 0.72}) end)
    connect(run.MouseEnter, function() tween(run, 0.2, {BackgroundTransparency = live and 0 or 0.02}) end)
    connect(run.MouseLeave, function() tween(run, 0.22, {BackgroundTransparency = 0.15}) end)
    return c
end

local suturePositions = {
    UDim2.fromOffset(5, 166), UDim2.new(0.5, 3, 0, 166),
    UDim2.fromOffset(5, 352), UDim2.new(0.5, 3, 0, 352),
    UDim2.fromOffset(5, 538), UDim2.new(0.5, 3, 0, 538),
    UDim2.fromOffset(5, 724), UDim2.new(0.5, 3, 0, 724),
    UDim2.fromOffset(5, 910), UDim2.new(0.5, 3, 0, 910),
}
for i = 1, #SUTURE do sutureCard(i, suturePositions[i]) end
scriptsPage.CanvasSize = UDim2.fromOffset(0, 1098)

applyAccent = function(color)
    state.accent = color
    for _, entry in ipairs(accents) do if entry[1].Parent then tween(entry[1], 0.4, {[entry[2]] = color}) end end
    for _, s in ipairs(strokes) do if s.Parent then tween(s, 0.4, {Color = color}) end end
    for _, p in ipairs(crystalParts) do tween(p, 0.45, {Color = color}) end
    for _, ring in ipairs(rings) do for _, part in ipairs(ring:GetChildren()) do part.Color = color end end
    for _, refresh in ipairs(toggleRefreshers) do refresh() end
end
applyTheme = function(index, silent)
    state.theme = index
    applyAccent(themes[index].accent)
    tween(panel, 0.45, {BackgroundColor3 = themes[index].base})
    for i, entry in ipairs(themeChecks) do
        entry[1].Text = i == index and "✓" or ""
        entry[2].Visible = i == index
        tween(entry[3], 0.35, {Transparency = i == index and 0.05 or 0.85})
    end
    imageInput.Text = themeImages[index].Image
    if not silent then notify("已切换到" .. themes[index].name .. "主题") end
end
for i, b in ipairs(themeCards) do
    connect(b.Activated, function() applyTheme(i) end)
    connect(b.MouseEnter, function() tween(b, 0.28, {Rotation = state.depth and -0.8 or 0}) end)
    connect(b.MouseLeave, function() tween(b, 0.3, {Rotation = 0}) end)
end
for _, b in ipairs(swatches) do connect(b.Activated, function() applyAccent(b.BackgroundColor3); notify("强调色已更新") end) end

local transitionSerial = 0
local function switchPage(index, instant)
    if index == state.page and not instant then return end
    local previous = state.page
    state.page = index
    transitionSerial = transitionSerial + 1
    local token = transitionSerial
    local direction = index >= previous and 1 or -1
    tween(selection, 0.45, {Position = UDim2.fromOffset(10, 142 + (index - 1) * 48)}, Enum.EasingStyle.Quint)
    for i, title in ipairs(navLabels) do tween(title, 0.25, {TextColor3 = i == index and state.accent or WHITE}) end
    local old, nextPage = pages[previous], pages[index]
    for i, p in ipairs(pages) do if i ~= index and i ~= previous then p.Visible = false end end
    if instant or previous == index then
        for i, p in ipairs(pages) do p.Visible = i == index; p.Position = UDim2.fromScale(0, 0); p.GroupTransparency = 0 end
        return
    end
    nextPage.Visible = true
    nextPage.Position = UDim2.fromOffset(direction * 80, 8)
    nextPage.GroupTransparency = 1
    tween(nextPage, 0.48, {Position = UDim2.fromOffset(0, 0), GroupTransparency = 0})
    tween(old, 0.3, {Position = UDim2.fromOffset(-direction * 100, -3), GroupTransparency = 1})
    task.delay(0.31 * state.motion, function()
        if alive and transitionSerial == token and state.page ~= previous then old.Visible = false end
    end)
    -- The incoming page is rendered above the outgoing one during rapid navigation.
    nextPage.ZIndex = 3
    old.ZIndex = 2
end
for i, b in ipairs(navButtons) do connect(b.Activated, function() switchPage(i) end) end
API.SelectPage = function(index) if not state.uiLocked and type(index) == "number" and pages[index] then switchPage(index) end end

surfacePart = make("Part", {
    Name = "AetherPerspectiveSurface", Anchored = true, CanCollide = false,
    CanTouch = false, CanQuery = true, CastShadow = false, Transparency = 1,
    Size = Vector3.new(9.8, 6.24, 0.01),
}, workspace)
surfaceGui = make("SurfaceGui", {
    Name = "AetherPerspectiveCanvas", Adornee = surfacePart, Face = Enum.NormalId.Back,
    ResetOnSpawn = false,
    SizingMode = Enum.SurfaceGuiSizingMode.FixedSize, CanvasSize = Vector2.new(980 * renderDensity, 624 * renderDensity),
    AlwaysOnTop = true, LightInfluence = 0, Active = true,
    ZIndexBehavior = Enum.ZIndexBehavior.Sibling, Enabled = false,
}, playerGui)
local function setDensity(d, hold)
    d = math.clamp(d, 0.8, densityCeiling)
    if math.abs(d - renderDensity) < 0.01 then return end
    renderDensity = d
    rootScale.Scale = d
    if surfaceGui then surfaceGui.CanvasSize = Vector2.new(math.floor(980 * d), math.floor(624 * d)) end
    densityCooldown = hold or 2.5
end
API.SetDensity = setDensity
root.Parent = surfaceGui
root.Position = UDim2.fromScale(0.5, 0.5)
rootScale.Scale = renderDensity
screenToCanvas = function(x, y)
    local currentCamera = workspace.CurrentCamera
    if not currentCamera then return end
    local ray = currentCamera:ScreenPointToRay(x, y)
    local normal = surfacePart.CFrame.LookVector
    local denominator = ray.Direction:Dot(normal)
    if math.abs(denominator) < 0.0001 then return end
    local faceCenter = surfacePart.Position - normal * (surfacePart.Size.Z / 2)
    local distance = (faceCenter - ray.Origin):Dot(normal) / denominator
    if distance <= 0 then return end
    local hit = surfacePart.CFrame:PointToObjectSpace(ray.Origin + ray.Direction * distance)
    return Vector2.new((hit.X / surfacePart.Size.X + 0.5) * 980 * renderDensity, (0.5 - hit.Y / surfacePart.Size.Y) * 624 * renderDensity)
end

local targetFit, openAmount, openVelocity, targetOpen = 1, 0, 0, 0
local position = Vector2.new(0, 0)
local tilt, tiltVelocity = Vector2.new(0, 0), Vector2.new(0, 0)
local drag, tiltGesture, resizeGesture
local function screenSize()
    return gui.AbsoluteSize
end
local function clampPosition(p)
    local size = screenSize()
    local half = Vector2.new(980 * targetFit / 2, 624 * targetFit / 2)
    local minX, maxX = half.X + 8, size.X - half.X - 8
    local minY, maxY = half.Y + 68, size.Y - half.Y - 8
    if maxX < minX then minX = size.X / 2; maxX = minX end
    if maxY < minY then minY = size.Y / 2 + 24; maxY = minY end
    return Vector2.new(math.clamp(p.X, minX, maxX), math.clamp(p.Y, minY, maxY))
end
updateFit = function()
    local size = screenSize()
    if size.X < 1 or size.Y < 1 then return end
    local available = math.min((size.X - 28) / 980, (size.Y - 100) / 624, 1.15)
    targetFit = math.max(0.1, math.min(available * state.scale, (size.X - 24) / (980 * 1.07), (size.Y - 86) / (624 * 1.07)))
    islandScale.Scale = math.min(1, size.X / 370)
    position = clampPosition(position.Magnitude == 0 and Vector2.new(size.X / 2, size.Y / 2 + 24) or position)
end
connect(gui:GetPropertyChangedSignal("AbsoluteSize"), updateFit)
updateFit()

local function setOpen(value)
    if not alive or state.uiLocked then return end
    state.open = value
    targetOpen = value and 1 or 0
    if value then root.Visible = true; surfaceGui.Enabled = true end
    if not value then tiltGesture = nil; drag = nil; resizeGesture = nil; activeSlider = nil end
    islandStatus.Text = value and "收起" or "展开"
    islandTitle.Text = "zx缝合"
    tween(island, 0.4, {BackgroundColor3 = value and Color3.fromRGB(29, 44, 50) or Color3.fromRGB(20, 29, 36)}, Enum.EasingStyle.Quint)
end
API.Toggle = function() setOpen(not state.open) end
API.Open = function() setOpen(true) end
API.Close = function() setOpen(false) end
connect(island.Activated, API.Toggle)
connect(minimize.Activated, API.Close)
connect(Input.InputBegan, function(input, processed)
    if not processed and not Input:GetFocusedTextBox() and input.KeyCode == Config.ToggleKey then API.Toggle() end
end)
connect(Input.InputBegan, function(input)
    if not state.open or state.uiLocked or tiltGesture or drag or resizeGesture or activeSlider or openAmount < 0.98 then return end
    if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
    local point = screenToCanvas(input.Position.X, input.Position.Y)
    if not point or point.X < 0 or point.X > 980 * renderDensity or point.Y < 50 * renderDensity or point.Y > 624 * renderDensity then return end
    for _, obj in ipairs(root:GetDescendants()) do
        if obj:IsA("GuiButton") or obj:IsA("TextBox") or (obj:IsA("ScrollingFrame") and obj.AbsoluteCanvasSize.Y > obj.AbsoluteSize.Y + 1) then
            local visible, ancestor = true, obj
            while ancestor and ancestor ~= root do
                if ancestor:IsA("GuiObject") and not ancestor.Visible then visible = false; break end
                ancestor = ancestor.Parent
            end
            local pos, size = obj.AbsolutePosition, obj.AbsoluteSize
            local hitPoint = point
            if visible and hitPoint.X >= pos.X and hitPoint.X <= pos.X + size.X and hitPoint.Y >= pos.Y and hitPoint.Y <= pos.Y + size.Y then return end
        end
    end
    tiltGesture = {input = input, start = Vector2.new(input.Position.X, input.Position.Y), delta = Vector2.new(0, 0), active = false, age = 0}
end)
connect(header.InputBegan, function(input)
    if state.uiLocked or resizeGesture then return end
    local point = screenToCanvas(input.Position.X, input.Position.Y)
    if point and (point.X < 14 * renderDensity or point.X > 966 * renderDensity or point.Y < 14 * renderDensity) then return end
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        tiltGesture = nil
        drag = {input = input, start = Vector2.new(input.Position.X, input.Position.Y), origin = position}
    end
end)
local resizeZones = {
    {name = "TopLeft", x = -1, y = -1, pos = UDim2.fromOffset(0, 0), size = UDim2.fromOffset(30, 30)},
    {name = "TopRight", x = 1, y = -1, pos = UDim2.new(1, -30, 0, 0), size = UDim2.fromOffset(30, 30)},
    {name = "BottomLeft", x = -1, y = 1, pos = UDim2.new(0, 0, 1, -30), size = UDim2.fromOffset(30, 30)},
    {name = "BottomRight", x = 1, y = 1, pos = UDim2.new(1, -30, 1, -30), size = UDim2.fromOffset(30, 30)},
    {name = "Left", x = -1, y = 0, pos = UDim2.fromOffset(0, 30), size = UDim2.new(0, 14, 1, -60)},
    {name = "Right", x = 1, y = 0, pos = UDim2.new(1, -14, 0, 30), size = UDim2.new(0, 14, 1, -60)},
    {name = "Top", x = 0, y = -1, pos = UDim2.fromOffset(30, 0), size = UDim2.new(1, -60, 0, 14)},
    {name = "Bottom", x = 0, y = 1, pos = UDim2.new(0, 30, 1, -14), size = UDim2.new(1, -60, 0, 14)},
}
for _, zone in ipairs(resizeZones) do
    local hit = button(shell, "", zone.pos, zone.size)
    hit.Name = "Resize" .. zone.name
    hit.BackgroundTransparency = 1
    hit.ZIndex = 10
    connect(hit.InputBegan, function(input)
        if not state.open or state.uiLocked or resizeGesture or drag or activeSlider or openAmount < 0.98 then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 and input.UserInputType ~= Enum.UserInputType.Touch then return end
        tiltGesture, drag = nil, nil
        tilt, tiltVelocity = Vector2.new(0, 0), Vector2.new(0, 0)
        resizeGesture = {
            input = input, start = Vector2.new(input.Position.X, input.Position.Y),
            last = Vector2.new(input.Position.X, input.Position.Y), started = false,
            x = zone.x, y = zone.y,
        }
    end)
end
local function updateResize(input)
    if resizeGesture and (input == resizeGesture.input or (resizeGesture.input.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
        local gesture = resizeGesture
        local point = Vector2.new(input.Position.X, input.Position.Y)
        local delta = point - gesture.last
        gesture.last = point
        if delta.Magnitude > 240 then gesture.start = point; return end
        if not gesture.started then
            if (point - gesture.start).Magnitude < 7 then return end
            gesture.started = true
            delta = point - gesture.start
        end
        local axis = Vector2.new(gesture.x * 980, gesture.y * 624)
        local change = delta:Dot(axis) / axis:Dot(axis)
        local size = screenSize()
        local available = math.min((size.X - 28) / 980, (size.Y - 100) / 624, 1.15)
        local limit = math.min(available * 1.6, (size.X - 24) / (980 * 1.07), (size.Y - 86) / (624 * 1.07))
        local previous = targetFit
        local minimum = math.min(limit, math.max(0.1, available * 0.35))
        targetFit = math.clamp(previous + change, minimum, limit)
        local difference = targetFit - previous
        position = clampPosition(position + Vector2.new(gesture.x * 490 * difference, gesture.y * 312 * difference))
        state.scale = targetFit / math.max(0.1, available)
        setScale(state.scale * 100)
        return true
    end
end
connect(Input.InputChanged, function(input)
    if updateResize(input) then return end
    if tiltGesture and (input == tiltGesture.input or (tiltGesture.input.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
        local delta = Vector2.new(input.Position.X, input.Position.Y) - tiltGesture.start
        if not tiltGesture.active and state.depth and state.follow and delta.Magnitude >= 3 then
            tiltGesture.active = true
            setInteractionLock(true)
        end
        if tiltGesture.active then tiltGesture.delta = delta end
    end
    if activeSlider and (input == activeSlider.input or (activeSlider.input.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
        activeSlider.update(input.Position.X, input.Position.Y)
    end
    if drag and (input == drag.input or (drag.input.UserInputType == Enum.UserInputType.MouseButton1 and input.UserInputType == Enum.UserInputType.MouseMovement)) then
        local point = Vector2.new(input.Position.X, input.Position.Y)
        position = clampPosition(drag.origin + point - drag.start)
    end
end)
connect(Input.InputEnded, function(input)
    if resizeGesture and input == resizeGesture.input then updateResize(input); resizeGesture = nil end
    if tiltGesture and input == tiltGesture.input then tiltGesture = nil end
    if drag and input == drag.input then drag = nil end
    if activeSlider and input == activeSlider.input then activeSlider = nil end
end)
connect(Input.WindowFocusReleased, function()
    drag = nil; tiltGesture = nil; resizeGesture = nil; activeSlider = nil
    setInteractionLock(false)
end)
connect(resetPosition.Activated, function()
    local size = screenSize()
    position = clampPosition(Vector2.new(size.X / 2, size.Y / 2 + 24))
    notify("窗口已居中")
end)
connect(resetStyle.Activated, function()
    state.scale, state.font, state.opacity, state.motion = 1, 1, 0.94, 1
    state.depth, state.particles, state.rain, state.follow, state.glass = true, true, false, true, true
    setScale(100); setFont(100); setOpacity(94); setMotion(100)
    setDepth(true); setParticles(true); setRain(false); setFollow(true); setGlow(true)
    for _, entry in ipairs(textNodes) do if entry[1].Parent then entry[1].TextSize = entry[2] end end
    for _, d in ipairs(particles) do d.node.Visible = true end
    for _, d in ipairs(rain) do d.node.Visible = false end
    viewport.Visible, edge.Visible = true, true
    depthLabel.Text = "3D 渲染 · 已开启"
    tween(border, 0.3, {Transparency = 0.22})
    panel.BackgroundTransparency = 0.06
    skin(true)
    applyTheme(1, true)
    updateFit()
    notify("已恢复默认外观")
end)

local function spring(x, v, goal, frequency, dt)
    local offset = x - goal
    local decay = math.exp(-frequency * dt)
    local c = v + frequency * offset
    return goal + (offset + c * dt) * decay, (v - frequency * c * dt) * decay
end
local elapsed, fpsTime, fpsFrames = 0, 0, 0
local visualAccum = 0
local rootPosition = position
connect(RunService.RenderStepped, function(rawDt)
    local dt = math.min(rawDt, 1 / 20)
    elapsed = elapsed + dt
    fpsTime, fpsFrames = fpsTime + rawDt, fpsFrames + 1
    densityCooldown = math.max(0, densityCooldown - rawDt)
    if fpsTime >= 0.8 then
        local fps = fpsFrames / fpsTime
        fpsLabel.Text = tostring(math.floor(fps + 0.5)) .. " FPS / 3D OVERLAY"
        if state.open and densityCooldown <= 0 then
            if fps < 38 and renderDensity > 0.8 then
                setDensity(renderDensity - 0.15, 2.5)
            elseif fps > 58 and renderDensity < densityCeiling then
                setDensity(math.min(densityCeiling, renderDensity + 0.1), 8)
            end
        end
        fpsTime, fpsFrames = 0, 0
    end
    visualAccum = visualAccum + dt
    local visualTick = visualAccum >= (1 / 30)
    if visualTick then
        visualAccum = 0
        for i, b in ipairs(bars) do
            local height = 3 + (math.sin(elapsed * 4.4 + i * 0.9) * 0.5 + 0.5) * (state.open and 7 or 4)
            b.Size = UDim2.fromOffset(2, height)
            b.Position = UDim2.fromOffset(88 + i * 4, 14 - height / 2)
        end
        islandDot.BackgroundTransparency = 0.12 + (math.sin(elapsed * 2) + 1) * 0.15
    end
    openAmount, openVelocity = spring(openAmount, openVelocity, targetOpen, 14 / state.motion, dt)
    if not state.open and openAmount < 0.04 then root.Visible = false; surfaceGui.Enabled = false; return end
    if not root.Visible then return end
    local p = math.clamp(openAmount, 0, 1)
    local size = screenSize()
    local normalized = Vector2.new(0, 0)
    if tiltGesture and not tiltGesture.active then
        tiltGesture.age = tiltGesture.age + rawDt
        if tiltGesture.age >= 0.25 then
            drag = {input = tiltGesture.input, start = tiltGesture.start, origin = position, held = true}
            tiltGesture = nil
            setInteractionLock(true)
        end
    end
    if state.depth and state.follow and tiltGesture and tiltGesture.active then
        normalized = Vector2.new(math.clamp(tiltGesture.delta.X / math.max(70, 170 * targetFit), -1, 1), math.clamp(tiltGesture.delta.Y / math.max(60, 130 * targetFit), -1, 1))
    end
    tilt, tiltVelocity = spring(tilt, tiltVelocity, normalized, 18, dt)
    rootPosition = resizeGesture and position or rootPosition:Lerp(position, 1 - math.exp(-20 * dt))
    local origin = Vector2.new(size.X / 2, 30)
    local animatedPosition = origin:Lerp(rootPosition, p)
    local currentCamera = workspace.CurrentCamera
    if not currentCamera then return end
    local tilting = (tiltGesture ~= nil and tiltGesture.active) or tilt.Magnitude > 0.002
    if state.uiLocked and not tilting and not (drag and drag.held) then setInteractionLock(false) end
    local ray = currentCamera:ViewportPointToRay(animatedPosition.X, animatedPosition.Y)
    local planeDistance = 12
    local forward = ray.Direction:Dot(currentCamera.CFrame.LookVector)
    local center = ray.Origin + ray.Direction * (planeDistance / math.max(0.1, forward))
    local pixelWorld = 2 * planeDistance * math.tan(math.rad(currentCamera.FieldOfView) / 2) / math.max(1, currentCamera.ViewportSize.Y)
    local scale = pixelWorld * targetFit * (0.16 + 0.84 * p)
    if visualTick then
    surfacePart.Size = Vector3.new(980 * scale, 624 * scale, 0.01)
    surfacePart.CFrame = CFrame.new(center) * currentCamera.CFrame.Rotation * CFrame.Angles(tilt.Y * math.rad(14), tilt.X * math.rad(19), 0)
    local visibility = state.open and p or math.clamp((p - 0.08) / 0.92, 0, 1)
    panel.GroupTransparency = 1 - visibility
    edge.BackgroundTransparency = 1 - 0.52 * visibility
    for _, shadow in ipairs(shadows) do shadow.BackgroundTransparency = 1 - 0.09 * visibility end
    shell.Rotation = 0
    shell.Position = UDim2.fromScale(0.5, 0.5)
    edge.Position = UDim2.fromOffset(3 - tilt.X * 7, 5 - tilt.Y * 6)
    if state.depth then
        camera.CFrame = CFrame.lookAt(Vector3.new(tilt.X * 1.7, -tilt.Y * 1.2, 19), Vector3.new(0, 0, 0))
        sculpture:PivotTo(CFrame.new(0, math.sin(elapsed * 0.65) * 0.2, 0) * CFrame.Angles(0, math.sin(elapsed * 0.2) * 0.3, 0.04 * math.sin(elapsed)))
        for i, ring in ipairs(rings) do
            ring:PivotTo(CFrame.new(3.4, 0, -2) * CFrame.Angles(0.6 + i * 0.35, elapsed * 0.12 * (i % 2 == 0 and -1 or 1), i * 0.5))
        end
    end
    if state.page == 3 then
        miniTile.Rotation = math.sin(elapsed * 0.8) * 13
        miniTile.Position = UDim2.new(0.5, math.sin(elapsed * 0.6) * 9, 0.5, math.cos(elapsed) * 7)
        miniRing.Rotation = elapsed * 12
    end
    if state.particles then
        for _, d in ipairs(particles) do
            d.node.Position = UDim2.fromScale((d.x + math.sin(elapsed * 0.3 + d.phase) * 0.025) % 1, (d.y - elapsed * d.speed) % 1)
        end
    end
    if state.rain then
        for _, d in ipairs(rain) do d.node.Position = UDim2.fromScale((d.x - elapsed * 0.035) % 1, (d.y + elapsed * d.speed) % 1) end
    end
    end
end)

applyTheme(1, true)
switchPage(1, true)
setOpen(true)
notify(detectedIndex and ("已识别 " .. SUTURE[detectedIndex].cn .. " · 去脚本页点加载") or "zx缝合 已就绪 · 打开脚本页选一个")announcePage.CanvasSize = UDim2.fromOffset(0, 786)

local versionChip = frame(announcePage, "Version", UDim2.fromOffset(5, 100), UDim2.new(1, -14, 0, 88), Color3.fromRGB(48, 61, 80), 0.05, 16)
outline(versionChip, 0.91, 1, false).Color = Color3.fromRGB(183, 211, 217)
accent(frame(versionChip, "AccentLine", UDim2.fromOffset(12, 22), UDim2.fromOffset(4, 32), state.accent, 0.1, 2), "BackgroundColor3")
accent(label(versionChip, "v" .. NOTE.version, UDim2.fromOffset(24, 8), UDim2.fromOffset(170, 44), 32, state.accent, true), "TextColor3")
label(versionChip, "当前版本 · zx缝合", UDim2.fromOffset(26, 54), UDim2.fromOffset(240, 20), 14, MUTED)
local countTag = label(versionChip, "8 个脚本 · 自动识别", UDim2.new(1, -180, 0, 10), UDim2.fromOffset(166, 22), 14, WHITE, true)
countTag.TextXAlignment = Enum.TextXAlignment.Right

-- ① 联系方式置顶：accent 描边 + 浅 accent 底，字号最大
local contactCard = frame(announcePage, "Contact", UDim2.fromOffset(5, 200), UDim2.new(1, -14, 0, 236), state.accent, 0.86, 16)
outline(contactCard, 0.5, 2, true)
accents[#accents + 1] = {contactCard, "BackgroundColor3"}
accent(frame(contactCard, "AccentLine", UDim2.fromOffset(10, 16), UDim2.fromOffset(4, 34), state.accent, 0.05, 2), "BackgroundColor3")
label(contactCard, "联系方式", UDim2.fromOffset(22, 12), UDim2.fromOffset(200, 34), 20, WHITE, true)
accent(label(contactCard, "CONTACT · 优先看这里", UDim2.fromOffset(22, 46), UDim2.new(1, -44, 0, 16), 12, state.accent, true), "TextColor3")

local contactBox = rounded(make("TextBox", {
    Position = UDim2.fromOffset(20, 74), Size = UDim2.new(1, -40, 0, 104),
    BackgroundColor3 = Color3.fromRGB(9, 18, 27), BackgroundTransparency = 0.1,
    BorderSizePixel = 0, Text = table.concat(NOTE.contact, "\n"),
    TextColor3 = WHITE, TextSize = 19, Font = Enum.Font.GothamBold,
    TextEditable = false, MultiLine = true, ClearTextOnFocus = false,
    TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Center,
}, contactCard), 9)
make("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingTop = UDim.new(0, 6), PaddingRight = UDim.new(0, 10) }, contactBox)
outline(contactBox, 0.55)
local copyContact = button(contactCard, "复制联系方式", UDim2.fromOffset(20, 190), UDim2.fromOffset(168, 34))
copyContact.TextSize = 14
connect(copyContact.Activated, function()
    local ok = pcall(function() setclipboard(table.concat(NOTE.contact, "\n")) end)
    notify(ok and "联系方式已复制 · 感谢支持" or "执行器不支持剪贴板，请手动复制")
end)
label(contactCard, "点按钮或长按文本栏手动复制", UDim2.fromOffset(200, 190), UDim2.new(1, -216, 0, 34), 12, MUTED)

-- ② 更新说明：字号放大、行距加宽
local changeCard = card(announcePage, "更新说明", "CHANGELOG 3.6", UDim2.fromOffset(5, 448), UDim2.new(1, -14, 0, 322))
for i, text in ipairs(NOTE.items) do
    local y = 48 + (i - 1) * 38
    accent(label(changeCard, string.format("%02d", i), UDim2.fromOffset(18, y), UDim2.fromOffset(26, 26), 14, state.accent, true), "TextColor3")
    label(changeCard, text, UDim2.fromOffset(46, y), UDim2.new(1, -64, 0, 26), 16, WHITE)
end
local keyTag = label(versionChip, "卡密 · 未激活", UDim2.new(1, -182, 0, 38), UDim2.fromOffset(168, 20), 12, MUTED, true)
keyTag.TextXAlignment = Enum.TextXAlignment.Right
local function paintKeyTag(state)
    if state == "ok" then
        keyTag.Text = "卡密 · 已激活" .. (KEY.plan ~= "" and (" · " .. KEY.plan) or "")
        keyTag.TextColor3 = Color3.fromRGB(120, 230, 168)
    elseif state == "bad" then
        keyTag.Text = "卡密 · 校验失败"
        keyTag.TextColor3 = Color3.fromRGB(240, 120, 120)
    else
        keyTag.Text = "卡密 · 未激活"
        keyTag.TextColor3 = MUTED
    end
end

pcall(function() API.Key.paint = paintKeyTag end)
end
buildUi = bootUi
local function zxGate()
local function paintKeyTag(mode) if API.Key and API.Key.paint then pcall(API.Key.paint, mode) end end

--============================================================
-- ⑥ 卡密系统：卡密 + HWID 绑定 + 远程熔断
--============================================================
if not env then env = {} end

-- 重跑脚本时先清掉上一次没关掉的验证窗
if env.ZXGate and type(env.ZXGate.Destroy) == "function" then
    pcall(env.ZXGate.Destroy)
    env.ZXGate = nil
end

local KEY = {
    enabled = true,
    urls = {
        "https://ghfast.top/https://raw.githubusercontent.com/qq122565661/dsh-lua/main/keys/keys.json",
        "https://gh-proxy.com/https://raw.githubusercontent.com/qq122565661/dsh-lua/main/keys/keys.json",
        "https://ghproxy.net/https://raw.githubusercontent.com/qq122565661/dsh-lua/main/keys/keys.json",
    },
    cacheSeconds = 6 * 3600,
    strictHwid = false,
    maxUsers = 2,
    bindUrl = "",
    user = "",
    status = "locked",
    message = "请输入卡密",
    plan = "",
    key = "",
    online = false,
}
API.Key = KEY

local function later(seconds, fn)
    local ok = pcall(function()
        task.delay(seconds, fn)
        return true
    end)
    if ok then return end
    pcall(function()
        delay(seconds, fn)
        return true
    end)
end

local function gethwid()
    local bits = { tostring(LocalPlayer.UserId), tostring(game.PlaceId) }
    local okName, exName = pcall(function() return identifyexecutor and identifyexecutor() or "client" end)
    bits[#bits + 1] = okName and tostring(exName) or "client"
    local raw = table.concat(bits, "|")
    local h = 2166136261
    for i = 1, #raw do
        h = (h * 16777619 + raw:byte(i)) % 4294967296
    end
    local h2 = 0
    for i = #raw, 1, -1 do
        h2 = (h2 * 31 + raw:byte(i)) % 4294967296
    end
    return string.format("%08X-%04X", h, h2 % 65536)
end
KEY.hwid = gethwid()

local function trim(text)
    return (tostring(text or ""):gsub("^%s+", ""):gsub("%s+$", ""))
end
local function parseExpire(value)
    local num = tonumber(value)
    if num then return num end
    local y, m, d = tostring(value or ""):match("^(%d%d%d%d)%-(%d%d)%-(%d%d)")
    if y then
        return os.time({ year = tonumber(y), month = tonumber(m), day = tonumber(d), hour = 23, min = 59, sec = 59 })
    end
    return 0
end

local function keyhash(text, salt)
    local norm = (trim(text):upper():gsub("[^A-Z0-9]", "")) .. "|" .. (salt or "zx-suture-2.2")
    local h1, h2 = 2166136261, 0
    for i = 1, #norm do h1 = (h1 * 131 + norm:byte(i)) % 4294967296 end
    for i = #norm, 1, -1 do h2 = (h2 * 257 + norm:byte(i)) % 4294967296 end
    return string.format("%08X%08X", h1, h2)
end
API.Key.hash = keyhash

local function getuser()
    local ok, name = pcall(function()
        local p = game:GetService("Players")
        local lp = p.LocalPlayer
        return lp and tostring(lp.Name or "") or ""
    end)
    if ok and name and name ~= "" then return name end
    return ""
end
KEY.user = getuser()

local function checkKey(input, data)
    local body = trim(input):upper():gsub("[^A-Z0-9]", "")
    if #body < 10 then return "格式不对：形如 ZX-XXXX-XXXX-XXXX" end
    if type(data) ~= "table" or type(data.keys) ~= "table" then return "授权库为空或无法解析" end
    if data.fuse == true then return "全站熔断中 · 所有卡密暂停（联系管理员）" end
    if data.minVersion and tostring(data.minVersion) > tostring(NOTE.version) then
        return "版本过旧 · 需 v" .. tostring(data.minVersion) .. "（当前 v" .. NOTE.version .. "）"
    end
    local target = keyhash(input, data.salt)
    for _, item in ipairs(data.keys) do
        if type(item) == "table" and trim(item.hash):upper() == target then
            if item.enabled == false then return "该卡密已被停用" end
            local exp = parseExpire(item.expire)
            if exp > 0 and exp < os.time() then return "卡密已过期" end
            local users = item.users
            if type(users) == "table" and #users > 0 then
                local me = trim(KEY.user):lower()
                local mine = false
                for _, u in ipairs(users) do
                    if trim(tostring(u)):lower() == me then mine = true break end
                end
                if not mine and #users >= KEY.maxUsers then
                    return "该卡已绑定 " .. tostring(#users) .. " 个用户 · 名额已满"
                end
            end
            return "ok", item
        end
    end
    return "卡密不存在 · 检查是否输错一位"
end
API.Key.check = checkKey

local function decodeKeys(body)
    if type(body) ~= "string" or #body < 8 then return nil end
    local ok, data = pcall(function() return game:GetService("HttpService"):JSONDecode(body) end)
    if ok and type(data) == "table" and type(data.keys) == "table" then return data end
    return nil
end

local function fetchKeys(force)
    local now = os.time()
    local store = env.ZXKeys
    if not force and store and store.data and now - (store.fetchedAt or 0) < KEY.cacheSeconds then
        KEY.online = true
        return store.data
    end
    for _, url in ipairs(KEY.urls) do
        local okBody, body = pcall(function() return game:HttpGet(url .. "?t=" .. tostring(now), true) end)
        if not okBody or type(body) ~= "string" or #body < 8 then
            okBody, body = pcall(function() return game:HttpGet(url) end)
        end
        local data = okBody and decodeKeys(body) or nil
        if data then
            KEY.online = true
            env.ZXKeys = { fetchedAt = now, data = data }
            return data
        end
    end
    if store and store.data then
        KEY.online = false
        return store.data
    end
    return nil
end

API.Key.refresh = function() return fetchKeys(true) end
API.Key.decode = decodeKeys

-- 自动绑定：带上明文卡密请求 Worker，服务端比 hash 后写入 HWID
local function httpPost(url, body)
    local req
    pcall(function() req = syn and syn.request end)
    if not req then pcall(function() req = http and http.request end) end
    if not req then pcall(function() req = http_request end) end
    if not req then pcall(function() req = fluxus and fluxus.request end) end
    if not req then pcall(function() req = request end) end
    if not req then return nil, "执行器不支持 POST" end
    local ok, res = pcall(function()
        return req({ Url = url, Method = "POST", Headers = { ["Content-Type"] = "application/json" }, Body = body })
    end)
    if not ok or type(res) ~= "table" then return nil, "请求失败（多半是执行器拦了 POST）" end
    local text = res.Body or res.body or ""
    local code = tonumber(res.StatusCode or res.Status or 0) or 0
    local okDecode, data = pcall(function() return game:GetService("HttpService"):JSONDecode(text) end)
    if not okDecode or type(data) ~= "table" then
        return nil, code > 0 and ("服务端返回 " .. tostring(code)) or "响应无法解析"
    end
    if data.ok then return data end
    return nil, tostring(data.error or ("HTTP " .. tostring(code)))
end

local function autoBind(key)
    if KEY.bindUrl == "" then return nil, "未配置用户登记服务" end
    return httpPost(KEY.bindUrl, string.format('{"key":"%s","user":"%s"}', key, KEY.user))
end
API.Key.bind = autoBind


_G.ZXSutureGate = function() return KEY.status == "ok" or not KEY.enabled end

if KEY.enabled then
    local gateGui = make("ScreenGui", {
        Name = "ZXKeyGate", ResetOnSpawn = false, IgnoreGuiInset = true,
        DisplayOrder = 2147483000, ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
    }, playerGui)
    env.ZXGate = gateGui
    local shade = frame(gateGui, "Shade", UDim2.fromScale(0, 0), UDim2.fromScale(1, 1), Color3.fromRGB(4, 9, 14), 0.25)
    local panel = frame(shade, "Panel", UDim2.new(0.5, -230, 0.5, -196), UDim2.fromOffset(460, 392), Color3.fromRGB(36, 48, 62), 0, 18)
    outline(panel, 0.86, 1, true)
    accent(frame(panel, "AccentLine", UDim2.fromOffset(20, 22), UDim2.fromOffset(4, 34), state.accent, 0.05, 2), "BackgroundColor3")
    label(panel, "卡密验证", UDim2.fromOffset(34, 16), UDim2.fromOffset(240, 38), 22, WHITE, true)
    accent(label(panel, "ZX KEY SYSTEM", UDim2.fromOffset(34, 54), UDim2.new(1, -60, 0, 16), 12, state.accent, true), "TextColor3")
    label(panel, "卡密 + 账号名额 + 远程熔断 · 一卡最多 " .. tostring(KEY.maxUsers) .. " 个账号", UDim2.fromOffset(20, 84), UDim2.new(1, -40, 0, 18), 12, MUTED)

    local input = rounded(make("TextBox", {
        Position = UDim2.fromOffset(20, 112), Size = UDim2.new(1, -40, 0, 46),
        BackgroundColor3 = Color3.fromRGB(9, 18, 27), BackgroundTransparency = 0.05,
        BorderSizePixel = 0, Text = "", PlaceholderText = "ZX-XXXX-XXXX-XXXX",
        PlaceholderColor3 = Color3.fromRGB(120, 140, 156), TextColor3 = WHITE,
        TextSize = 17, Font = Enum.Font.GothamBold, ClearTextOnFocus = false,
        TextXAlignment = Enum.TextXAlignment.Center,
    }, panel), 10)
    make("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, input)
    outline(input, 0.7)

    local statusLabel = label(panel, "请输入卡密后点击激活", UDim2.fromOffset(20, 166), UDim2.new(1, -40, 0, 20), 12, MUTED)

    local activateBtn = button(panel, "激活卡密", UDim2.fromOffset(20, 196), UDim2.fromOffset(150, 40))
    activateBtn.TextSize = 15
    activateBtn.BackgroundColor3 = state.accent
    activateBtn.TextColor3 = Color3.fromRGB(8, 16, 24)
    accents[#accents + 1] = {activateBtn, "BackgroundColor3"}
    local retryBtn = button(panel, "重试联网", UDim2.fromOffset(182, 196), UDim2.fromOffset(118, 40))
    retryBtn.TextSize = 13

    local hwidRow = frame(panel, "HwidRow", UDim2.fromOffset(20, 250), UDim2.new(1, -40, 0, 56), Color3.fromRGB(28, 39, 51), 0.2, 12)
    label(hwidRow, "当前账号 · 一卡最多 " .. tostring(KEY.maxUsers) .. " 个", UDim2.fromOffset(12, 6), UDim2.fromOffset(220, 18), 11, MUTED)
    local hwidText = label(hwidRow, KEY.user ~= "" and KEY.user or "未识别", UDim2.fromOffset(12, 24), UDim2.new(1, -110, 0, 24), 15, WHITE, true)
    local copyHwid = button(hwidRow, "关闭", UDim2.new(1, -74, 0, 13), UDim2.fromOffset(62, 30))
    copyHwid.TextSize = 12

    local unlockUi

    local function applyResult(result, extra, silent)
        if result == "ok" then
            KEY.status = "ok"
            KEY.plan = trim(extra and extra.plan or "")
            KEY.key = trim(input.Text)
            KEY.message = extra and extra.msg or "已激活"
            pcall(function() paintKeyTag("ok") end)
            pcall(function() statusLabel.Text = KEY.message end)
            unlockUi()
            if not silent then
                pcall(function()
                    notify("卡密已激活" .. (KEY.plan ~= "" and (" · " .. KEY.plan) or ""))
                end)
            end
            return true
        end
        KEY.status = "bad"
        KEY.message = result
        paintKeyTag("bad")
        statusLabel.Text = result
        statusLabel.TextColor3 = Color3.fromRGB(240, 130, 130)
        return false
    end
    API.Key.ApplyResult = applyResult

    unlockUi = function()
        pcall(function() if API.Key.showUi then API.Key.showUi() end end)
        KEY.status = "ok"
        local target = gateGui
        pcall(function()
            local tweenOut = TweenService:Create(panel, TweenInfo.new(0.18), { BackgroundTransparency = 1 })
            TweenService:Create(shade, TweenInfo.new(0.18), { BackgroundTransparency = 1 }):Play()
            tweenOut:Play()
        end)
        -- 动画只是装饰：真正保证窗口消失的是下面三步，任何一步成功都算关掉
        local function closeNow()
            if not target then return end
            pcall(function() target.Enabled = false end)
            pcall(function() target.Visible = false end)
            pcall(function() panel.Visible = false end)
            pcall(function() target:Destroy() end)
            env.ZXGate = nil
        end
        later(0.2, closeNow)
        later(1.0, function()
            if target and target.Parent then closeNow() end
        end)
        -- 执行器连 task.delay / delay 都没有时，立刻关
        pcall(function()
            if not (task and task.delay) and not delay then closeNow() end
        end)
        pcall(function() env.ZXGateClosed = true end)
    end
    API.Key.closeGate = unlockUi

    local saving = false
    local function activate(silent)
        if saving then return end
        saving = true
        statusLabel.TextColor3 = MUTED
        statusLabel.Text = silent and "正在联网校验…" or "正在联网校验…"
        task.spawn(function()
            local okRun, errRun = pcall(function()
            local data = fetchKeys(false)
            if not data then
                saving = false
                statusLabel.TextColor3 = Color3.fromRGB(240, 190, 120)
                statusLabel.Text = "拉取授权库失败 · 检查网络或换执行器，点「重试联网」"
                KEY.status = "offline"
                paintKeyTag("bad")
                return
            end
            local result, extra = checkKey(input.Text, data)
            saving = false
            if result == "ok" then
                KEY.online = true
                if extra and KEY.bindUrl ~= "" then
                    local bound, bindErr = autoBind(trim(input.Text):upper())
                    if bound then
                        KEY.message = "已激活 · 账号 " .. KEY.user .. " 已登记"
                    else
                        KEY.message = "已激活 · " .. tostring(bindErr or "未登记") .. "（名额满请联系管理员）"
                    end
                end
                applyResult("ok", extra, silent)
            else
                applyResult(result, extra, silent)
            end
            end)
            saving = false
            if not okRun then
                pcall(function()
                    statusLabel.TextColor3 = Color3.fromRGB(240, 190, 120)
                    statusLabel.Text = "校验出错：" .. tostring(errRun)
                end)
            end
        end)
    end
    API.Key.activate = activate

    connect(activateBtn.Activated, function() activate(false) end)
    connect(retryBtn.Activated, function() notify(KEY.online and "授权库可访问" or (fetchKeys(true) and "授权库已刷新" or "仍无法连接")) end)
    connect(copyHwid.Activated, function()
        local t = gateGui
        pcall(function() t.Enabled = false end)
        pcall(function() t.Visible = false end)
        later(0.05, function() if t then pcall(function() t:Destroy() end) end end)
        env.ZXGate = nil
        env.ZXKey = nil
        -- 静默关闭：不弹任何提示
    end)
    pcall(function()
        connect(input.FocusLost, function(enterPressed)
            if enterPressed then activate(false) end
        end)
    end)

    -- 已存过卡密的，自动静默尝试一次
    local saved = env.ZXKey
    if type(saved) == "string" and #saved > 7 then
        input.Text = saved
        task.defer(function() activate(true) end)
    end
    env.ZXKey = nil
    local oldApply = applyResult
    applyResult = function(result, extra, silent)
        local okApply = oldApply(result, extra, silent)
        if okApply then env.ZXKey = KEY.key end
        return okApply
    end
    API.Key.ApplyResult = applyResult
end

end
zxGate()

API.Key.showUi = function()
    if rawget(_G, "__zxBuilt") then return end
    rawset(_G, "__zxBuilt", true)
    buildUi()
    if API.Key.paint then pcall(API.Key.paint, "ok") end
end

return API
