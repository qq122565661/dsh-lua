local Translations = {
    ["Shoot, train, upgrades and history."] = "射击、训练、升级与历史记录。",
    ["Configs and themes."] = "配置与主题。",
    ["Search features..."] = "搜索功能...",
    ["Search "] = "搜索 ",
    [" options"] = " 个选项",
    ["Home"] = "主页",
    ["Main"] = "主菜单",
    ["Player"] = "玩家",
    ["Settings"] = "设置",
    ["History"] = "历史记录",
    ["Training"] = "训练",
    ["Auto Train"] = "自动训练",
    ["Auto Press 2x"] = "自动双倍连点",
    ["Bonus Taps"] = "加成点击",
    ["Upgrades"] = "升级",
    ["Auto Buy Bow"] = "自动买弓",
    ["Auto Upgrade Bench"] = "自动升级工作台",
    ["Auto Upgrade Fence"] = "自动升级围栏",
    ["Auto Equip Best"] = "自动装备最佳",
    ["Rewards"] = "奖励",
    ["Auto Claim Free Gift"] = "自动领取免费礼物",
    ["Auto Hatch Secret OP Egg"] = "自动孵化秘宝蛋",
    ["Secret OP Egg"] = "秘宝蛋",
    ["Auto Sell"] = "自动出售",
    ["Auto Sell Animals"] = "自动出售动物",
    ["Select Tier To Sell"] = "选择出售品阶",
    ["Select Mutations To Sell"] = "选择出售变异",
    ["Select Animals To Sell"] = "选择出售动物",
    ["Select all"] = "全选",
    ["Clear all"] = "清除全部",
    ["Shot Session"] = "射击流程",
    ["Kaitun Session"] = "挂机流程",
    ["Teleport"] = "传送",
    ["Aim"] = "瞄准",
    ["Shoot"] = "射击",
    ["Result"] = "结果",
    ["Upgrade"] = "升级",
    ["Train"] = "训练",
    ["Auto Shoot"] = "自动射击",
    ["Instant Shoot"] = "瞬间射击",
    ["Auto Use Free Lucky"] = "自动使用免费幸运",
    ["Kaitun"] = "挂机",
    ["Shoot Time (s)"] = "射击时长(秒)",
    ["Train Time (s)"] = "训练时长(秒)",
    ["Unload"] = "卸载",
    ["Configs"] = "配置",
    ["config name"] = "配置名称",
    ["Create"] = "创建",
    ["Save"] = "保存",
    ["Load"] = "加载",
    ["Delete"] = "删除",
    ["Set autoload"] = "设为自动加载",
    ["Clear autoload"] = "清除自动加载",
    ["Rename"] = "重命名",
    ["Reset"] = "重置",
    ["loaded: none"] = "已加载：无",
    ["autoload: none"] = "自动加载：无",
    ["Autoload mode"] = "自动加载模式",
    ["All accounts"] = "所有账号",
    ["Refresh list"] = "刷新列表",
    ["share"] = "分享",
    ["Themes"] = "主题",
    ["Preset"] = "预设",
    ["Weather Mode"] = "天气模式",
    ["Weather"] = "天气",
    ["Screen"] = "屏幕",
    ["Dim"] = "变暗",
    ["Transparent"] = "透明",
    ["Drag Style"] = "拖拽样式",
    ["Outline"] = "描边",
    ["Dynamic Island"] = "灵动岛",
    ["Show on Hover"] = "悬停显示",
    ["UI Scale"] = "界面缩放",
    ["Density"] = "密度",
    ["Default"] = "默认",
    ["Corner Radius"] = "圆角半径",
    ["Background Opacity"] = "背景不透明度",
    ["Background"] = "背景",
    ["image id or url"] = "图片 ID 或链接",
    ["Set"] = "设定",
    ["theme name"] = "主题名称",
    ["Theme"] = "主题",
    ["no themes"] = "无主题",
    ["Set Default"] = "设为默认",
    ["Default theme: none"] = "默认主题：无",
    ["Accent"] = "强调色",
    ["Surface"] = "面板色",
    ["Text"] = "文字色",
    ["Muted text"] = "次要文字",
    ["Copy code"] = "复制代码",
    ["paste a config code..."] = "粘贴配置代码...",
    ["Import code"] = "导入代码",
    ["None"] = "无",
    ["Common"] = "普通",
    ["Uncommon"] = "优秀",
    ["Rare"] = "稀有",
    ["Epic"] = "史诗",
    ["Legendary"] = "传说",
    ["Mythic"] = "神话",
    ["Secret"] = "隐秘",
    ["Divine"] = "神圣",
    ["Celestial"] = "天界",
    ["Eternal"] = "永恒",
    ["Cosmic"] = "宇宙",
    ["Supreme"] = "至尊",
    ["Ascended"] = "飞升",
    ["Primordial"] = "原始",
    ["Infinity"] = "无限",
    ["Godly"] = "神级",
    ["Omega"] = "终焉",
    ["Transcendent"] = "超凡",
    ["Absolute"] = "绝对",
    ["Fabled"] = "寓言",
    ["Galaxy"] = "星系",
    ["Rainbow"] = "彩虹",
    ["Ruby"] = "红宝石",
    ["Emerald"] = "翡翠",
    ["Diamond"] = "钻石",
    ["Gold"] = "黄金",
}

local orderedKeys = {}
for en in pairs(Translations) do
    table.insert(orderedKeys, en)
end
table.sort(orderedKeys, function(a, b) return #a > #b end)

local function escapePattern(s)
    return (s:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%1"))
end

local CACHE_MAX = 4096
local cache, cacheN = {}, 0

local function isWordKey(s)

    return not s:find("[%s%p]")
end

local function translateText(text)
    local hit = cache[text]
    if hit ~= nil then return hit end

    local out = Translations[text]
    if out == nil then
        out = text
        for i = 1, #orderedKeys do
            local en = orderedKeys[i]
            local pat
            if isWordKey(en) then
                pat = "%f[%w]" .. escapePattern(en) .. "%f[%W]"
            else
                pat = escapePattern(en)
            end
            if out:find(pat) then
                out = out:gsub(pat, function() return Translations[en] end)
                if not out:find("%a") then break end
            end
        end
    end

    if cacheN >= CACHE_MAX then
        cache, cacheN = {}, 0
    end
    cache[text] = out
    cacheN = cacheN + 1
    return out
end

local function isTextGui(gui)
    local class = gui.ClassName
    return class == "TextLabel" or class == "TextButton" or class == "TextBox"
end

local writing = setmetatable({}, { __mode = "k" })

local function translateGui(gui)
    if writing[gui] then return end
    local ok, text = pcall(function() return gui.Text end)
    if not ok or type(text) ~= "string" or text == "" then return end
    if not text:find("%a") then return end
    local want = translateText(text)
    if want ~= text then
        writing[gui] = true
        pcall(function() gui.Text = want end)
        writing[gui] = nil
    end
end


-- ===== 高速补丁：词元闸门 + 批量调度（不改翻译结果，只改热路径成本）=====
local CN_TOKENS = {}
do
    for en in pairs(Translations) do
        for w in en:gmatch("[%a%d]+") do CN_TOKENS[w] = true end
    end
end

local CN_HAS_RULES = false

local _cnRawTranslate = translateText
translateText = function(text)
    local hit = cache[text]
    if hit ~= nil then return hit end
    local skip = #text > 96 or not text:find("%a", 1)
    if not skip then
        skip = true
        for w in text:gmatch("[%a%d]+") do
            if CN_TOKENS[w] then skip = false break end
        end
    end
    if skip and not (CN_HAS_RULES and text:find("%d")) then
        if cacheN >= CACHE_MAX then cache, cacheN = {}, 0 end
        cache[text] = text
        cacheN = cacheN + 1
        return text
    end
    return _cnRawTranslate(text)
end

local CN_PENDING, CN_PENDING_N = {}, 0
local CN_QUEUED = setmetatable({}, { __mode = "k" })

local function mark(gui)
    if CN_QUEUED[gui] then return end
    CN_QUEUED[gui] = true
    CN_PENDING_N = CN_PENDING_N + 1
    CN_PENDING[CN_PENDING_N] = gui
end

local function cnFlush(limit)
    local done = 0
    while CN_PENDING_N > 0 and done < limit do
        local gui = CN_PENDING[CN_PENDING_N]
        CN_PENDING[CN_PENDING_N] = nil
        CN_PENDING_N = CN_PENDING_N - 1
        if gui ~= nil then
            CN_QUEUED[gui] = nil
            pcall(translateGui, gui)
            done = done + 1
        end
    end
end

task.spawn(function()
    while true do
        task.wait(0.1)
        if CN_PENDING_N > 0 then pcall(cnFlush, 240) end
    end
end)
-- ===== 补丁结束 =====

local function getRoots()
    local roots, seen = {}, {}
    local function push(obj)
        if obj and not seen[obj] then
            seen[obj] = true
            table.insert(roots, obj)
        end
    end
    pcall(function() push(game:GetService("CoreGui")) end)
    pcall(function() push(game:GetService("Players").LocalPlayer.PlayerGui) end)
    pcall(function() if gethui then push(gethui()) end end)
    return roots
end

local hooked = setmetatable({}, { __mode = "k" })

local function hookGui(gui)
    if hooked[gui] then return end
    hooked[gui] = true
    translateGui(gui)
    pcall(function()
        gui:GetPropertyChangedSignal("Text"):Connect(function() mark(gui) end)
    end)
end

local function walk(obj)
    if isTextGui(obj) then
        hookGui(obj)
    end
    local ok, kids = pcall(function() return obj:GetChildren() end)
    if ok and kids then
        for i = 1, #kids do
            walk(kids[i])
        end
    end
end

local function onAdded(desc)
    if isTextGui(desc) then
        hookGui(desc)
    end
end

local watched = setmetatable({}, { __mode = "k" })

local function watchRoots()
    for _, root in ipairs(getRoots()) do
        if not watched[root] then
            watched[root] = true
            pcall(function()
                root.DescendantAdded:Connect(function(desc)
                    pcall(onAdded, desc)
                end)
            end)
        end
    end
end

local function firstPass()
    local ok, core = pcall(function() return game:GetService("CoreGui") end)
    if ok and core then pcall(walk, core) end
    pcall(function()
        if gethui then
            local h = gethui()
            if h then pcall(walk, h) end
        end
    end)
end

local function loop()
    task.wait(3)
    pcall(firstPass)
    task.wait(6)
    pcall(firstPass)
    while true do
        task.wait(20)
    end
end

watchRoots()
pcall(firstPass)
local started = pcall(function() task.spawn(loop) end)

local ok, err = pcall(function()
    loadstring(game:HttpGet("https://scriptblox.com/raw/Shoot-Arrows-For-Animals-Auto-Shoot-Instant-Shoot-dll-no-key-237421"))()
end)
if not ok then
    warn("加载失败:", err)
end

if not started then
    pcall(function() coroutine.resume(coroutine.create(loop)) end)
end
