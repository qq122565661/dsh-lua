--[[
  ============================================================
  通用汉化模板（扫描替换型）
  - 不劫持元表、不改环境函数，不触发 Luraph 之类的防篡改检测
  - 词表按"长键优先"匹配，不会把 "Steal An Egg" 切成 "偷蛋 An Egg"
  - 事件驱动 + 低频兜底扫描，帧率影响很小
  用法：改下面两处 —— ① 词表 ② 目标脚本
  ============================================================
]]

local Translations = {
    ["If you encounter any bugs while using the script, please report them by opening a ticket in our Discord server."] = "使用脚本遇到问题，请到我们的 Discord 服务器开票反馈。",
    ["Use owned Money potions to stack duration, including while active."] = "使用已有的金币药水叠加时长（激活中也可）。",
    ["Automatically target the x2 bonus when it appears during training"] = "训练中出现 x2 加成时自动点击",
    ["To train and throw together, enable Auto Training + Throw Cycle"] = "想同时训练和投掷，请开启自动训练 + 投掷循环",
    ["Use owned 2x potions to stack duration, including while active."] = "使用已有的2倍药水叠加时长（激活中也可）。",
    ["Use owned 5x potions to stack duration, including while active."] = "使用已有的5倍药水叠加时长（激活中也可）。",
    ["Use owned XP potions to stack duration, including while active."] = "使用已有的经验药水叠加时长（激活中也可）。",
    ["Throw: waiting for native result / background confirmation..."] = "投掷：等待游戏结果/后台确认…",
    ["Join The Server Discord To Get\nAnnoucement and More Script !"] = "加入服务器 Discord 获取\n公告和更多脚本！",
    ["Could not refresh Discord. You can still copy the invite."] = "无法刷新 Discord，仍可复制邀请链接。",
    ["Automatically upgrade the training bar to the next level"] = "自动把训练条升到下一级",
    ["Automatically throw seeds with the power bar at maximum"] = "力量条满时自动投种",
    ["Automatic throw and power bar alignment +20 power"] = "自动投掷并对齐力量条 +20 力量",
    ["Member counts are unavailable on this executor."] = "当前执行器不支持获取成员数。",
    ["Train on your own bar; pause time is preserved."] = "在自己的训练条训练；暂停时间会保留。",
    ["Buy available daily stock with Research Tokens"] = "用研究代币购买每日库存",
    ["Finishing the current throw before stopping..."] = "停止前先完成当前投掷…",
    ["Collect missing event pets in reachable maps"] = "在可达地图收集缺失的活动宠物",
    ["Save every change to Adonis-SAFA/config.json"] = "每次改动都保存到 Adonis-SAFA/config.json",
    ["Hide animals of other players (client only)"] = "隐藏其他玩家的动物（仅客户端）",
    ["Training upgrade affordable; approaching..."] = "训练升级已可负担，正在靠近…",
    ["Discord is busy. Please reopen Home later."] = "Discord 繁忙，请稍后重新打开主页。",
    ["Set a valid Discord invite before copying."] = "复制前请先设置有效的 Discord 邀请。",
    ["Auto claim free gift when it is operating"] = "免费礼物可用时自动领取",
    ["Equip your best plants after every throw."] = "每次投掷后装备最好的植物。",
    ["Leaving training to check plot upgrade..."] = "离开训练去检查田地升级…",
    ["Turn on Training + Throw Cycle to do both"] = "开启训练 + 投掷循环即可同时进行",
    ["Auto Perfect Throw Seed ( Full Power 🔥 )"] = "自动完美投种（满力 🔥）",
    ["Buy and equip the next affordable seed."] = "购买并装备下一个买得起的种子。",
    ["Only after catching a new/better animal"] = "仅在抓到新的/更好的动物后",
    ["Waiting for Food ownership confirmation"] = "等待食物归属确认",
    ["Claim as soon as a new animal is found"] = "发现新动物立即领取",
    ["Waiting for equipped Food confirmation"] = "等待已装备食物确认",
    ["Auto Trainning and Throwing With Loop"] = "循环自动训练与投掷",
    ["Buy the next affordable training bar."] = "购买下一个买得起的训练条。",
    ["Claim unlocked Collection milestones"] = "领取已解锁的收藏里程碑",
    ["Arm a Lucky Throw before each throw"] = "每次投掷前准备幸运投掷",
    ["Keep the session active while away."] = "离开时保持会话活跃。",
    ["Throwing, training, cycle & animals"] = "投掷、训练、循环与动物",
    ["Buy until Potion Target is reached"] = "购买直到达到药水目标",
    ["Buying next Food in background..."] = "后台购买下一种食物…",
    ["Checking the next food upgrade..."] = "检查下一次食物升级…",
    ["On Low Graphics , Hide Others Pet"] = "低画质时隐藏他人宠物",
    ["Selling Backpack in background..."] = "后台出售背包…",
    ["Teleporting outside throw line..."] = "传送到投掷线外…",
    ["Buys only when you can afford it"] = "仅在买得起时购买",
    ["Stop when Collection is complete"] = "收藏完成时停止",
    ["Timing throw: waiting for +20..."] = "调整投掷：等待 +20…",
    ["Alternate training and throwing"] = "交替训练与投掷",
    ["Animal card in the bottom right"] = "右下角动物卡片",
    ["Equip your best pet in backpack"] = "装备背包里最好的宠物",
    ["Auto Throw Food ( Full Power )"] = "自动投食（满力）",
    ["Auto Trainning -> Throw Food 🔁"] = "自动训练 -> 投喂食物 🔁",
    ["Join The Server Discord To Get"] = "加入服务器 Discord 获取",
    ["Waiting for native animal data"] = "等待游戏动物数据",
    ["train once to detect your plot"] = "先训练一次以识别你的田地",
    ["Annoucement and More Script !"] = "公告和更多脚本！",
    ["Auto Sell: Backpack is empty."] = "自动出售：背包是空的。",
    ["Auto Training & Throwing Loop"] = "自动训练与投掷循环",
    ["Claim when the timer is ready"] = "计时器就绪时领取",
    ["Daily, offline & free rewards"] = "每日、离线与免费奖励",
    ["Sell animals not on your plot"] = "出售不在你田地的动物",
    ["Waiting for the next throw..."] = "等待下一次投掷…",
    ["Auto Throw Food (Full Power)"] = "自动投食（满力）",
    ["Retrying Enabled Features..."] = "正在重试已开启功能…",
    ["Auto Trainning Power On Bar"] = "训练时自动保持力量条",
    ["Sell Plants Below Income /s"] = "出售低于收入的植物 /s",
    ["Throw from the line nonstop"] = "在投掷线连续投掷",
    ["Training bench on your plot"] = "你田地里的训练椅",
    ["Auto Buy 2x Training Boost"] = "自动购买2倍训练加成",
    ["Auto Upgrade Trainning Bar"] = "自动升级训练条",
    ["Auto Use Lucky Throw (10x)"] = "自动使用幸运投掷（10倍）",
    ["Auto Use Lucky Throw (50x)"] = "自动使用幸运投掷（50倍）",
    ["Interface, config & system"] = "界面、配置与系统",
    ["Sell When Backpack Reaches"] = "背包达到时出售",
    ["Auto Use Luck Potion (2x)"] = "自动使用幸运药水（2倍）",
    ["Auto Use Luck Potion (5x)"] = "自动使用幸运药水（5倍）",
    ["Auto Use Money Boost (2x)"] = "自动使用金币加成（2倍）",
    ["Preparing plot upgrade..."] = "准备田地升级…",
    ["Ready. Turn On A Feature."] = "就绪，请开启功能。",
    ["Save current settings now"] = "立即保存当前设置",
    ["Sell When Storage Reaches"] = "库存达到时出售",
    ["Waiting for protection..."] = "等待保护中…",
    ["executor has no writefile"] = "执行器不支持 writefile",
    ["Auto Buy Next Plot Level"] = "自动购买下一级田地",
    ["Back to default settings"] = "恢复默认设置",
    ["Going to Sell Animals..."] = "前往出售动物…",
    ["Waiting for inventory..."] = "等待库存…",
    ["Auto Save Config is OFF"] = "自动保存配置已关闭",
    ["Auto Sell Stored Plants"] = "自动出售库存植物",
    ["Hide Your Plant in Plot"] = "在田地隐藏你的植物",
    ["Load settings from file"] = "从文件加载设置",
    ["More slots on your plot"] = "为你田地增加更多槽位",
    ["Sell Interval (Seconds)"] = "出售间隔（秒）",
    ["Train at your own bench"] = "在自己的训练椅训练",
    ["Training Time (Seconds)"] = "训练时间（秒）",
    ["Auto Buy 2x Cash Boost"] = "自动购买2倍金币加成",
    ["Auto Clam Daily Reward"] = "自动领取每日奖励",
    ["Auto Sell All Backpack"] = "自动出售全部背包",
    ["Auto Use XP Boost (2x)"] = "自动使用经验加成（2倍）",
    ["Automatic plot upgrade"] = "自动升级田地",
    ["Discord request failed"] = "Discord 请求失败",
    ["Sell Plants Below (/s)"] = "出售低于（/s）的植物",
    ["Throw Food For Animals"] = "为动物投喂食物",
    ["Training + Throw Cycle"] = "训练 + 投掷循环",
    ["Waiting for plant Sync"] = "等待植物同步",
    ["Auto Buy Dream Potion"] = "自动购买梦境药水",
    ["No items in inventory"] = "库存没有物品",
    ["Auto Claim Free Gift"] = "自动领取免费礼物",
    ["Auto Daily / Offline"] = "自动每日/离线",
    ["Next bow in the shop"] = "商店里的下一把弓",
    ["Upgrade Training Bar"] = "升级训练条",
    ["Auto Sell by Rarity"] = "按稀有度自动出售",
    ["No features match \""] = "没有匹配的功能 \"",
    ["Request unavailable"] = "请求不可用",
    ["Auto Claim Rewards"] = "自动领取奖励",
    ["Auto Upgrade Bench"] = "自动升级训练椅",
    ["Auto Upgrade Fence"] = "自动升级围栏",
    ["Auto buy next food"] = "自动购买下一种食物",
    ["Invite unavailable"] = "邀请链接不可用",
    ["Loading community…"] = "正在加载社区…",
    ["Next Food equipped"] = "已装备下一种食物",
    ["Right Shift · Menu"] = "右 Shift · 菜单",
    ["Training upgrade: "] = "训练升级：",
    ["Auto Online Gifts"] = "自动在线礼物",
    ["Auto Reedeem Code"] = "自动兑换码",
    ["Auto Save Config "] = "自动保存配置 ",
    ["Auto Upgrade Plot"] = "自动升级田地",
    ["DISCORD COMMUNITY"] = "DISCORD 社区",
    ["Auto Save Config"] = "自动保存配置",
    ["Auto Sell: sold "] = "自动出售：已卖出 ",
    ["Automatic claims"] = "自动领取",
    ["Avoid idle kicks"] = "避免挂机被踢",
    ["Copy Invite Link"] = "复制邀请链接",
    ["Copy unavailable"] = "复制不可用",
    ["Hatch when ready"] = "就绪时孵化",
    ["Hide Others Pets"] = "隐藏他人宠物",
    ["Potions & Boosts"] = "药水与加成",
    ["Throws per Cycle"] = "每轮投掷次数",
    ["X2 Throw Speed: "] = "X2 投掷速度：",
    ["ANIMAL RECEIVED"] = "获得动物",
    ["Auto Equip Best"] = "自动装备最佳",
    ["Auto Secret Egg"] = "自动秘密蛋",
    ["Backpack Pets: "] = "背包宠物：",
    ["Fast Throw Seed"] = "快速投种",
    ["Stored Plants: "] = "库存植物：",
    ["Throws Per Turn"] = "每轮投掷次数",
    ["Throws per Turn"] = "每轮投掷次数",
    ["no charges left"] = "没有剩余次数",
    ["Auto Dreamland"] = "自动梦境岛",
    ["Food waiting: "] = "等待食物：",
    ["Hide My Plants"] = "隐藏我的植物",
    ["PLANT RECEIVED"] = "获得植物",
    ["Plot upgrade: "] = "田地升级：",
    ["Search results"] = "搜索结果",
    ["Use free spins"] = "使用免费次数",
    ["X2 Throw Speed"] = "X2 投掷速度",
    ["no config file"] = "没有配置文件",
    ["Adonis HUB V2"] = "ADONIS 中心",
    ["Auto Sell All"] = "自动全部出售",
    ["Auto Training"] = "自动训练",
    ["Backpack Pets"] = "背包宠物",
    ["Buy Next Food"] = "购买下一种食物",
    ["Loaded config"] = "已加载配置",
    ["Menu action: "] = "菜单操作：",
    ["Potion Target"] = "药水目标",
    ["Stop at 24/24"] = "24/24 停止",
    ["Stored Plants"] = "库存植物",
    ["Auto Buy Bow"] = "自动购买弓",
    ["Throw A Seed"] = "投掷种子",
    ["Waiting for "] = "等待 ",
    ["Auto Sell: "] = "自动出售：",
    ["Auto Tap X2"] = "自动点击 X2",
    ["Boost FPS: "] = "提升帧率：",
    ["Bug Reports"] = "问题反馈",
    ["Catch Popup"] = "捕获弹窗",
    ["Lucky Throw"] = "幸运投掷",
    ["Members: --"] = "成员：--",
    ["My Plants: "] = "我的植物：",
    ["Training..."] = "训练中…",
    ["ADONIS HUB"] = "ADONIS 中心",
    ["Adonis HUB"] = "ADONIS 中心",
    ["Adonis Hub"] = "ADONIS 中心",
    ["Auto Train"] = "自动训练",
    ["Close Menu"] = "关闭菜单",
    ["Equip Best"] = "装备最佳",
    ["Item Boost"] = "物品加成",
    ["Online: --"] = "在线：--",
    ["Wrong game"] = "游戏不对",
    ["Auto Sell"] = "自动出售",
    ["Auto Spin"] = "自动转盘",
    ["Boost FPS"] = "提升帧率",
    ["Completed"] = "已完成",
    ["Data Ping"] = "数据延迟",
    ["Dreamland"] = "梦境岛",
    ["Income: $"] = "收入：$",
    ["Legendary"] = "传说",
    ["MAX LEVEL"] = "满级",
    ["Main Farm"] = "主农场",
    ["Max Level"] = "满级",
    ["Members: "] = "成员：",
    ["Anti AFK"] = "防挂机",
    ["Backpack"] = "背包",
    ["Complete"] = "完成",
    ["Cooldown"] = "冷却中",
    ["Favorite"] = "收藏",
    ["Minimize"] = "最小化",
    ["Mutation"] = "变异",
    ["Mythical"] = "神话",
    ["Online: "] = "在线：",
    ["Rarity: "] = "稀有度：",
    ["SELL ALL"] = "全部出售",
    ["Settings"] = "设置",
    ["Uncommon"] = "优秀",
    ["Upgrades"] = "升级",
    ["ALL OFF"] = "全部关闭",
    ["Animals"] = "动物",
    ["Charges"] = "次数",
    ["Copied!"] = "已复制！",
    ["Granted"] = "已获得",
    ["Nothing"] = "无",
    ["Running"] = "运行中",
    ["Setting"] = "设置",
    ["Skipped"] = "已跳过",
    ["Standby"] = "待机",
    ["State: "] = "状态：",
    ["Stopped"] = "已停止",
    ["Storage"] = "库存",
    ["Throw: "] = "投掷：",
    ["Upgrade"] = "升级",
    ["Common"] = "普通",
    ["Config"] = "配置",
    ["Custom"] = "自定义",
    ["Divine"] = "神圣",
    ["Income"] = "收入",
    ["Loaded"] = "已加载",
    ["Potion"] = "药水",
    ["Rarity"] = "稀有度",
    ["Secret"] = "隐秘",
    ["Target"] = "目标",
    ["Armed"] = "已准备",
    ["Boost"] = "加成",
    ["Coins"] = "金币",
    ["Empty"] = "空",
    ["Godly"] = "神级",
    ["Hatch"] = "孵化",
    ["Maxed"] = "已满级",
    ["Owned"] = "已拥有",
    ["Power"] = "力量",
    ["Speed"] = "速度",
    ["coins"] = "金币",
    ["equip"] = "装备",
    ["items"] = "个",
    ["Busy"] = "处理中",
    ["Epic"] = "史诗",
    ["Home"] = "主页",
    ["Idle"] = "空闲",
    ["Menu"] = "菜单",
    ["Plan"] = "计划",
    ["Rare"] = "稀有",
    ["Shop"] = "商店",
    ["PET"] = "宠物",

    -- ===== 雪景球 / 圣诞活动（截图补词，2026-12-13） =====
    ["Snow Globe fuse, Advent & Christmas Pass"] = "雪景球合成 · 降临历 · 圣诞通行证",
    ["Snow Globe Index: fuses 3 animals that all turn into a missing event pet and throws to catch them when you have fewer than 3. Daily Goals / Tasks / Weekly Challenge do and claim their goals (throw, train, fuse). Advent is claimed without moving."] = "雪景球图鉴：合成 3 只动物，全部转化为未获得的活动宠物；不足 3 只时自动投掷捕捉。每日目标 / 任务 / 每周挑战会自动完成并领取（投掷、训练、合成）。降临历领取时无需移动。",
    ["Auto Collect Snow globe Index"] = "自动收集雪景球图鉴",
    ["Fuses 3 animals that all turn into a missing event pet; throws to catch them if you lack 3"] = "合成 3 只动物，全部转化为未获得的活动宠物；不足 3 只时投掷捕捉",
    ["Snow Globe has ended"] = "雪景球活动已结束",
    ["Turn on a Snow Globe feature"] = "开启任意雪景球功能",
    ["Snow Globe Event"] = "雪景球活动",
    ["Snow Globe Index"] = "雪景球图鉴",
    ["Auto Claim Advent Calendar"] = "自动领取降临历",
    ["Claim today's Advent Calendar reward once per day"] = "每天领取一次当天降临历奖励",
    ["Does and claims the 3 daily goals (throw, train, fuse), playtime and the all-done bonus"] = "完成并领取 3 个每日目标（投掷/训练/合成）、在线时长与全完成奖励",
    ["Does and claims the Tasks tab (throw, train, fuse) tier by tier"] = "逐层完成并领取任务页（投掷/训练/合成）",
    ["Throws for the Weekly Challenge and claims it"] = "为每周挑战投掷并自动领取",
    ["Auto Weekly Challenge"] = "自动每周挑战",
    ["Auto Daily Goals"] = "自动每日目标",
    ["Toggle: RightControl"] = "开关：RightControl",
    ["Search features..."] = "搜索功能…",
    ["Posters filled"] = "海报已填",
    ["Snowflakes"] = "雪花",
    ["Fusions"] = "合成",
    ["Wanted:"] = "需求：",
    ["ready to claim"] = "可领取",
    ["Advent"] = "降临历",
    ["Weekly"] = "每周",
    ["CHRISTMAS"] = "圣诞",
    ["Christmas"] = "圣诞",
    ["Snow globe"] = "雪景球",
    ["Week "] = "周 ",
    ["Snow Globe"] = "雪景球",
    ["Auto Tasks"] = "自动任务",
    ["Any Animal"] = "任意动物",
}
-- 键按长度从长到短排序：长标题先命中，短词不会把长句切碎
local orderedKeys = {}
for en in pairs(Translations) do
    table.insert(orderedKeys, en)
end
table.sort(orderedKeys, function(a, b) return #a > #b end)

local cache = {}

local function translateText(text)
    local hit = cache[text]
    if hit ~= nil then return hit end

    local out = Translations[text]
    if out == nil then
        out = text
        for _, en in ipairs(orderedKeys) do
            if out:find(en) then
                out = out:gsub(en, function() return Translations[en] end)
            end
        end
    end

    cache[text] = out
    return out
end

local function isTextGui(gui)
    local class = gui.ClassName
    return class == "TextLabel" or class == "TextButton" or class == "TextBox"
end

local function translateGui(gui)
    local ok, text = pcall(function() return gui.Text end)
    if not ok or type(text) ~= "string" or text == "" then return end
    if not text:find("%a") then return end          -- 纯中文/数字，跳过
    local want = translateText(text)
    if want ~= text then
        pcall(function() gui.Text = want end)
    end
end

-- 界面所在的容器；如果目标脚本把 UI 放在别处（workspace、ReplicatedStorage 等），在这里补

-- ===== 高速补丁：词元闸门 + 批量调度（不改翻译结果，只改热路径成本）=====
local CN_TOKENS = {}
do
    for en in pairs(Translations) do
        for w in en:gmatch("[%a%d]+") do CN_TOKENS[w] = true end
    end
end

local CN_HAS_RULES = false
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
    local roots = {}
    pcall(function() table.insert(roots, game:GetService("CoreGui")) end)
    pcall(function() table.insert(roots, game:GetService("Players").LocalPlayer.PlayerGui) end)
    return roots
end

local function onAdded(desc)
    if isTextGui(desc) then
        translateGui(desc)
        task.delay(0.08, function() pcall(translateGui, desc) end)
        task.delay(0.4, function() pcall(translateGui, desc) end)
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

local function scanPass()
    for _, root in ipairs(getRoots()) do
        local ok, list = pcall(function() return root:GetDescendants() end)
        if ok and list then
            CN_SCAN_N = (CN_SCAN_N or 0)

            for _, gui in ipairs(list) do

                CN_SCAN_N = CN_SCAN_N + 1

                if CN_SCAN_N % 200 == 0 then task.wait() end
                if isTextGui(gui) then
                    translateGui(gui)
                end
            end
        end
    end
end

local function loop()
    local start = os.clock()
    local fast = true
    while true do
        watchRoots()
        pcall(scanPass)
        if fast and (os.clock() - start) > 30 then
            fast = false
        end
        task.wait(fast and 2.5 or 5)      -- 前 30 秒 1.2 秒一轮，之后 4 秒一轮
    end
end

-- 监听先挂好，再加载目标脚本，保证脚本建 UI 的那一刻就能翻
watchRoots()
local started = pcall(function() task.spawn(loop) end)

local ok, err = pcall(function()
    loadstring(game:HttpGet("https://raw.githubusercontent.com/caubebietbuon/Misozz/main/Adonis.lua"))()
end)
if not ok then
    warn("加载失败:", err)
end

if not started then
    pcall(function() coroutine.resume(coroutine.create(loop)) end)
end


-- ===== 高速补丁·扫描型模板：给既有实例挂 Text 变更钩子，扫描让帧 =====
local _cnTranslateGui = translateGui
local CN_HOOKED = setmetatable({}, { __mode = "k" })
translateGui = function(gui)
    _cnTranslateGui(gui)
    if CN_HOOKED[gui] then return end
    CN_HOOKED[gui] = true
    pcall(function() gui:GetPropertyChangedSignal("Text"):Connect(function() mark(gui) end) end)
end
-- ===== 补丁结束 =====

