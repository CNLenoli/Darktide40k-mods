local mod = get_mod("REALPRICES")

mod.init_realprices_vars = function()
  if not mod:is_enabled() then return end
  
  mod.player_aquilas = nil
  mod.made_purchase_so_skip_wallet_update_from_widget = false

  mod.aquilas_widgets = {}
  mod.aquila_prices = mod:get("aquila_prices") or {}
  mod.aquila_prices_sorted_by_price = table.clone(mod.aquila_prices)

  table.sort(mod.aquila_prices_sorted_by_price, function(left, right)
    return tonumber(left.real) > tonumber(right.real)
  end)

  mod.currency_prefix = mod:get("currency_prefix")
  mod.currency_display = mod:get("currency_display")
  mod.aquilas_setup = (#mod.aquila_prices > 0 and true) or false
end

mod.init_realprices_vars()

mod.on_setting_changed = function(setting_id)
  if not mod:is_enabled() then return end
  
  mod.init_realprices_vars()
end

mod:hook_safe(CLASS.PremiumCurrencyPurchaseView, "setup_aquila_store", function (_self, layout, grid_settings)
  if not mod:is_enabled() then return end
  
  if not mod.aquilas_setup then
    mod.aquilas_setup = true
    _self:cb_on_back_pressed(_self)
  end
end)

mod:hook_safe(CLASS.PremiumCurrencyPurchaseView, "_create_aquilas_presentation", function (_self, offers)
  if not mod:is_enabled() then return end

  local real_price = nil
  local converted_price = nil

  if _self._aquilas_widgets and #_self._aquilas_widgets > 0 then
    mod.aquilas_widgets = _self._aquilas_widgets
    mod.aquila_prices = {}

    for _, aqwidget in ipairs(mod.aquilas_widgets) do

      real_price = aqwidget.content.formatted_price
      real_price = string.match(real_price, "[%d%.%,]+")
      real_price = real_price:gsub("%,","%.")

      converted_price = tonumber(real_price) / tonumber(aqwidget.content.title)

      mod.aquila_prices[#mod.aquila_prices+1] = {
        real = tonumber(real_price),
        aquilas = tonumber(aqwidget.content.title),
        converted = converted_price
      }
    end

    table.sort(mod.aquila_prices, function(left, right)
      return tonumber(left.converted) < tonumber(right.converted)
    end)

    mod:set("aquila_prices",mod.aquila_prices)

  end
end)

mod:hook_safe(CLASS.StoreView, "_setup_grid", function (_self, layout, grid_settings)
  if not mod:is_enabled() then return end

  if not mod.aquila_prices or #mod.aquila_prices < 1 then
    mod:echo(mod:localize("calculate_prices_notice"))
  end

  if not mod.aquila_prices or #mod.aquila_prices < 1 then
    return
  end

  local widgets = _self._grid_widgets

  local price_num = nil
  local discount_price_num = nil
  
  local real_price_formatted = nil
  local real_discount_formatted = nil

  local excess_aquilas = nil

  local currency_text_color = mod:get("currency_text_color") or "255,255,255,255"

  for index, widget in ipairs(widgets) do

    if widget and widget.content and widget.style.discount_price then
      widget.style.discount_price.offset[1] = -45
      widget.style.discount_price.offset[2] = -27
      widget.style.discount_price.font_size = 20

      discount_price_num = mod.preprocess_price_content(widget.content.discount_price)

      if discount_price_num ~= nil then
        real_discount_formatted = mod.get_real_price(discount_price_num)

        if mod:get("show_zeros") then
          widget.content.discount_price = "{#color("..tostring(currency_text_color)..")}("..mod.currency_prefix..real_discount_formatted.."){#reset()} "..widget.content.discount_price
        elseif not mod:get("show_zeros") and real_price_formatted ~= 0 then
          widget.content.discount_price = "{#color("..tostring(currency_text_color)..")}("..mod.currency_prefix..real_discount_formatted.."){#reset()} "..widget.content.discount_price
        end
      end
    end

    if widget and widget.content and widget.content.price then
      widget.style.price.font_size = 20

      if widget.content.element and widget.content.element.owned and mod:get("show_owned_prices") then
        if widget.content.element.discount ~= nil then
          price_num = mod.preprocess_price_content(tostring(widget.content.element.discount))
        else
          price_num = mod.preprocess_price_content(tostring(widget.content.element.price))
        end

        widget.content.price = tostring(price_num) .. " "
      else
        price_num = mod.preprocess_price_content(widget.content.price)
      end

      if price_num ~= nil then
        real_price_formatted = mod.get_real_price(price_num)

        if mod:get("show_zeros") then
          widget.content.price = "{#color("..tostring(currency_text_color)..")}("..mod.currency_prefix..real_price_formatted.."){#reset()} "..widget.content.price
        elseif not mod:get("show_zeros") and real_price_formatted ~= 0 then
          widget.content.price = "{#color("..tostring(currency_text_color)..")}("..mod.currency_prefix..real_price_formatted.."){#reset()} "..widget.content.price
        end

      end
    end

  end

end)

mod.preprocess_price_content = function(price_content)
  local price_out = price_content:gsub("%s+","")
  price_out = price_out:match("%d+")
  price_out = tonumber(price_out)

  return price_out
end

mod.get_real_price = function(price_num)
  local max_cpa_pa = mod.aquila_prices[#mod.aquila_prices].converted
  local min_cpa_pa = mod.aquila_prices[1].converted

  local current_aquilas = nil

  local real_price_formatted = 0
  local excess_aquilas = 0
  
  if mod.currency_display == "range" then
    real_price_formatted = string.format("%.2f", tostring(price_num * min_cpa_pa)) .. "-" .. string.format("%.2f", tostring(price_num * max_cpa_pa))
  elseif mod.currency_display == "min" then
    real_price_formatted = string.format("%.2f", tostring(price_num * min_cpa_pa))
    excess_aquilas = (mod.aquila_prices[1].aquilas) - price_num
  elseif mod.currency_display == "personalized" then
    current_aquilas = tonumber(mod.player_aquilas) or 0
    real_price_formatted = 9

    if price_num <= current_aquilas then
      real_price_formatted = 0
    else
      for i = #mod.aquila_prices_sorted_by_price, 1, -1 do
        if (mod.aquila_prices_sorted_by_price[i].aquilas + current_aquilas) >= price_num then
          real_price_formatted = string.format("%.2f", tostring(mod.aquila_prices_sorted_by_price[i].real))

          excess_aquilas = (mod.aquila_prices_sorted_by_price[i].aquilas + current_aquilas) - price_num

          if mod:get("show_excess_aquilas") and excess_aquilas > 0 then
            real_price_formatted = real_price_formatted .. ", +" .. excess_aquilas .. ""
          end

          break
        end
      end
    end
  else
    real_price_formatted = string.format("%.2f", tostring(price_num * max_cpa_pa))
  end

  return real_price_formatted
end
-- Wait until the wallet promise is returned to get the player's aquila count
mod:hook_safe(CLASS.StoreView, "_setup_navigation_arrows", function (_self)
  if not mod:is_enabled() then return end
  
  mod.attempt_to_update_currency(_self)
end)

mod.attempt_to_update_currency = function(_self)
  if mod.made_purchase_so_skip_wallet_update_from_widget then
    mod.made_purchase_so_skip_wallet_update_from_widget = false
    return
  end

  if _self._wallet_element and _self._wallet_element._widgets_by_currency
    and _self._wallet_element._widgets_by_currency["aquilas"] and _self._wallet_element._widgets_by_currency["aquilas"].content
    and _self._wallet_element._widgets_by_currency["aquilas"].content.text ~= "" then
      mod.player_aquilas = _self._wallet_element._widgets_by_currency["aquilas"].content.text
      mod.player_aquilas = mod.player_aquilas:gsub("%s+","")
      mod.player_aquilas = mod.player_aquilas:match("%d+")
      mod.player_aquilas = tonumber(mod.player_aquilas)
  end
end

-- Hook into the purchase event to temporarily update the player's aquila count used for calculations
mod:hook(CLASS.StoreItemDetailView, "_make_purchase", function (func, _self, is_bundle, offer, wallet_data, purchased_items)
  func(_self, is_bundle, offer, wallet_data, purchased_items)

  if not mod:is_enabled() then return end

  local amount_expected_to_be_deducted = tonumber(offer.price.amount.amount)
  local expected_new_aquilas_balance = mod.player_aquilas - amount_expected_to_be_deducted

  mod.player_aquilas = expected_new_aquilas_balance
  mod.made_purchase_so_skip_wallet_update_from_widget = true
end)