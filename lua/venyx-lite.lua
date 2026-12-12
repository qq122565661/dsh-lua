--[[
  外部脚本汉化模板 v2（基于你的 v1，修正了 gsub 模式转义问题）
  占位符：    loadstring(game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/Venyx/main/VenyxHub"))() 处会被替换为外部脚本
]]

local Translations = {
        ["Steal An Egg"] = "偷蛋",
    ["Steal"] = "偷蛋",
    ["AUTO STEAL"] = "自动偷蛋",
    ["Auto Steal"] = "自动偷蛋",
    ["Auto steal"] = "自动偷蛋",
    ["Egg Predictor"] = "蛋预测",
    ["FILTER"] = "筛选",
    ["Filter"] = "筛选",
    ["Search"] = "搜索",
    ["QUICK BAR 1"] = "快捷栏 1",
    ["Go to egg"] = "前往蛋",
    ["Delivery method"] = "运送方式",
    ["Tween speed"] = "移动速度",
    ["Tween Speed"] = "移动速度",
    ["Tween"] = "平滑移动",
    ["Teleport to egg"] = "传送到蛋",
    ["Light Dark zone"] = "光暗区",
    ["Fast tween to egg"] = "快速移动前往",
    ["Light Dark"] = "明暗区",
    ["Steal missing index eggs"] = "偷取图鉴缺失的蛋",
    ["Steal from other players"] = "偷取其他玩家的蛋",
    ["Anti guard"] = "防守卫",
    ["Anti Guard"] = "防守卫",
    ["Drop eggs at safe zone"] = "在安全区放蛋",
    ["Zones"] = "区域",
    ["Steal first"] = "优先偷取",
    ["Mutations"] = "变异",
    ["Rarities"] = "稀有度",
    ["Only these eggs"] = "仅这些蛋",
    ["Min value /s"] = "最低价值 /s",
    ["Sell cheapest egg when bag is full"] = "背包满时卖掉最便宜的蛋",
    ["Keep lab eggs"] = "保留实验室蛋",
    ["Farm"] = "农场",
    ["Pen "] = "围栏 ",
    ["ready to place"] = "可放置",
    ["Auto place"] = "自动放置蛋",
    ["Place when"] = "放置时机",
    ["Place first"] = "优先放置",
    ["Always"] = "始终",
    ["Best value"] = "价值最高",
    ["TREADMILL"] = "跑步机",
    ["Pick one"] = "选择一个",
    ["Pick any"] = "可多选",
    ["None"] = "无",
    ["Off"] = "关闭",
    ["Divine"] = "神圣",
    ["Bloom"] = "绽放",
    ["Enchanted"] = "附魔",
    ["Fractured"] = "碎裂",
    ["Golden"] = "黄金",
    ["Nitro"] = "疾速",
    ["Parasite"] = "寄生",
    ["Rainbow"] = "彩虹",
    ["Scrambled"] = "混乱",
    ["Silver"] = "白银",
    ["Spirit Bloom"] = "灵魂绽放",
    ["Default"] = "默认",
    ["Clear"] = "清空",
    ["Select all"] = "全选",
    ["Settings"] = "设置",
    ["Setting"] = "设置",
    ["Credits"] = "制作人员",
    ["Redeem"] = "兑换",
    ["Redeem Key"] = "兑换密钥",
    ["Get Key"] = "获取密钥",
    ["Key System"] = "密钥系统",
    ["Loading"] = "加载中",
    ["Loading..."] = "加载中...",
    ["Loaded"] = "已加载",
    ["Enabled"] = "已启用",
    ["Disabled"] = "已禁用",
    ["Enable"] = "启用",
    ["Disable"] = "禁用",
    ["Toggle"] = "开关",
    ["Auto Farm"] = "自动刷取",
    ["Server Hop"] = "切换服务器",
    ["Hop"] = "跳服",
    ["Rejoin Server"] = "重新加入服务器",
    ["Rejoin"] = "重新加入",
    ["Teleport"] = "瞬移",
    ["Teleport To"] = "瞬移到",
    ["Copy Link"] = "复制链接",
    ["Copy"] = "复制",
    ["Version"] = "版本",
    ["Update Log"] = "更新日志",
    ["Updates"] = "更新",
    ["Close"] = "关闭",
    ["Confirm"] = "确认",
    ["Cancel"] = "取消",
    ["Save"] = "保存",
    ["Reset"] = "重置",
    ["Refresh"] = "刷新",
    ["Hide"] = "隐藏",
    ["Minimize"] = "最小化",
    ["Language"] = "语言",
    ["Players"] = "玩家",
    ["Player"] = "玩家",
    ["Visuals"] = "视觉",
    ["Misc"] = "杂项",
    ["Home"] = "主页",
    ["Main"] = "主界面",
    ["QUICK BAR"] = "快捷栏",
    ["Quick Bar"] = "快捷栏",
    ["idle"] = "空闲",
    ["Idle"] = "空闲",
    ["Stealing"] = "偷取中",
    ["Working"] = "运行中",
    ["Closest"] = "最近",
    ["First"] = "最前",
    ["Random"] = "随机",
    ["Instant"] = "瞬间",
    ["Highest value"] = "价值最高",
    ["Most expensive"] = "最贵",
    ["Rarest"] = "最稀有",
    ["Walk"] = "行走",
    ["Fly"] = "飞行",
    ["Bed"] = "床",
    ["Treadmill"] = "跑步机",
    ["Pens"] = "围栏",
    ["Server"] = "服务器",
    ["Auto Buy"] = "自动购买",
    ["Auto Sell"] = "自动出售",
    ["Auto Open"] = "自动开启",
    ["Auto Hatch"] = "自动孵化",
    ["Auto Claim"] = "自动领取",
    ["Equip"] = "装备",
    ["Use"] = "使用",
    ["Start"] = "开始",
    ["Stop"] = "停止",
    ["Working zone"] = "工作区",
    ["Safe zone"] = "安全区",
}

-- 长词优先匹配，避免 "Play" 抢先匹配掉 "Play Again"
local orderedKeys = {}
for en in pairs(Translations) do
    table.insert(orderedKeys, en)
end
table.sort(orderedKeys, function(a, b) return #a > #b end)

-- 英文串里的 (, ), %, -, ., +, * 等都是 Lua 模式魔法字符，
-- 直接 gsub 会报错或误匹配，这里先转义成字面量
local function escapePattern(s)
    return (s:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%1"))
end

local cache = {}
local cacheN = 0
local CACHE_MAX = 4096
local function translateText(text)
    if not text or type(text) ~= "string" or text == "" then return text end
    local hit = cache[text]
    if hit ~= nil then return hit end
    if #text > 96 or not text:find("%a") then cache[text] = text; return text end

    if Translations[text] then
        cache[text] = Translations[text]
        return Translations[text]
    end

    for _, en in ipairs(orderedKeys) do
        if text:find(en, 1, true) then
            -- 用函数做替换，避免中文里的 % 被当成 capture 引用
            local replaced = text:gsub(escapePattern(en), function() return Translations[en] end)
            cacheN = cacheN + 1
            if cacheN >= CACHE_MAX then cache, cacheN = {}, 0 end
            cache[text] = replaced
            return replaced
        end
    end

    cache[text] = text
    return text
end

local TEXT_CLASSES = { TextLabel = true, TextButton = true, TextBox = true }

local function isTextObject(obj)
    for class in pairs(TEXT_CLASSES) do
        local ok, res = pcall(function() return obj:IsA(class) end)
        if ok and res then return true end
    end
    return false
end

local function setupTranslationEngine()
    local success, err = pcall(function()
        local mt = getrawmetatable(game)
        local oldIndex = mt.__newindex
        setreadonly(mt, false)
        mt.__newindex = newcclosure(function(t, k, v)
            if k == "Text" and type(v) == "string" and isTextObject(t) then
                v = translateText(v)
            end
            return oldIndex(t, k, v)
        end)
        setreadonly(mt, true)
    end)
    if success then return end

    warn("元表劫持失败:", err)

    local translated = {}
    local function translateGui(gui)
        local ok, text = pcall(function() return gui.Text end)
        if not ok or type(text) ~= "string" or text == "" then return end
        local translatedText = translateText(text)
        if translatedText ~= text then
            pcall(function() gui.Text = translatedText end)
        end
        translated[gui] = true
    end

    local function scanAndTranslate()
        for _, root in ipairs({ game:GetService("CoreGui"), game:GetService("Players").LocalPlayer.PlayerGui }) do
            for _, gui in ipairs(root:GetDescendants()) do
                if isTextObject(gui) and not translated[gui] then
                    translateGui(gui)
                end
            end
        end
    end

    local function setupDescendantListener(root)
        root.DescendantAdded:Connect(function(descendant)
            if isTextObject(descendant) then
                pcall(translateGui, descendant)
            end
        end)
    end

    pcall(setupDescendantListener, game:GetService("CoreGui"))
    local player = game:GetService("Players").LocalPlayer
    if player and player:FindFirstChild("PlayerGui") then
        pcall(setupDescendantListener, player.PlayerGui)
    end

    while true do
        scanAndTranslate()
        task.wait(5)
    end
end

task.wait(2)
setupTranslationEngine()

local ok, err = pcall(function()
        loadstring(game:HttpGet("https://raw.githubusercontent.com/tienkhanh1/Venyx/main/VenyxHub"))()
end)

if not ok then
    warn("加载失败:", err)
end
