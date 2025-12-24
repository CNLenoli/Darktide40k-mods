local mod = get_mod("REALPRICES")

return {
    mod_name = {
        en = "REALPRICES",
        ["zh-cn"] = "真实价格",
    },
    mod_description = {
        en = "The Real Estimated Aquila Localized Prices Rich Integration Currency Extension System shows the price of cosmetics in Commodore's Vestures in aquilas and real currency, calculated based on the available aquila bundles.",
        ["zh-cn"] = "为你展示当前皮肤的预估实际售价",
    },
    options = {
        en = "Options",
        ["zh-cn"] = "设置",
    },
    currency_prefix = {
        en = "Currency Prefix",
        ["zh-cn"] = "货币前缀",
    },
    currency_prefix_tooltip = {
        en = "Optionally enter a symbol to prefix the real prices with. (eg: $)",
        ["zh-cn"] = "可选择输入一个符号作为实际价格的前缀。(例如：$）。",
    },
    currency_prefix_none = {
        en = "None",
        ["zh-cn"] = "无 ()",
    },
    currency_prefix_dollar = {
        en = "Dollar/Peso ($)",
        ["zh-cn"] = "美元/比索（$）",
    },
    currency_prefix_euro = {
        en = "Euro (€)",
        ["zh-cn"] = "欧元 (€)",
    },
    currency_prefix_pound = {
        en = "Pound (£)",
        ["zh-cn"] = "英镑 (£)",
    },
    currency_prefix_yuan = {
        en = "Yuan (¥)",
        ["zh-cn"] = "人民币 (¥)",
    },
    currency_display = {
        en = "Price Display Options",
        ["zh-cn"] = "价格显示选项",
    },
    currency_display_tooltip = {
        en = "Customize how the real prices are displayed.\n\n'Most Expensive' shows the real price of an item based on purchasing aquilas at the most inefficient rate.\n\n'Least Expensive' shows the real price of an item if purchasing the most discounted aquila bundle.\n\n'Range' shows the min-to-max range.\n\n'Personalized Cost' shows you the cost of the cheapest bundle you need to purchase to acquire an item. It can also optionally show the excess aquilas you'll have left over after purchasing the bundle and the item.",
        ["zh-cn"] = "自定义实际价格的显示方式.\n\n“最贵”显示了以最不划算的汇率购买“天鹰币”时物品的实际价格.\n\n“最便宜”显示了购买折扣最大的“天鹰币”捆绑包时物品的实际价格.\n\n“范围”显示了价格的最小值到最大值.\n\n“个性化成本”显示了购买物品所需的最便宜捆绑包的成本。它还可以选择性地显示购买捆绑包和物品后剩余的“天鹰币”数量.",
    },
    currency_display_max = {
        en = "Most expensive (eg. $4.49)",
        ["zh-cn"] = "最贵（例如：¥4.49 ）",
    },
    currency_display_min = {
        en = "Least expensive (eg. $3.86)",
        ["zh-cn"] = "最便宜（例如：¥3.86 ）",
    },
    currency_display_range = {
        en = "Range (eg. $3.86-4.49)",
        ["zh-cn"] = "范围（例如：¥3.86-4.49 ）",
    },
    currency_display_personalized = {
        en = "Personalized Cost (eg. $2.49, +200)",
        ["zh-cn"] = "个性化成本 (例如： $2.49, +200)",
    },
    show_excess_aquilas = {
        en = "Show Excess Aquilas",
        ["zh-cn"] = "显示剩余的“天鹰币”",
    },
    show_excess_aquilas_tooltip = {
        en = "If enabled alongside the Personalized Cost display option, any leftover aquilas gained by purchasing a bundle to acquire an item will be displayed.",
        ["zh-cn"] = "如果与“个性化成本”显示选项同时启用，那么当你购买捆绑包以获取物品时，显示出你还能还能剩下多少“天鹰币”.",
    },
    show_zeros = {
        en = "Show Zeros",
        ["zh-cn"] = "显示零值",
    },
    show_zeros_tooltip = {
        en = "If enabled alongside the Personalized Cost display option, items that do not require additional aquila purchases will display a zero.",
        ["zh-cn"] = "如果与“个性化成本”显示选项同时启用，不需要额外购买“天鹰币”的物品将显示为零.",
    },
    currency_text_color = {
        en = "Currency Text Color",
        ["zh-cn"] = "货币文本颜色",
    },
    currency_text_color_tooltip = {
        en = "Customize the color of the REALPRICES currency text.",
        ["zh-cn"] = "自定义真实价格mod中货币文本的颜色.",
    },
    currency_text_color_default = {
        en = "Default",
        ["zh-cn"] = "文本不透明度100",
    },
    currency_text_color_half = {
        en = "Half Opacity",
        ["zh-cn"] = "文本不透明度50",
    },
    currency_text_color_third = {
        en = "Third Opacity",
        ["zh-cn"] = "文本不透明度33",
    },
    currency_text_color_green = {
        en = "Green",
        ["zh-cn"] = "绿色文本",
    },
    currency_text_color_red = {
        en = "Red",
        ["zh-cn"] = "红色文本",
    },
    show_owned_prices = {
        en = "Show Owned Prices",
        ["zh-cn"] = "展示已有物品的价格",
    },
    show_owned_prices_tooltip = {
        en = "If enabled, items that you already own will still display their prices.",
        ["zh-cn"] = "如果启用，您已拥有的物品仍会显示其价格.",
    },
    calculate_prices_notice = {
        en = "Click the GET AQUILAS button to calculate your country's REALPRICES.",
        ["zh-cn"] = "点击「获取金鹰币」按钮计算您所在国家的实际价格.",
    }
}