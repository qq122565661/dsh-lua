--[[
  ============================================================
  Mystrix Hub 汉化（Snipe For Animals / v1.4）
  基于 template/hanhua_template.lua（扫描替换型 / 事件驱动版）
  - 不劫持元表、不改环境函数，不触发 Luraph 之类的防篡改检测
  - 词表按"长键优先"匹配，不会把 "Snipe For Animals" 切成 "Snipe For 动物"
  - 短词（≤4 字符）只做整串匹配，避免 no / any / all 这类词污染长句
  - 首扫一次 + DescendantAdded 事件 + Text 变更事件，几乎不轮询
  - 只在加载瞬间扫一次 CoreGui/gethui；PlayerGui 只挂事件，不动游戏自带 UI
  用法：整段执行即可，末尾会自动加载 Mystrix Hub。
  ============================================================
]]

local Translations = {
    -- ===== 侧边栏 / 主框架 =====
    ["Home"]                            = "首页",
    ["Main"]                            = "主功能",
    ["Farm"]                            = "挂机",
    ["Farming"]                         = "挂机",
    ["Animals"]                         = "动物",
    ["Animal"]                          = "动物",
    ["Events"]                          = "活动",
    ["Settings"]                        = "设置",
    ["Hotkeys"]                         = "快捷键",
    ["Hotkey"]                          = "快捷键",
    ["Hotkey List"]                     = "快捷键列表",
    ["Search..."]                       = "搜索...",
    ["Search"]                          = "搜索",

    -- ===== 首页 Home =====
    ["Player Info"]                     = "玩家信息",
    ["Game Details"]                    = "游戏详情",
    ["Changelog"]                       = "更新日志",
    ["Added Anti AFK"]                  = "新增：反挂机检测",
    ["Fixed Bugs"]                      = "修复：若干问题",
    ["Removed Nothing"]                 = "移除：无",
    ["Server Hop"]                      = "切换服务器",
    ["Rejoin"]                          = "重新加入",
    ["Copy Job ID"]                     = "复制任务 ID",
    ["Paste Job ID"]                    = "粘贴任务 ID",
    ["Join"]                            = "加入",

    -- ===== 主功能 Main =====
    ["Upgrades"]                        = "升级",
    ["Auto Buy Gun"]                    = "自动购买枪械",
    ["Auto Upgrade Target"]             = "自动升级靶标",
    ["Auto Upgrade Farm"]               = "自动升级挂机收益",
    ["Auto Equip Best"]                 = "自动装备最强",
    ["Equip Best"]                      = "装备最强",
    ["Equip Delay"]                     = "装备延迟",
    ["Trails"]                          = "拖尾特效",
    ["Training"]                        = "训练",
    ["Auto Press 2x"]                   = "自动按 2 倍",

    -- ===== 挂机 Farm =====
    ["Auto Farm"]                       = "自动挂机",
    ["Filters"]                         = "筛选",
    ["All"]                             = "全部",
    ["CPS"]                             = "每秒收益",
    ["Instant Snipe"]                   = "秒狙",
    ["Auto Index"]                      = "自动图鉴",
    ["Delay"]                           = "延迟",
    ["Rewards"]                         = "奖励",
    ["Claim Index"]                     = "领取图鉴奖励",
    ["Quest Rewards"]                   = "任务奖励",
    ["Quest Reward"]                    = "任务奖励",
    ["Offline Earnings"]                = "离线收益",
    ["Train Between Snipes"]            = "狙击间隔训练",
    ["Train While Waiting"]             = "等待时训练",
    ["Train After Kills"]               = "击杀后训练",
    ["Train For"]                       = "训练时长",
    ["Quests"]                          = "任务",
    ["Quest"]                           = "任务",
    ["Auto Complete Quests"]            = "自动完成任务",
    ["Free Reroll"]                     = "免费重随",

    -- ===== 动物 Animals / 出售 =====
    ["Sell"]                            = "出售",
    ["Auto Sell"]                       = "自动出售",
    ["Sell Now"]                        = "立即出售",
    ["Mutations"]                       = "变异",
    ["Mutation"]                        = "变异",
    ["Rarity"]                          = "稀有度",
    ["Not Set"]                         = "未设置",
    ["Any"]                             = "任意",
    ["None"]                            = "无",
    ["Below CPS"]                       = "每秒收益低于",
    ["Above CPS"]                       = "每秒收益高于",
    ["Below Size"]                      = "体型低于",
    ["Webhook"]                         = "Webhook 推送",
    ["Enable Webhook"]                  = "启用 Webhook",
    ["Paste URL From Clipboard"]        = "从剪贴板粘贴链接",
    ["Send Test Message"]               = "发送测试消息",
    ["Current : Selling all animals"]   = "当前：出售所有动物",

    -- ===== 稀有度 =====
    ["Basic"]                           = "基础",
    ["Common"]                          = "普通",
    ["Uncommon"]                        = "非凡",
    ["Rare"]                            = "稀有",
    ["Epic"]                            = "史诗",
    ["Legendary"]                       = "传说",
    ["Mythic"]                          = "神话",
    ["Humanoid"]                        = "人形",
    ["Secret"]                          = "隐秘",
    ["Ancient"]                         = "远古",
    ["Divine"]                          = "神圣",
    ["Ethereal"]                        = "空灵",
    ["Cosmic"]                          = "宇宙",
    ["Eternal"]                         = "永恒",
    ["Infinite"]                        = "无限",
    ["Mystery"]                         = "神秘",
    ["Unique"]                          = "独特",
    ["Godly"]                           = "神级",
    ["Exclusive"]                       = "专属",
    ["Special"]                         = "特殊",
    ["Glitched"]                        = "故障",
    ["Unreal"]                          = "虚幻",
    ["Celestial"]                       = "天界",

    -- ===== 变异 =====
    ["Normal"]                          = "普通",
    ["Shiny"]                           = "闪耀",
    ["Rainbow"]                         = "彩虹",
    ["Ruby"]                            = "红宝石",
    ["Gold"]                            = "黄金",
    ["Silver"]                          = "白银",
    ["Diamond"]                         = "钻石",
    ["Emerald"]                         = "翡翠",
    ["Crystal"]                         = "水晶",
    ["Neon"]                            = "霓虹",
    ["Galaxy"]                          = "星河",

    -- ===== 活动 Events =====
    ["Frost"]                           = "冰雪",
    ["Auto Collect Shards"]             = "自动收集碎片",
    ["Resume Farming When Capped"]      = "达到上限后恢复挂机",
    ["Auto Frost Machine After Event"]  = "活动后自动运行冰雪机器",
    ["Auto Claim Frost Rewards"]        = "自动领取冰雪奖励",
    ["Run Frost Machine Now"]           = "立即运行冰雪机器",
    ["Machine Settings"]                = "机器设置",
    ["Shards Per Freeze"]               = "每次冻结碎片数",
    ["Best Affordable"]                 = "可负担范围内最优",
    ["Animal Priority"]                 = "动物优先级",
    ["Best Money"]                      = "收益最高",
    ["Best Chance"]                     = "概率最高",
    ["Minimum Chance"]                  = "最低概率",
    ["Skip Equipped Animals"]           = "跳过已装备动物",
    ["Skip Gold Ruby Rainbow"]          = "跳过 黄金/红宝石/彩虹",
    ["Equip Best After Machine"]        = "机器结束后装备最强",
    ["Snow Globe"]                      = "雪球",
    ["Auto Snow Globe"]                 = "自动雪球",
    ["Auto Shoot Yetis And Golem"]      = "自动射击雪怪与石魔",
    ["Auto Dodge Attacks"]              = "自动闪避攻击",
    ["Snow Globe Settings"]             = "雪球设置",
    ["Shot Delay"]                      = "射击延迟",
    ["Dodge Padding"]                   = "闪避余量",
    ["Jump Lead"]                       = "起跳预判",

    -- ===== 设置 Settings =====
    ["Profiles"]                        = "配置文件",
    ["Configs"]                         = "配置列表",
    ["No configs yet"]                  = "暂无配置",
    ["Config name"]                     = "配置名称",
    ["Create"]                          = "创建",
    ["Load"]                            = "加载",
    ["Delete"]                          = "删除",
    ["Overwrite"]                       = "覆盖",
    ["Export"]                          = "导出",
    ["Paste config code"]               = "粘贴配置代码",
    ["Autoload"]                        = "自动加载",
    ["Load on start"]                   = "启动时加载",
    ["Config"]                          = "配置",
    ["Menu"]                            = "菜单",
    ["Menu Key"]                        = "菜单按键",
    ["Watermark"]                       = "水印",
    ["Font"]                            = "字体",
    ["Text Weight"]                     = "字重",
    ["Notifications"]                   = "通知位置",
    ["Bottom Right"]                    = "右下角",
    ["Theming"]                         = "主题外观",
    ["Theme"]                           = "主题",
    ["Sakura Drift"]                    = "樱花流",
    ["Crimson"]                         = "绯红",
    ["Casing"]                          = "大小写",
    ["Background"]                      = "背景",
    ["Tab"]                             = "标签页",
    ["Outline"]                         = "描边",
    ["Inline"]                          = "内联",
    ["Text"]                            = "文字",
    ["Inactive Text"]                   = "未激活文字",
    ["Accent"]                          = "强调色",
    ["Element"]                         = "元素",
    ["Gradient"]                        = "渐变",
    ["Shadow"]                          = "阴影",
    ["Hovered Element"]                 = "悬停元素",

    -- ===== 通用控件 =====
    ["Save"]                            = "保存",
    ["Reset"]                           = "重置",
    ["Close"]                           = "关闭",
    ["Cancel"]                          = "取消",
    ["Confirm"]                         = "确认",
    ["Yes"]                             = "是",
    ["No"]                              = "否",
    ["On"]                              = "开",
    ["Off"]                             = "关",
    ["Enabled"]                         = "已启用",
    ["Disabled"]                        = "已禁用",
    ["Toggle"]                          = "开关",
    ["Apply"]                           = "应用",
    ["Select"]                          = "选择",
    ["Refresh"]                         = "刷新",
    ["Copied"]                          = "已复制",
    ["Success"]                         = "成功",
    ["Error"]                           = "错误",
    ["Warning"]                         = "警告",
    ["Loading..."]                      = "加载中...",
    ["Keybind"]                         = "按键绑定",
    ["Press a key"]                     = "按下任意按键",
    ["Awaiting input..."]               = "等待输入...",

    -- ===== 活动页 雪橇跑 / 枪战 / 圣诞通行证（截图补词，2026-12-13） =====
    ["Auto Collect Ride Canes"] = "自动收集拐杖糖",
    ["Auto Kill Waves And Boss"] = "自动清波次与首领",
    ["Auto Claim Track Rewards"] = "自动领取通行证奖励",
    ["Auto Claim Tasks Rewards"] = "自动领取任务奖励",
    ["Auto Leave On Death"] = "死亡后自动离开",
    ["Auto Play Minigames"] = "自动玩小游戏",
    ["Auto Buy Shop Items"] = "自动购买商店物品",
    ["Auto Finish Ride"] = "自动完成雪橇",
    ["Auto Hang Mistletoe"] = "自动挂槲寄生",
    ["Auto Join Portal"] = "自动进入传送门",
    ["Christmas Pass"] = "圣诞通行证",
    ["Auto Skip Intro"] = "自动跳过开场",
    ["Sleigh Run"] = "雪橇跑",
    ["Safe Distance"] = "安全距离",
    ["Items To Buy"] = "要购买的物品",
    ["Ride Time"] = "雪橇时长",
    ["Gun Game"] = "枪战小游戏",
    ["Machine"] = "机器",
}

-- 带数字/变量的动态文本："5 / 6 players"、"0 = off"、"Current : ..."
local Rules = {
    { "^%s*Current%s*:%s*",               "当前：" },
    { "(%d+)%s*/%s*(%d+)%s*players",      "%1 / %2 名玩家" },
    { "0%s*=%s*off",                      "0 = 关闭" },
}

-- 键按长度从长到短排序：长标题先命中，短词不会把长句切碎
-- 短词（≤ SHORT）只走整串匹配，防止 no / any / all 这类词污染长句
local SHORT = 4
local orderedKeys = {}
for en in pairs(Translations) do
    if #en > SHORT then
        table.insert(orderedKeys, en)
    end
end
table.sort(orderedKeys, function(a, b) return #a > #b end)

-- 英文原文常带 ( ) [ ] % . + - * ? 这些 Lua 模式魔法字符：
-- 直接把原文当 pattern，括号会被当成分组、% 会转义下一个字符，
-- 结果是长串静默匹配不上（整句里只剩短词被替换，出现中英混杂）。
local function escapePattern(s)
    return (s:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%1"))
end

local CACHE_MAX = 4096
local cache, cacheN = {}, 0

local function translateText(text)
    local hit = cache[text]
    if hit ~= nil then return hit end

    local out = Translations[text]
    if out == nil then
        out = text
        for i = 1, #Rules do
            local new, n = out:gsub(Rules[i][1], Rules[i][2])
            if n > 0 then out = new; break end
        end
        for i = 1, #orderedKeys do
            local en = orderedKeys[i]
            if out:find(en, 1, true) then
                out = out:gsub(escapePattern(en), function() return Translations[en] end)
                if not out:find("%a") then break end   -- 已经全是中文，后面不用再试
            end
        end
    end

    if cacheN >= CACHE_MAX then                    -- 缓存封顶，防止动态文本（帧率/计时）把内存吃满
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
    if not text:find("%a") then return end          -- 纯中文/数字，跳过
    local want = translateText(text)
    if want ~= text then
        writing[gui] = true
        pcall(function() gui.Text = want end)
        writing[gui] = nil
    end
    -- 搜索框占位符
    if gui.ClassName == "TextBox" then
        local pok, ph = pcall(function() return gui.PlaceholderText end)
        if pok and type(ph) == "string" and ph ~= "" and ph:find("%a") then
            local wantPh = translateText(ph)
            if wantPh ~= ph then pcall(function() gui.PlaceholderText = wantPh end) end
        end
    end
end

-- 界面所在的容器；如果目标脚本把 UI 放在别处（workspace、ReplicatedStorage 等），在这里补
-- 除了常规的 CoreGui / PlayerGui，再挂上执行器的 gethui()（很多 hub 把 UI 塞在这个隐藏容器里）

-- ===== 高速补丁：词元闸门 + 批量调度（不改翻译结果，只改热路径成本）=====
local CN_TOKENS = {}
do
    for en in pairs(Translations) do
        for w in en:gmatch("[%a%d]+") do CN_TOKENS[w] = true end
    end
end

local CN_HAS_RULES = true
local CN_CACHE_MAX, CN_CACHE_N = 4096, 0

local _cnRawTranslate = translateText
translateText = function(text)
    local hit = cache[text]
    if hit ~= nil then return hit end
    local skip = #text > 96 or not text:find("%a", 1)
    if not skip then
        skip = true
        for w in text:gmatch("[%a%d]+") do
            if CN_TOKENS[w] then skip = false break end
            -- 词表是子串替换，"Mutations" 也会被 "Mutation" 命中，这里补词干检查
            local stem = w:gsub("ies$", "y"):gsub("es$", ""):gsub("s$", ""):gsub("ed$", ""):gsub("ing$", "")
            if stem ~= w and CN_TOKENS[stem] then skip = false break end
        end
    end
    if skip and not (CN_HAS_RULES and text:find("%d")) then
        CN_CACHE_N = CN_CACHE_N + 1
        if CN_CACHE_N >= CN_CACHE_MAX then cache, CN_CACHE_N = {}, 0 end
        cache[text] = text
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

-- 每个文本控件只挂一次：翻译当前文本 + 监听 Text 变化（脚本晚一步写文本也能翻到）
local function hookGui(gui)
    if hooked[gui] then return end
    hooked[gui] = true
    translateGui(gui)
    pcall(function()
        gui:GetPropertyChangedSignal("Text"):Connect(function() mark(gui) end)
    end)
    if gui.ClassName == "TextBox" then
        pcall(function()
            gui:GetPropertyChangedSignal("PlaceholderText"):Connect(function() mark(gui) end)
        end)
    end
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

-- 首扫：只走 CoreGui / gethui 里已经存在的元素，跳过 PlayerGui 里的游戏自带 UI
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

-- 只在开头补两次，之后靠事件；再留一条 20 秒一次的低频兜底（只走 CoreGui/gethui，不碰 PlayerGui）
local function loop()
    task.wait(3)
    pcall(firstPass)
    task.wait(6)
    pcall(firstPass)
    while true do
        task.wait(20)
    end
end

-- 监听先挂好，再加载目标脚本，保证脚本建 UI 的那一刻就能翻
watchRoots()
pcall(firstPass)
local started = pcall(function() task.spawn(loop) end)

local ok, err = pcall(function()
    loadstring(game:HttpGet("https://scriptblox.com/raw/Snipe-For-Animals-Instant-Snipe-or-Auto-Farm-or-Auto-Train-or-Auto-Quests-or-More-239289"))()
end)
if not ok then
    warn("加载失败:", err)
end

if not started then
    pcall(function() coroutine.resume(coroutine.create(loop)) end)
end
