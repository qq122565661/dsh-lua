-- zx缝合：旧版入口已升级为带卡密的最新版（v3.9.4 · 一卡一号）
-- 旧脚本不再免费开放；执行后会加载最新版并弹出卡密验证窗口
local ok = pcall(function()
    loadstring(game:HttpGet("https://ghproxy.net/https://raw.githubusercontent.com/qq122565661/dsh-lua/main/lua/zx-suture-v3.9.4-obf.lua"))()
end)
if not ok then
    pcall(function()
        loadstring(game:HttpGet("https://gh-proxy.com/https://raw.githubusercontent.com/qq122565661/dsh-lua/main/lua/zx-suture-v3.9.4-obf.lua"))()
    end)
end
