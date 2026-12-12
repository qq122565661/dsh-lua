--[[
  ============================================================
  Soraness Hub 汉化版（多游戏 / Steal with Spider Arms 等）
  ------------------------------------------------------------
  - 扫描替换型、事件驱动：只改 GUI 的 Text / PlaceholderText
  - 不劫持元表、不改原脚本逻辑，卸载即恢复（_G.SoranessCN_Unload()）
  - 词表长键优先，长句先命中；短词（≤4 字符）只做整串匹配
  - 数字/百分比/列表这类动态文本走规则（时间、N 个选项、图鉴编号…）
  - 未收录的长句走词根兜底（Auto/Farm/Pets… 逐词意译）
  - 首扫一次 + DescendantAdded + Text 变化事件 + 定时补扫
  - 覆盖：9 个页签（首页/自动挂机/蛋/宠物/成长/奖励/活动/世界/设置）、
          卡密界面、下拉框与多选框、状态栏与说明文字
  用法：整段执行即可，会自动加载原脚本。
  ============================================================
]]

local Dict = {
    ["A stable device identifier is unavailable."]    = "无法获取稳定的设备标识。",
    ["Access"]                                        = "授权",
    ["Access active"]                                 = "授权有效",
    ["Access active."]                                = "授权有效。",
    ["Access begins at first activation."]            = "授权从首次激活起计时。",
    ["Access changed. Activate Key to request access again."] = "授权已变更，请重新激活卡密。",
    ["Access check timed out. Retrying..."]           = "授权校验超时，正在重试...",
    ["Access connection could not verify the session. Checking again..."] = "授权连接无法校验会话，正在重新检查...",
    ["Access connection disconnected. Reconnecting..."] = "授权连接已断开，正在重连...",
    ["Access connection unavailable. Retrying..."]    = "授权连接不可用，正在重试...",
    ["Access could not be verified. Enter your key again."] = "授权验证失败，请重新输入卡密。",
    ["Access expired"]                                = "授权已过期",
    ["Access expired. Activate Key again."]           = "授权已过期，请重新激活卡密。",
    ["Access paused while checking revocations."]     = "正在检查撤销名单，授权暂时挂起。",
    ["Access response invalid. Activate Key to retry."] = "授权返回无效，请重新激活卡密后重试。",
    ["Access service unavailable."]                   = "授权服务不可用。",
    ["Access service unavailable. Retrying..."]       = "授权服务不可用，正在重试...",
    ["Access ticket unavailable."]                    = "授权票据获取失败。",
    ["Activate Key"]                                  = "激活卡密",
    ["Activate your key"]                             = "激活卡密",
    ["Active"]                                        = "已激活",
    ["Activity"]                                      = "状态",
    ["Admin Egg / Glitch"]                            = "管理员蛋 / 漏洞",
    ["AirFlow key input unavailable."]                = "AirFlow 卡密输入不可用。",
    ["Allowed Biomes"]                                = "允许区域",
    ["Allowed Mutations"]                             = "允许变异",
    ["Allowed Rarities"]                              = "允许稀有度",
    ["Alternate Stealing and Training"]               = "偷蛋与训练交替",
    ["Anti-AFK"]                                      = "防挂机踢出",
    ["Applies to all games"]                          = "适用于所有游戏",
    ["Apply"]                                         = "应用",
    ["Are you sure?"]                                 = "确定吗？",
    ["Arm Skins"]                                     = "手臂皮肤",
    ["Auto Buy Next Coin Stomp"]                      = "自动购买下一个金币砸地",
    ["Auto Claim Available Daily Reward"]             = "自动领取可用的每日奖励",
    ["Auto Claim Eligible Community Gift"]            = "自动领取可领的社区礼物",
    ["Auto Claim Index Rewards"]                      = "自动领取图鉴奖励",
    ["Auto Claim Offline Earnings"]                   = "自动领取离线收益",
    ["Auto Equip Best Owned Stomp"]                   = "自动装备最佳已拥有砸地",
    ["Auto Equip Best Pets"]                          = "自动装备最佳宠物",
    ["Auto Equip Maximum Owned Arms"]                 = "自动装备最多已拥有手臂",
    ["Auto Execute"]                                  = "自动执行",
    ["Auto Farm"]                                     = "自动挂机",
    ["Auto Favorite Selection"]                       = "自动收藏所选",
    ["Auto Hatch Ready Eggs"]                         = "自动孵化就绪的蛋",
    ["Auto Load Selected Profile"]                    = "自动加载所选配置",
    ["Auto Load and Smash Carried Eggs"]              = "自动装载并砸碎携带的蛋",
    ["Auto Process Selected Stored Eggs"]             = "自动处理已选仓库蛋",
    ["Auto Sell Eligible Unequipped Pets"]            = "自动出售符合条件的未装备宠物",
    ["Auto Steal Eggs"]                               = "自动偷蛋",
    ["Auto Train at Event Machine"]                   = "在活动训练机自动训练",
    ["Auto Train at Own Base"]                        = "在自家基地自动训练",
    ["Auto Upgrade Pen / Unlock Machine"]             = "自动升级围栏 / 解锁机器",
    ["Auto Upgrade Smasher"]                          = "自动升级砸蛋机",
    ["Auto Upgrade Trainer"]                          = "自动升级训练机",
    ["Automatic execution after teleport is unavailable."] = "传送后自动执行不可用。",
    ["Automation is off."]                            = "自动化已关闭",
    ["Availability"]                                  = "可用性",
    ["Back"]                                          = "返回",
    ["Base Upgrades"]                                 = "基地升级",
    ["Beach"]                                         = "海滩",
    ["Biome"]                                         = "区域",
    ["Boosted Training"]                              = "加成训练",
    ["Button"]                                        = "按钮",
    ["Cancel"]                                        = "取消",
    ["Candy"]                                         = "糖果",
    ["Canyon"]                                        = "峡谷",
    ["Cave"]                                          = "洞穴",
    ["Changes interface text immediately. Game and item names stay unchanged."] = "立即更改界面文字，游戏名与物品名保持不变。",
    ["Checking access after connection recovery..."]  = "连接恢复后正在重新验证授权...",
    ["Checking access..."]                            = "正在验证授权...",
    ["Checking your saved key..."]                    = "正在验证已保存的卡密...",
    ["Chicken"]                                       = "鸡",
    ["Claim Activity"]                                = "领取状态",
    ["Claim All Available Index Rewards"]             = "一键领取全部图鉴奖励",
    ["Clear all"]                                     = "清空",
    ["Clipboard unavailable. Links are displayed as text."] = "剪贴板不可用，链接会以文字显示。",
    ["Close"]                                         = "关闭",
    ["Code"]                                          = "兑换码",
    ["Codes"]                                         = "兑换码",
    ["Common"]                                        = "普通",
    ["Compact"]                                       = "紧凑",
    ["Config"]                                        = "配置",
    ["Config Profiles"]                               = "配置存档",
    ["Configs"]                                       = "配置",
    ["Confirm"]                                       = "确认",
    ["Copied"]                                        = "已复制",
    ["Copy"]                                          = "复制",
    ["Cosmic"]                                        = "宇宙级",
    ["Cosmos"]                                        = "宇宙",
    ["Credits"]                                       = "鸣谢",
    ["Crocodile"]                                     = "鳄鱼",
    ["Custom images are unavailable on this executor."] = "此执行器不支持自定义图片。",
    ["Daily & Free Rewards"]                          = "每日与免费奖励",
    ["Default"]                                       = "默认",
    ["Delete"]                                        = "删除",
    ["Desert"]                                        = "沙漠",
    ["Device identifier unavailable in this executor. Update it and run again."] = "执行器无法获取设备标识，请更新后重试。",
    ["Disabled"]                                      = "已禁用",
    ["Discord"]                                       = "Discord",
    ["Display"]                                       = "显示",
    ["Divine"]                                        = "神圣",
    ["Download access expired. Activate Key again."]  = "下载授权已过期，请重新激活卡密。",
    ["Download paused. Try again shortly."]           = "下载已暂停，请稍后重试。",
    ["Download timed out. Activate Key to retry."]    = "下载超时，请激活卡密后重试。",
    ["Download unavailable."]                         = "下载不可用。",
    ["Download unavailable. Activate Key to retry."]  = "下载不可用，请激活卡密后重试。",
    ["Dragon"]                                        = "龙",
    ["Dropdown"]                                      = "下拉框",
    ["EGGS"]                                          = "蛋",
    ["Edit"]                                          = "编辑",
    ["Egg Farming"]                                   = "偷蛋挂机",
    ["Egg Machine"]                                   = "砸蛋机",
    ["Egg Priority"]                                  = "偷蛋优先级",
    ["Eggs"]                                          = "蛋",
    ["Enabled"]                                       = "已启用",
    ["English"]                                       = "English",
    ["Enter a key or select Get Key."]                = "输入卡密，或点「获取卡密」。",
    ["Epic"]                                          = "史诗",
    ["Equip Selected Arm Count"]                      = "装备已选数量",
    ["Equip Selected Pet"]                            = "装备已选宠物",
    ["Equip Selected Skin"]                           = "装备已选皮肤",
    ["Equipment & Favorites"]                         = "装备与收藏",
    ["Equipped Arm Count"]                            = "已装备手臂数量",
    ["Error"]                                         = "错误",
    ["Event"]                                         = "活动",
    ["Event Status"]                                  = "活动状态",
    ["Executor Support"]                              = "执行器支持",
    ["Export"]                                        = "导出",
    ["FRAME RATE"]                                    = "帧率",
    ["Farm Activity"]                                 = "挂机状态",
    ["Farm Cycle"]                                    = "挂机循环",
    ["Favorite"]                                      = "收藏",
    ["Favorite Selected Pets"]                        = "收藏已选宠物",
    ["Favorites"]                                     = "收藏",
    ["Feature list"]                                  = "功能列表",
    ["Features"]                                      = "功能",
    ["Fill Capacity Before Smashing"]                 = "装满后再砸",
    ["Finish Partial Selected Batch"]                 = "完成已选的部分批次",
    ["Frog"]                                          = "青蛙",
    ["Game stats"]                                    = "游戏数据",
    ["General"]                                       = "通用",
    ["Get Key"]                                       = "获取卡密",
    ["Getting link…"]                                 = "正在获取链接…",
    ["Golden"]                                        = "黄金",
    ["Groupbox"]                                      = "分组",
    ["Guardian"]                                      = "守卫",
    ["HTTP request support is missing."]              = "缺少 HTTP 请求支持。",
    ["Hatching"]                                      = "孵化",
    ["Hide Other Players Pets"]                       = "隐藏其他玩家宠物",
    ["Hide Your Pets"]                                = "隐藏自己的宠物",
    ["Highest Base Income"]                           = "基础收益最高",
    ["Highest Income"]                                = "收益最高",
    ["Highest Rarity"]                                = "稀有度最高",
    ["Hold Selected Pet"]                             = "抱起已选宠物",
    ["Home"]                                          = "首页",
    ["Hotkeys"]                                       = "快捷键",
    ["INCOME/SEC"]                                    = "每秒收益",
    ["Immortal"]                                      = "不朽",
    ["Import"]                                        = "导入",
    ["Inactive"]                                      = "未激活",
    ["Incorrect game release."]                       = "游戏版本不匹配。",
    ["Index Biome"]                                   = "图鉴区域",
    ["Index Rewards"]                                 = "图鉴奖励",
    ["Info"]                                          = "信息",
    ["Installed"]                                     = "已安装",
    ["Invalid access timestamp."]                     = "授权时间戳无效。",
    ["Inventory Order"]                               = "背包顺序",
    ["Jungle"]                                        = "丛林",
    ["Keybind"]                                       = "快捷键",
    ["Kraken"]                                        = "海怪",
    ["Label"]                                         = "标签",
    ["Language"]                                      = "语言",
    ["Largest"]                                       = "体积最大",
    ["Legendary"]                                     = "传说",
    ["License key"]                                   = "卡密",
    ["Limits"]                                        = "上限",
    ["Link Copied. Paste it into your browser."]      = "链接已复制，请粘贴到浏览器打开。",
    ["Load"]                                          = "加载",
    ["Loading"]                                       = "加载中",
    ["Loading Soraness Hub…"]                         = "正在加载 Soraness 中心…",
    ["Loading settings..."]                           = "正在加载设置...",
    ["Loading..."]                                    = "加载中...",
    ["Luau compilation support is missing."]          = "缺少 Luau 编译支持。",
    ["MONEY"]                                         = "金币",
    ["Machine Availability"]                          = "机器可用性",
    ["Mammoth"]                                       = "猛犸",
    ["Meadow"]                                        = "草原",
    ["Missing Index"]                                 = "缺少图鉴",
    ["Missing Pets"]                                  = "缺少宠物",
    ["Name"]                                          = "名称",
    ["Native Performance Mode"]                       = "原生性能模式",
    ["Navigation"]                                    = "导航",
    ["Nearest"]                                       = "最近",
    ["Next"]                                          = "下一个",
    ["Night & Reset"]                                 = "夜晚与重置",
    ["No"]                                            = "否",
    ["No matches"]                                    = "没有匹配",
    ["No results"]                                    = "没有结果",
    ["None"]                                          = "无",
    ["Nothing here yet"]                              = "这里还什么都没有",
    ["OFF"]                                           = "关",
    ["OK"]                                            = "确定",
    ["ON"]                                            = "开",
    ["Ocean"]                                         = "海洋",
    ["Off"]                                           = "关",
    ["Ogre"]                                          = "食人魔",
    ["On"]                                            = "开",
    ["Open"]                                          = "打开",
    ["Overview"]                                      = "总览",
    ["Owned Arm Skin"]                                = "已拥有手臂皮肤",
    ["PETS"]                                          = "宠物",
    ["PING"]                                          = "延迟",
    ["Paragraph"]                                     = "说明",
    ["Paste your SH-EH key"]                          = "粘贴 SH-EH 卡密",
    ["Pen"]                                           = "围栏",
    ["Pen off"]                                       = "围栏：关",
    ["Pen on"]                                        = "围栏：开",
    ["Permanent admin access active."]                = "永久管理员授权已生效。",
    ["Pet Protections"]                               = "宠物保护",
    ["Pets"]                                          = "宠物",
    ["Place Selected Pet in Own Pen"]                 = "放入自家围栏",
    ["Players"]                                       = "玩家",
    ["Preparing interface"]                           = "正在准备界面",
    ["Previous"]                                      = "上一个",
    ["Profile"]                                       = "配置",
    ["Profile Name"]                                  = "配置名称",
    ["Profiles"]                                      = "配置",
    ["Profiles and access are saved for this session. Disk saving is unavailable."] = "配置与授权仅在本次会话内有效，磁盘保存不可用。",
    ["Profiles are saved on this device."]            = "配置已保存在本设备。",
    ["Profiles ready"]                                = "配置就绪",
    ["Progression"]                                   = "成长",
    ["Protect Mutated Pets"]                          = "保护变异宠物",
    ["Protect Pets Larger Than 1.5x"]                 = "保护大于 1.5 倍的宠物",
    ["Publish"]                                       = "发布",
    ["Rainbow"]                                       = "彩虹",
    ["Rare"]                                          = "稀有",
    ["Ready"]                                         = "就绪",
    ["Reconnecting with your saved key..."]           = "正在用已保存的卡密重连...",
    ["Redeem Code"]                                   = "兑换",
    ["Refresh"]                                       = "刷新",
    ["Release could not load. Run the latest loadstring."] = "版本加载失败，请重新运行最新 loadstring。",
    ["Reset"]                                         = "重置",
    ["Return to Own Base"]                            = "返回自家基地",
    ["Revocation status unavailable. Checking again..."] = "撤销状态不可用，正在重新检查...",
    ["Rewards"]                                       = "奖励",
    ["Rex"]                                           = "霸王龙",
    ["Rosy Egg"]                                      = "玫瑰蛋",
    ["SESSION"]                                       = "会话",
    ["STRENGTH"]                                      = "力量",
    ["Save"]                                          = "保存",
    ["Saved Profiles"]                                = "已保存配置",
    ["Scorpion"]                                      = "蝎子",
    ["Script Language"]                               = "脚本语言",
    ["Search"]                                        = "搜索",
    ["Search..."]                                     = "搜索...",
    ["Secret"]                                        = "隐秘",
    ["Section"]                                       = "板块",
    ["Select all"]                                    = "全选",
    ["Select stored eggs for a planned batch preview."] = "选择仓库中的蛋，预览批量结果。",
    ["Selected Pet"]                                  = "已选宠物",
    ["Selected Stored Eggs"]                          = "已选仓库蛋",
    ["Sell Rarity Whitelist"]                         = "出售稀有度白名单",
    ["Sell Species Blacklist"]                        = "出售物种黑名单",
    ["Sell Species Whitelist"]                        = "出售物种白名单",
    ["Selling Filters"]                               = "出售筛选",
    ["Session"]                                       = "本次会话",
    ["Settings"]                                      = "设置",
    ["Shiny"]                                         = "闪光",
    ["Shortest Return"]                               = "回程最短",
    ["Show Config Text"]                              = "显示配置文本",
    ["Similar Base Income"]                           = "基础收益相近",
    ["Size"]                                          = "尺寸",
    ["Sky"]                                           = "天空",
    ["Slider"]                                        = "滑条",
    ["Smash Luck & Size Preview"]                     = "砸蛋运气与大小预览",
    ["Smasher"]                                       = "砸蛋机",
    ["Smasher off"]                                   = "砸蛋机：关",
    ["Smasher on"]                                    = "砸蛋机：开",
    ["Soraness Hub"]                                  = "Soraness 中心",
    ["Speckled Egg"]                                  = "斑纹蛋",
    ["Spider"]                                        = "蜘蛛",
    ["Spider Arms"]                                   = "蜘蛛臂",
    ["Spotted Pond Egg"]                              = "斑点池塘蛋",
    ["Start"]                                         = "开始",
    ["Stats"]                                         = "统计",
    ["Status"]                                        = "状态",
    ["Steal > Return > Smash > Hatch > Equip"]        = "偷取 > 返回 > 砸开 > 孵化 > 装备",
    ["Stealing Duration (seconds)"]                   = "偷蛋时长（秒）",
    ["Stomps"]                                        = "砸地",
    ["Stop"]                                          = "停止",
    ["Stop All"]                                      = "全部停止",
    ["Stored Egg Batch Order"]                        = "仓库蛋批次顺序",
    ["Stored Eggs & Hatching"]                        = "仓库蛋与孵化",
    ["Stored Processing"]                             = "仓库处理",
    ["Streamer Mode"]                                 = "主播模式",
    ["Success"]                                       = "成功",
    ["Swamp"]                                         = "沼泽",
    ["Tab"]                                           = "标签页",
    ["Take Loaded Eggs Back"]                         = "取回已装载的蛋",
    ["Target 0 uses the native maximum. The reserve also applies to coin stomps."] = "目标 0 表示使用游戏原生上限；保留额度同样作用于金币砸地。",
    ["Target Filters"]                                = "目标筛选",
    ["Theme"]                                         = "主题",
    ["This client cannot use the new access service."] = "此客户端无法使用新版授权服务。",
    ["Time left"]                                     = "剩余时间",
    ["Titan"]                                         = "泰坦",
    ["Toggle"]                                        = "开关",
    ["Train Until Biome Unlocked"]                    = "训练到区域解锁",
    ["Trainer"]                                       = "训练机",
    ["Trainer off"]                                   = "训练机：关",
    ["Trainer on"]                                    = "训练机：开",
    ["Training"]                                      = "训练",
    ["Training Activity"]                             = "训练状态",
    ["Training Duration (seconds)"]                   = "训练时长（秒）",
    ["Training Target Biome"]                         = "训练目标区域",
    ["Try again"]                                     = "重试",
    ["Tundra"]                                        = "冻原",
    ["UI library unavailable after three attempts. Check your connection and run again."] = "界面库三次加载失败，请检查网络后重试。",
    ["Uncommon"]                                      = "少见",
    ["Unequip Selected Pet"]                          = "卸下已选宠物",
    ["Unlock all features with your license key."]    = "用卡密解锁全部功能。",
    ["Update"]                                        = "更新",
    ["Update changed while loading. Run the fresh loadstring."] = "加载期间版本已变更，请重新运行最新 loadstring。",
    ["Update could not load. Run the fresh loadstring."] = "更新加载失败，请重新运行最新 loadstring。",
    ["Update unavailable. Run the fresh loadstring."] = "更新不可用，请重新运行最新 loadstring。",
    ["Updating Soraness Hub…"]                        = "正在更新 Soraness 中心…",
    ["Upgrade Activity"]                              = "升级状态",
    ["Upgrade Limits"]                                = "升级上限",
    ["Upgrade Priority"]                              = "升级优先级",
    ["Uses an available native training seat while the boosted machine is active. Other character actions take turns."] = "加成机器激活时使用可用的原生训练位；其他角色动作会轮流执行。",
    ["Version"]                                       = "版本",
    ["Void"]                                          = "虚空",
    ["Volcano"]                                       = "火山",
    ["Waiting: event training machine is inactive"]   = "等待中：活动训练机未激活",
    ["Waiting: no active Admin Egg event"]            = "等待中：当前没有管理员蛋活动",
    ["Warning"]                                       = "警告",
    ["Warp to Loaded Biome"]                          = "传送到已加载区域",
    ["WebSocket access support is missing."]          = "缺少 WebSocket 支持。",
    ["Welcome back"]                                  = "欢迎回来",
    ["Whale"]                                         = "鲸鱼",
    ["Window"]                                        = "窗口",
    ["World"]                                         = "世界",
    ["World Status"]                                  = "世界状态",
    ["Yes"]                                           = "是",
    ["activity"]                                      = "状态",
    ["by Soraness"]                                   = "作者 Soraness",
    ["clear all"]                                     = "清空",
    ["compact"]                                       = "紧凑",
    ["default"]                                       = "默认",
    ["export"]                                        = "导出",
    ["false"]                                         = "关",
    ["import"]                                        = "导入",
    ["load"]                                          = "加载",
    ["loading"]                                       = "加载中",
    ["no"]                                            = "否",
    ["none"]                                          = "无",
    ["off"]                                           = "关",
    ["on"]                                            = "开",
    ["ready"]                                         = "就绪",
    ["refresh"]                                       = "刷新",
    ["save"]                                          = "保存",
    ["select all"]                                    = "全选",
    ["status"]                                        = "状态",
    ["true"]                                          = "开",
    ["yes"]                                           = "是",
}

--============================================================
-- ①  动态文本规则（数字/状态这类每次都在变的串）
--============================================================
local Rules = {
    { "^Search (%d+) options?$",        function(n) return "搜索 " .. n .. " 个选项" end },
    { "^Players (%d+)/(%d+)$",          function(a, b) return "玩家 " .. a .. "/" .. b end },
    { "^Loaded (%d+)/(%d+)$",           function(a, b) return "已装载 " .. a .. "/" .. b end },
    { "^Next night in (%d+)s$",         function(s) return s .. " 秒后入夜" end },
    { "^Next night in (.+)$",           function(s) return s .. " 后入夜" end },
    { "^(%d+)h (%d+)m (%d+)s$",         function(h, m, s) return h .. "时" .. m .. "分" .. s .. "秒" end },
    { "^(%d+)h (%d+)m$",                function(h, m) return h .. "时" .. m .. "分" end },
    { "^(%d+)m (%d+)s$",                function(m, s) return m .. "分" .. s .. "秒" end },
    { "^(%d+)m$",                       function(m) return m .. "分" end },
    { "^(%d+)s$",                       function(s) return s .. " 秒" end },
    { "^(%d+)d (%d+)h$",                function(d, h) return d .. "天" .. h .. "时" end },
    { "^Off %((.-)%)$",                 function(s) return "关闭（" .. s .. "）" end },
    { "^(%u%l+):(%d+)$",                function(a, b) return a .. "：" .. b end },
}

-- 词根兜底：整串没收录时逐词意译（只在含英文时启用）
local Words = {
    auto = "自动", farm = "挂机", farming = "挂机", steal = "偷取", steals = "偷取",
    egg = "蛋", eggs = "蛋", pet = "宠物", pets = "宠物", sell = "出售", sells = "出售",
    buy = "购买", claim = "领取", reward = "奖励", rewards = "奖励", chest = "宝箱",
    chests = "宝箱", kill = "击杀", boss = "首领", mob = "怪物", mobs = "怪物",
    attack = "攻击", speed = "速度", jump = "跳跃", fly = "飞行", infinite = "无限",
    coin = "金币", coins = "金币", cash = "现金", gem = "宝石", gems = "宝石",
    level = "等级", levels = "等级", upgrade = "升级", upgrades = "升级", max = "满级",
    unlock = "解锁", open = "打开", close = "关闭", daily = "每日", quest = "任务",
    quests = "任务", season = "赛季", pass = "通行证", trade = "交易", inventory = "背包",
    shop = "商店", spawn = "生成", teleport = "传送", hop = "换服", server = "服务器",
    rejoin = "重进", reset = "重置", enable = "启用", disable = "禁用", toggle = "开关",
    settings = "设置", theme = "主题", config = "配置", save = "保存", load = "加载",
    delete = "删除", confirm = "确认", start = "开始", stop = "停止", pause = "暂停",
    resume = "继续", collect = "收集", hatch = "孵化", smash = "砸开", equip = "装备",
    equipped = "已装备", unequip = "卸下", best = "最佳", faster = "更快", fast = "快速",
    slow = "慢速", duration = "时长", delay = "延迟", interval = "间隔", rate = "速率",
    power = "威力", luck = "运气", size = "大小", rarity = "稀有度", mutation = "变异",
    mutations = "变异", biome = "区域", biomes = "区域", world = "世界", event = "活动",
    events = "活动", reward = "奖励", progress = "进度", progression = "成长",
    boost = "加成", booster = "增益", multiplier = "倍率", chance = "概率",
    player = "玩家", players = "玩家", other = "其他", others = "其他", self = "自己",
    own = "自家", base = "基地", machine = "机器", trainer = "训练机", pen = "围栏",
    arm = "手臂", arms = "手臂", skin = "皮肤", skins = "皮肤", stomp = "砸地",
    stomps = "砸地", index = "图鉴", whitelist = "白名单", blacklist = "黑名单",
    filter = "筛选", filters = "筛选", protect = "保护", protection = "保护",
    selected = "已选", select = "选择", all = "全部", none = "无", any = "任意",
    ["true"] = "开", ["false"] = "关", on = "开", off = "关", yes = "是", no = "否",
    more = "更多", less = "更少", free = "免费", premium = "高级", bonus = "额外",
    code = "兑换码", codes = "兑换码", redeem = "兑换", claim = "领取",
    missing = "缺少", full = "满", empty = "空", ready = "就绪", waiting = "等待",
    available = "可用", unavailable = "不可用", active = "已激活", inactive = "未激活",
    auto = "自动", manual = "手动", mode = "模式", option = "选项", options = "选项",
    search = "搜索", refresh = "刷新", status = "状态", activity = "状态",
}

local SHORT = 4
local orderedKeys = {}
for en in pairs(Dict) do
    if #en >= 2 then
        orderedKeys[#orderedKeys + 1] = en
    end
end
table.sort(orderedKeys, function(a, b) return #a > #b end)

local function escapePattern(s)
    return (s:gsub("[%^%$%(%)%%%.%[%]%*%+%-%?]", "%%%1"))
end

local function hasLetter(s)
    return s:find("%a") ~= nil
end

local function hasCJK(s)
    for i = 1, #s do
        if s:byte(i) >= 128 then return true end
    end
    return false
end

-- 两个汉字之间的空格去掉（逐词兜底后的清理）
local function tighten(s)
    s = s:gsub("%s+", " ")
    while true do
        local new = s:gsub("([\128-\255])%s+([\128-\255])", "%1%2")
        if new == s then break end
        s = new
    end
    return (s:gsub("^%s*(.-)%s*$", "%1"))
end

local function wordFallback(s)
    local changed = false
    local out = s:gsub("%f[%a][%a%-']+%f[%A]", function(w)
        local zh = Words[w:lower()]
        if zh then changed = true; return zh end
        return w
    end)
    if not changed then return s end
    return tighten(out)
end

local core  -- 前置声明，规则里可能递归调用

function core(text)
    local s = text

    local exact = Dict[s]
    if exact then return exact end

    local trimmed = s:match("^%s*(.-)%s*$")
    if trimmed and trimmed ~= s then
        exact = Dict[trimmed]
        if exact then return exact end
    end

    -- 多行文本逐行翻
    if s:find("\n", 1, true) then
        local parts = {}
        for line in (s .. "\n"):gmatch("(.-)\n") do
            parts[#parts + 1] = core(line)
        end
        return table.concat(parts, "\n")
    end

    -- 规则
    for i = 1, #Rules do
        local pat, fn = Rules[i][1], Rules[i][2]
        local new, n = s:gsub(pat, function(...) return fn(...) end)
        if n > 0 and new ~= s then return new end
    end

    -- 长键包含式替换（整词边界，"Auto Sell" 命中 "Auto Sell X"，但不会把 Offline 拆成 关line）
    local out = s
    for i = 1, #orderedKeys do
        local en = orderedKeys[i]
        if en:match("^%a") and en:match("%a$") and out:find(en, 1, true) then
            local pat = "%f[%a]" .. escapePattern(en) .. "%f[%A]"
            local new, n = out:gsub(pat, function() return Dict[en] end)
            if n > 0 then
                out = new
            end
        end
    end
    if out ~= s then
        out = wordFallback(out)
        return tighten(out)
    end

    -- 逐词兜底
    if hasLetter(s) then
        local fb = wordFallback(s)
        if fb ~= s then return fb end
    end
    return s
end

local CACHE_MAX = 4096
local cache, cacheN = {}, 0

local function translateText(text)
    local hit = cache[text]
    if hit ~= nil then return hit end
    local out = text
    if type(text) == "string" and text ~= "" and hasLetter(text) and not hasCJK(text) then
        local ok, res = pcall(core, text)
        if ok and type(res) == "string" then out = res end
    end
    if cacheN >= CACHE_MAX then cache, cacheN = {}, 0 end
    cache[text] = out
    cacheN = cacheN + 1
    return out
end

--============================================================
-- ②  GUI 钩子
--============================================================
local IDENTITY_NAMES = {
    Game = true, Username = true, DisplayName = true, LanguageNativeName = true,
    SoranessLanguageRendered = false,
}

local writing = setmetatable({}, { __mode = "k" })
local hooked  = setmetatable({}, { __mode = "k" })

local function isTextGui(gui)
    local c = gui.ClassName
    return c == "TextLabel" or c == "TextButton" or c == "TextBox"
end

local function isIdentity(gui)
    if IDENTITY_NAMES[gui.Name] then return true end
    local ok, attr = pcall(function() return gui:GetAttribute("SoranessIdentityText") end)
    if ok and attr then return true end
    return false
end

-- 下拉框搜索键：把中文也塞进 _searchKey，选项里能直接搜中文
local function extendSearchKey(gui, zh)
    pcall(function()
        local key = gui._searchKey
        if type(key) == "string" and key ~= "" and not key:find(zh, 1, true) then
            gui._searchKey = key .. " " .. zh
        end
    end)
end

local function applyText(gui, prop, value)
    local want = translateText(value)
    if want == value then return end
    writing[gui] = true
    pcall(function() gui[prop] = want end)
    writing[gui] = nil
    if prop == "Text" then extendSearchKey(gui, want) end
end

local function translateGui(gui)
    if writing[gui] or isIdentity(gui) then return end
    local ok, text = pcall(function() return gui.Text end)
    if ok and type(text) == "string" and text ~= "" then
        if gui.ClassName == "TextBox" then
            local focused = false
            pcall(function() focused = gui:IsFocused() end)
            if not focused then applyText(gui, "Text", text) end
        else
            applyText(gui, "Text", text)
        end
    end
    if gui.ClassName == "TextBox" then
        local pok, ph = pcall(function() return gui.PlaceholderText end)
        if pok and type(ph) == "string" and ph ~= "" then
            applyText(gui, "PlaceholderText", ph)
        end
    end
end


-- ===== 高速补丁：词元闸门 + 批量调度（不改翻译结果，只改热路径成本）=====
local CN_TOKENS = {}
do
    for en in pairs(Dict) do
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

local function hookGui(gui)
    if hooked[gui] then
        translateGui(gui)
        return
    end
    hooked[gui] = true
    translateGui(gui)
    pcall(function()
        gui:GetPropertyChangedSignal("Text"):Connect(function() mark(gui) end)
    end)
    pcall(function()
        gui.DescendantAdded:Connect(function(desc)
            if isTextGui(desc) then pcall(hookGui, desc) end
        end)
    end)
    pcall(function()
        gui:GetPropertyChangedSignal("PlaceholderText"):Connect(function() mark(gui) end)
    end)
end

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

local descHooked = setmetatable({}, { __mode = "k" })

local function hookDesc(obj)
    if descHooked[obj] then return end
    descHooked[obj] = true
    pcall(function()
        obj.DescendantAdded:Connect(function(desc)
            if isTextGui(desc) then pcall(hookGui, desc) end
        end)
    end)
end

local function walk(obj, depth)
    if depth > 24 then return end
    hookDesc(obj)
    if isTextGui(obj) then hookGui(obj) end
    local ok, kids = pcall(function() return obj:GetChildren() end)
    if ok and kids then
        for i = 1, #kids do walk(kids[i], depth + 1) end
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

local function sweep()
    watchRoots()
    for _, root in ipairs(getRoots()) do
        pcall(walk, root, 0)
        task.wait()
    end
end

pcall(sweep)

task.spawn(function()
    -- 前 40 秒加密补扫（界面正在搭、素材正在下载），之后降频常驻
    local started = os.clock()
    while true do
        local ok, err = pcall(sweep)
        if not ok then warn("[汉化] 扫描失败:", err) end
        if os.clock() - started < 40 then
            task.wait(2.5)
        else
            task.wait(1.5)
        end
    end
end)

_G.SoranessCN_Unload = function()
    _G.SoranessCN_Unload = nil
end

--============================================================
-- ③  加载原脚本（卡密界面、游戏界面都会照常出现，文本被实时替换）
--============================================================
local ok, err = pcall(function()
    loadstring(game:HttpGet("https://soraness.tech/scripts/multi-game.luau"))()
end)
if not ok then warn("[汉化] 原脚本加载失败:", err) end
