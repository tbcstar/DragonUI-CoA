-- Copyright (c) 2026 NeticSoul. Licensed under the MIT License; see LICENSE.
--
-- 中文单套：本插件只保留简体中文。无论客户端 locale 是 enUS 还是别的值，
-- 界面语言一律走 Locales\zhCN.lua 的表，不再提供语言切换。
-- 注意：字体仍由 core/fonts.lua 按客户端 GetLocale() 选择；本客户端已把 Fonts\*.TTF
-- 换成中文字体，所以 enUS 客户端也能正常渲染简体中文。

local addon = select(2, ...)
if not addon then return end

-- 唯一受支持的语言。
local SUPPORTED = { zhCN = true }

-- 客户端真实 locale，只作调试记录，不再参与语言选择。
local CLIENT_LOCALE = GetLocale()
if CLIENT_LOCALE == "enGB" then
    CLIENT_LOCALE = "enUS"
end

-- 以前用于“这个语言在当前客户端能不能渲染字形”的判断；中文单套后恒为真。
function addon.CanRenderLocale(locale)
    return SUPPORTED[locale] or locale == nil
end

-- 任何调用点（config.lua 建 addon.L 代理、DragonUI_Options/core.lua 取 LO）都得到 zhCN 表。
function addon.GetActiveLocale()
    return "zhCN"
end

-- 兼容旧接口：面板已不再提供语言下拉，这里只剩 zhCN 一项。
addon.SUPPORTED_LOCALES = SUPPORTED
addon.CLIENT_LOCALE = CLIENT_LOCALE
