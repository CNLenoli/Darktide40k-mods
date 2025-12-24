local mod = get_mod("modding_tools")

-- ##### ┬─┐┌─┐┌─┐ ┬ ┬┬┬─┐┌─┐ #########################################################################################
-- ##### ├┬┘├┤ │─┼┐│ ││├┬┘├┤  #########################################################################################
-- ##### ┴└─└─┘└─┘└└─┘┴┴└─└─┘ #########################################################################################

--#region Require
    local inspector = mod:io_dofile("modding_tools/scripts/mods/modding_tools/classes/inspector")
--#endregion

-- ##### ┬┌┐┌┌─┐┌─┐┌─┐┌─┐┌┬┐┌─┐┬─┐ ####################################################################################
-- ##### ││││└─┐├─┘├┤ │   │ │ │├┬┘ ####################################################################################
-- ##### ┴┘└┘└─┘┴  └─┘└─┘ ┴ └─┘┴└─ ####################################################################################

mod.inspector_tabs = {}
mod.inspector = inspector:new()

-- ##### ┬┌┐┌┌┬┐┌─┐┬─┐┌─┐┌─┐┌─┐┌─┐ ####################################################################################
-- ##### ││││ │ ├┤ ├┬┘├┤ ├─┤│  ├┤  ####################################################################################
-- ##### ┴┘└┘ ┴ └─┘┴└─└  ┴ ┴└─┘└─┘ ####################################################################################

-- mod.inspector_show = function(self)
--     self:inspectors_hide()
--     self.inspector:show(true)
--     self.inspector.disabled = false
-- end

mod.inspector_close_tab = function(self, inspector_tab)
    for i, other_tab in pairs(self.inspector_tabs) do
        if other_tab == inspector_tab then
            self.inspector_tabs[i]:show(false)
            self.inspector_tabs[i]:destroy()
            self.inspector_tabs[i] = nil
            break
        end
    end
end

mod.inspector_switch_tab = function(self, inspector_tab)
    self:inspectors_hide()
    inspector_tab:show(true)
    -- inspector_tab.disabled = false
end

mod.inspectors_hide = function(self)
    -- self.inspector.visible = false
    self.inspector:show(false)
    -- self.inspector.disabled = true
    for i, inspector_tab in pairs(self.inspector_tabs) do
        -- inspector_tab.visible = false
        inspector_tab:show(false)
        -- inspector_tab.disabled = true
    end
end

mod.inspect_new = function(self, key, obj)
    self.inspector_tabs[#self.inspector_tabs+1] = inspector:new()
    self.inspector_tabs[#self.inspector_tabs]:navigate(key, obj)
end

mod.inspect = function(self, key, obj)
    if self.inspector and not self.inspector.destroyed then
        if not self.inspector.current then
            -- self.inspector:clear()
            self.inspector:navigate(key, obj)
            -- self.inspector:show(true)
        else
            self:inspect_new(key, obj)
        end
    end
end