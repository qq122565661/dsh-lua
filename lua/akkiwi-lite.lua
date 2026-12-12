--[[
  ============================================================
  Throw An Egg Into Space（akkiwi hub）界面汉化
  - 扫描替换型 / 事件驱动：不劫持元表、不改环境函数
  - 词表按"长键优先"匹配，长句先命中，短词不会把长句切碎
  - 短词（≤4 字符，如 None / Any / Save / Load）只做整串匹配
  - 首扫一次 + DescendantAdded + Text 变化事件，几乎不轮询
  - 只在加载瞬间扫 CoreGui / gethui；PlayerGui 只挂事件
  - 词条取自脚本解密串表（1387 条）+ AirFlow UI 库，覆盖全部页面/分组/开关/说明
  用法：整段执行即可，会自动加载原脚本。
  ============================================================
]]

local Translations = {
    ["Egg Space"]                               = "蛋蛋太空",
    ["AKkiwi HUB"]                              = "AKkiwi 中心",
    ["AKkiwiHub"]                               = "AKkiwi 中心",
    ["made with love (et du Luau) by AKkiwi"]   = "由 AKkiwi 用爱（和 Luau）制作",
    ["Main"]                                    = "主界面",
    ["Fleet"]                                   = "机队",
    ["Farm"]                                    = "挂机",
    ["Pets"]                                    = "宠物",
    ["Shop"]                                    = "商店",
    ["Rewards"]                                 = "奖励",
    ["Info"]                                    = "信息",
    ["Settings"]                                = "设置",
    ["Anti-AFK, stop, menu key, configs"]       = "防挂机、全部停止、菜单键、配置",
    ["Daily, offline, index, codes"]            = "每日、离线、图鉴、兑换码",
    ["Live stats"]                              = "实时数据",
    ["Lift, pen size, trails"]                  = "力量、围栏、拖尾",
    ["Sell, favorite, fuse, index"]             = "出售、收藏、融合、图鉴",
    ["Toss, bench, equip"]                      = "投掷、训练、装备",
    ["ANTI-AFK"]                                = "防挂机",
    ["CONTROL"]                                 = "控制",
    ["CONFIGS"]                                 = "配置",
    ["SHARE CONFIG"]                            = "分享配置",
    ["CHRISTMAS EVENT"]                         = "圣诞活动",
    ["OTHER"]                                   = "其他",
    ["REWARDS"]                                 = "奖励",
    ["SPENDING"]                                = "消费",
    ["AUTO SELL"]                               = "自动出售",
    ["AUTO FAVORITE"]                           = "自动收藏",
    ["AUTO FUSE"]                               = "自动融合",
    ["CHARACTER"]                               = "角色",
    ["TRAIN SETTING"]                           = "训练设置",
    ["PLAYER"]                                  = "玩家",
    ["SLOTS"]                                   = "栏位",
    ["TRACK"]                                   = "记录",
    ["INPUT"]                                   = "输入",
    ["Auto Throw"]                              = "自动投掷",
    ["Auto Present"]                            = "自动接礼盒",
    ["Auto Train"]                              = "自动训练",
    ["Auto Curl Boost"]                         = "自动卷举加速",
    ["Auto Equip Best"]                         = "自动装备最佳",
    ["Auto Train time"]                         = "训练时长",
    ["Auto Throw time"]                         = "投掷时长",
    ["Auto Sell"]                               = "自动出售",
    ["Rarity to sell"]                          = "出售稀有度",
    ["Mutation to sell"]                        = "出售变异",
    ["Sell favorited pets too"]                 = "同时出售已收藏宠物",
    ["Weight classes to keep"]                  = "保留重量等级",
    ["Sell when bag has at least"]              = "背包达到此数量即出售",
    ["Auto Favorite"]                           = "自动收藏",
    ["Favorite from rarity"]                    = "收藏稀有度下限",
    ["Favorite mutations"]                      = "收藏变异",
    ["Auto Fuse"]                               = "自动融合",
    ["Max fuse price"]                          = "融合价格上限",
    ["Auto Upgrade Lift"]                       = "自动升级力量",
    ["Auto Buy Best Trail"]                     = "自动购买最佳拖尾",
    ["Auto Upgrade Equip"]                      = "自动升级栏位",
    ["Cash to keep"]                            = "保留现金",
    ["Auto Daily"]                              = "自动每日奖励",
    ["Auto Index Claim"]                        = "自动领取图鉴",
    ["Auto Offline Claim"]                      = "自动领取离线收益",
    ["Auto Daily Quests"]                       = "自动每日任务",
    ["Auto Advent Door"]                        = "自动开启降临日历",
    ["Auto Present Rewards"]                    = "自动领取礼物奖励",
    ["Redeem code"]                             = "兑换码",
    ["Enter to redeem"]                         = "输入以兑换",
    ["Throw power"]                             = "投掷力度",
    ["Anti-AFK"]                                = "防挂机",
    ["Stop all"]                                = "全部停止",
    ["Menu key"]                                = "菜单键",
    ["Config name"]                             = "配置名称",
    ["Config"]                                  = "配置",
    ["Configs"]                                 = "配置",
    ["Saved configs"]                           = "已保存的配置",
    ["Save"]                                    = "保存",
    ["Load"]                                    = "加载",
    ["Delete"]                                  = "删除",
    ["Auto save"]                               = "自动保存",
    ["Auto-load on launch"]                     = "启动时自动加载",
    ["Share my config"]                         = "分享我的配置",
    ["Config code or link"]                     = "配置码或链接",
    ["Import config"]                           = "导入配置",
    ["Import failed"]                           = "导入失败",
    ["Share failed"]                            = "分享失败",
    ["Delete config"]                           = "删除配置",
    ["Search"]                                  = "搜索",
    ["Search..."]                               = "搜索...",
    ["Notifications"]                           = "通知",
    ["No match"]                                = "无匹配结果",
    ["Last action"]                             = "最后动作",
    ["Status"]                                  = "状态",
    ["State"]                                   = "状态",
    ["Loaded"]                                  = "已加载",
    ["Idle"]                                    = "空闲",
    ["Idled"]                                   = "已空闲",
    ["Benching"]                                = "训练中",
    ["Activated"]                               = "已激活",
    ["Enabled"]                                 = "已启用",
    ["Default"]                                 = "默认",
    ["Legendary"]                               = "传说",
    ["Mythical"]                                = "神话",
    ["Common"]                                  = "普通",
    ["Uncommon"]                                = "罕见",
    ["Rare"]                                    = "稀有",
    ["Epic"]                                    = "史诗",
    ["Secret"]                                  = "秘密",
    ["Mutations"]                               = "变异",
    ["Mutation"]                                = "变异",
    ["Rarity"]                                  = "稀有度",
    ["WeightClasses"]                           = "重量等级",
    ["Cash"]                                    = "现金",
    ["Strength"]                                = "力量",
    ["ZoneBest"]                                = "最佳区域",
    ["Presents"]                                = "礼盒",
    ["Quests"]                                  = "任务",
    ["Advent"]                                  = "降临日历",
    ["Christmas Event"]                         = "圣诞活动",
    ["Options"]                                 = "选项",
    ["Other"]                                   = "其他",
    ["Spending"]                                = "消费",
    ["Control"]                                 = "控制",
    ["Sends an F13 key press and a mouse move every 50 s (the game kicks idle benchers after ~17 min)"] = "每 50 秒发送一次 F13 按键和鼠标移动（游戏约 17 分钟会踢掉挂机玩家）",
    ["Turns every automation off"]              = "关闭全部自动化功能",
    ["Shows or hides this window"]              = "显示或隐藏此窗口",
    ["Writes every flagged element to the selected name"] = "把所有已标记的选项写入所选名称",
    ["Save whenever a flagged element changes"] = "任何已标记选项变化时自动保存",
    ["Config loaded when the script starts"]    = "脚本启动时加载的配置",
    ["Uploads your settings and copies a code for your friends"] = "上传你的设置并生成分享码给好友",
    ["Loads a config a friend shared with you"] = "加载好友分享给你的配置",
    ["Presses the TOSS button and stops the power bar at the top (PERFECT). Closes the Welcome and Cash popups for you"] = "按下投掷按钮并在力度条顶端停下（完美）。自动关闭欢迎与现金弹窗",
    ["Clicks the presents that pop up during a throw (more luck)"] = "点击投掷过程中弹出的礼盒（提升运气）",
    ["Sits on your Curl bench and lifts for Strength (no walking needed). With Auto Throw on, alternates both"] = "坐在卷举台上训练力量（无需走动）。开启自动投掷时两者轮换",
    ["Hits the 2x bubble that appears while training"] = "命中训练时出现的 2 倍气泡",
    ["Places the best bag pets in your pen (equipBest every 30 s)"] = "把背包里最好的宠物放进围栏（每 30 秒装备一次最佳）",
    ["Sells bag pets of the chosen rarities. Never sells pets missing from the Index, kept weight classes or pets matching Auto Favorite"] = "出售所选稀有度的背包宠物。不会出售图鉴中缺失的、保留重量等级的、或符合自动收藏的宠物",
    ["Nothing selected = nothing sold. Any = every rarity"] = "不选则不出售。任意 = 全部稀有度",
    ["Mutated pets are only sold if their mutation is selected. Any = every mutation"] = "只有被选中的变异宠物才会出售。任意 = 全部变异",
    ["The game hearts most new pets. On = removes the heart of pets matching the filters, then sells them (pets matching Auto Favorite stay)"] = "游戏会自动给新宠物点爱心。开启 = 先取消符合条件宠物的爱心再出售（符合自动收藏的保留）",
    ["Hearts pets of the chosen rarity or mutation so they are never sold"] = "给所选稀有度或变异的宠物点爱心，使其永不被出售",
    ["Fuses 3 identical non-mutated pets when affordable. The price is huge: effect not yet seen in game"] = "在买得起时融合 3 只相同的未变异宠物。价格极高，游戏中尚未见到实际效果",
    ["Upgrades your Curl Bar (lift) when you can afford it"] = "买得起时升级你的卷举条（力量）",
    ["Buys the best trail you can afford in the Trail Shop and wears your best one"] = "在拖尾商店购买你能买得起的最佳拖尾，并佩戴最好的那一个",
    ["Buys +1 pen slot (max pets placed) when you can afford it"] = "买得起时购买 +1 围栏栏位（提升宠物上场数量）",
    ["Auto spending leaves at least this much cash"] = "自动消费时至少保留这么多现金",
    ["Claims the daily reward (checked every 2 minutes)"] = "领取每日奖励（每 2 分钟检查一次）",
    ["Claims new Index rewards (cash and Strength)"] = "领取新的图鉴奖励（现金和力量）",
    ["Claims the offline cash when the Welcome window is open (never the Robux x10)"] = "欢迎窗口打开时领取离线现金（绝不点 Robux x10）",
    ["Claims finished daily quests (never rerolls)"] = "领取已完成的每日任务（不刷新任务）",
    ["Opens today's free Advent calendar door"] = "打开今天的免费降临日历门",
    ["Claims the reward steps unlocked by your caught presents"] = "领取捕捉礼物所解锁的奖励阶段",
    ["Sets the throw power dial (the game maps it to its own steps)"] = "设置投掷力度刻度（游戏会映射到它自己的档位）",
    ["Minutes of throwing per cycle, when Auto Throw and Auto Train are both on (0 = skip)"] = "同时开启自动投掷与自动训练时，每轮投掷的分钟数（0 = 跳过）",
    ["Minutes of training per cycle, when Auto Throw and Auto Train are both on (0 = skip)"] = "同时开启自动投掷与自动训练时，每轮训练的分钟数（0 = 跳过）",
    ["Waiting for data..."]                     = "正在等待数据...",
    ["Could not read game modules. Features disabled."] = "无法读取游戏模块，相关功能已禁用",
    ["Cash %s | Strength %s | Zone best %.1f"]  = "现金 %s | 力量 %s | 最佳区域 %.1f",
    ["Benching: %s | Toss ok/fail %d/%d"]       = "训练中：%s | 投掷成功/失败 %d/%d",
    ["Pen %d/%d | Bag %d | Tosses %d | Curl Bar %d"] = "围栏 %d/%d | 背包 %d | 投掷 %d | 卷举等级 %d",
    ["e.g. AB3D7KP2"]                           = "例如 AB3D7KP2",
    ["None"]                                    = "无",
    ["Any"]                                     = "任意",
    ["All"]                                     = "全部",
    ["On"]                                      = "开",
    ["Off"]                                     = "关",
    ["Yes"]                                     = "是",
    ["No"]                                      = "否",
    ["Percent of your cash"]                    = "占你现金的百分比",
    [" pets before selling"]                    = " 只后出售",
    ["before selling"]                          = "后出售",
    ["Train Setting"]                           = "训练设置",
    ["Your executor may cause errors"]          = "你的执行器可能导致报错",
    ["Executor: "]                              = "执行器：",
    ["AKkiwi was here 🥝"]                       = "AKkiwi 到此一游 🥝",
    ["Stop"]                                    = "停止",
    ["Toss"]                                    = "投掷",
    ["Bench"]                                   = "训练",
    ["Index"]                                   = "图鉴",
    ["Eggs"]                                    = "蛋",
    ["Boost"]                                   = "加速",
    ["Fuse"]                                    = "融合",
    ["Tosses"]                                  = "投掷次数",
    ["Rebirth"]                                 = "重生",
    ["Trails"]                                  = "拖尾",
    ["Trail"]                                   = "拖尾",
    ["Upgrades"]                                = "升级",
    ["Shared! Code "]                           = "已分享！分享码 ",
    ["Remove "]                                 = "移除 ",
    ["Split"]                                   = "分割",
    ["Stop all automations"]                    = "停止全部自动化",
    ["CODE"]                                    = "兑换码",
    ["Throw An Egg Into Space"]                 = "把蛋扔进太空",
    ["Shared! Code"]                            = "已分享！分享码",
    ["Executor:"]                               = "执行器：",
    ["Stats"]                                   = "统计",
}

-- 动态文本规则（状态行/滑条后缀这类每次都在变的字符串）
local Rules = {
    { "(%d+) pets before selling","%1 只后出售" },
    { "(%d+) min$",              "%1 分钟" },
    { "(%d+) pets",              "%1 只" },
    { "^(%d+) %s*%%$",           "%1%%" },
    { "| Strength ",             "| 力量 " },
    { "| Zone best ",            "| 最佳区域 " },
    { "^Cash ",                  "现金 " },
    { "Benching: ",              "训练中：" },
    { "Toss ok/fail ",           "投掷成功/失败 " },
    { "Pen (%d+)/(%d+)",         "围栏 %1/%2" },
    { "Bag (%d+)",               "背包 %1" },
    { "Tosses (%d+)",            "投掷 %1" },
    { "Curl Bar (%d+)",          "卷举等级 %1" },
    { "toss <%- ok ",            "投掷 <- 成功 " },
    { "toss <%- no result",      "投掷 <- 无结果" },
    { "toss <%- bag full",       "投掷 <- 背包已满" },
    { "toss <%- ",               "投掷 <- " },
    { "bench <%- ",              "训练 <- " },
    { "sellMany <%- ",           "批量出售 <- " },
    { "fuse <%- ",               "融合 <- " },
    { "trail <%- ",              "拖尾 <- " },
    { "upgrade <%- ",            "升级 <- " },
    { "daily <%- ",              "每日 <- " },
}

-- 短词只做整串匹配，避免 On / Off / Any / None 污染长句
local SHORT = 4
local orderedKeys, hasRule = {}, {}
for en, zh in pairs(Translations) do
    if #en > SHORT then
        orderedKeys[#orderedKeys + 1] = en
    end
end
table.sort(orderedKeys, function(a, b) return #a > #b end)

-- 英文原文常带 ( ) [ ] % . + - * ? 这些 Lua 模式魔法字符，必须先转义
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
        out = Translations[text:match("^%s*(.-)%s*$") or text]
    end
    if out == nil then
        out = text
        local changed = false
        for i = 1, #Rules do
            local new, n = out:gsub(Rules[i][1], Rules[i][2])
            if n > 0 then out = new; changed = true end
        end
        for i = 1, #orderedKeys do
            local en = orderedKeys[i]
            if out:find(en, 1, true) then
                out = out:gsub(escapePattern(en), function() return Translations[en] end)
                if not out:find("%a") then break end   -- 已经全是中文，后面的不用再试
            end
        end
        if not changed and out == text then out = text end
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
    if ok and type(text) == "string" and text ~= "" and (text:find("%a") or text:find("%%")) then
        local want = translateText(text)
        if want ~= text then
            writing[gui] = true
            pcall(function() gui.Text = want end)
            writing[gui] = nil
        end
    end
    -- 输入框占位符（配置码、搜索框）
    if gui.ClassName == "TextBox" then
        local pok, ph = pcall(function() return gui.PlaceholderText end)
        if pok and type(ph) == "string" and ph ~= "" and ph:find("%a") then
            local wantPh = translateText(ph)
            if wantPh ~= ph then pcall(function() gui.PlaceholderText = wantPh end) end
        end
    end
end

-- UI 容器：CoreGui / PlayerGui / 执行器 gethui()

-- ===== 高速补丁：词元闸门 + 批量调度（不改翻译结果，只改热路径成本）=====
local CN_TOKENS = {}
do
    for en in pairs(Translations) do
        for w in en:gmatch("[%a%d]+") do CN_TOKENS[w] = true end
    end
end

local CN_HAS_RULES = true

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
            roots[#roots + 1] = obj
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
    pcall(function()
        gui:GetPropertyChangedSignal("PlaceholderText"):Connect(function() mark(gui) end)
    end)
end

local function walk(obj)
    if isTextGui(obj) then hookGui(obj) end
    local ok, kids = pcall(function() return obj:GetChildren() end)
    if ok and kids then
        for i = 1, #kids do walk(kids[i]) end
    end
end

local watched = setmetatable({}, { __mode = "k" })

local function watchRoots()
    for _, root in ipairs(getRoots()) do
        if not watched[root] then
            watched[root] = true
            pcall(function()
                root.DescendantAdded:Connect(function(desc)
                    if isTextGui(desc) then pcall(hookGui, desc) end
                end)
            end)
        end
    end
end

local function firstPass()
    pcall(function() walk(game:GetService("CoreGui")) end)
    pcall(function()
        if gethui then
            local h = gethui()
            if h then pcall(walk, h) end
        end
    end)
end

local function loop()
    task.wait(3); pcall(firstPass)
    task.wait(6); pcall(firstPass)
    while true do
        task.wait(20)
    end
end

watchRoots()
pcall(firstPass)
local started = pcall(function() task.spawn(loop) end)

local ok, err = pcall(function()
    loadstring(game:HttpGet("https://scriptblox.com/raw/Throw-An-Egg-Into-Space-KEYLESSAuto-Throw-Auto-Sell-Auto-Upgrade-Auto-Daily-240101"))()
end)
if not ok then warn("加载失败:", err) end

if not started then
    pcall(function() coroutine.resume(coroutine.create(loop)) end)
end
