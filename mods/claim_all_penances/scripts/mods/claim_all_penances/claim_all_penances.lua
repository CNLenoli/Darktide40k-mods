local mod = get_mod("claim_all_penances")

local Promise = require("scripts/foundation/utilities/promise")
local FixedFrame = require("scripts/utilities/fixed_frame")
local ItemUtils = require("scripts/utilities/items")
local MasterItems = require("scripts/backend/master_items")


mod:hook(CLASS.PenanceOverviewView, "_on_carousel_card_pressed", function (func, self, index, entry)
	mod:claim_penances_rewards(self)
end)

mod.claim_penances_rewards = function(self, penances_view) 
	local player_rewards = Managers.backend.interfaces.player_rewards

	if penances_view then
		local promise = player_rewards:get_rewards_by_source_paged(100, "commendation"):next(function (data)
			local achievements_to_claim = {}

			for i, achievement_info in pairs(data and data.items or {}) do
				achievements_to_claim[achievement_info.sourceInfo.sourceIdentifier] = achievement_info
				penances_view:_claim_penance(achievement_info)
			end
		end)
	end
end

local _penance_reward_item_to_gear = function(item)
	local gear = table.clone(item)
	local gear_id = gear.uuid
	gear.overrides = nil
	gear.id = nil
	gear.uuid = nil
	gear.gear_id = nil

	return gear_id, gear
end

mod:hook(CLASS.PenanceOverviewView, "_claim_wintrack_reward", function (func, self, index)
	local rewards = self._wintrack_rewards
	local reward = rewards[index]
	local points_required = reward.points_required
	local wintrack_element = self._wintrack_element
	local current_wintrack_point = wintrack_element:points()

	if points_required <= current_wintrack_point then
		local backend_tier_index = index - 1

		self:_claim_track_tier(backend_tier_index):next(function (data)
			local body = data.body

			if not body then
				Log.warning("PenanceOverviewView", "Failed claiming track, no body returned")

				return
			end

			local claimed_rewards = body.rewards

			if not claimed_rewards then
				Log.warning("PenanceOverviewView", "Failed claiming track, no rewards returned")

				return
			end

			for reward_name, claimed_reward in pairs(claimed_rewards) do
				if claimed_reward.type == "item" then
					local item_id = claimed_reward.id
					local reward_id = claimed_reward.gearId
					local rewarded_master_item = MasterItems.get_item(item_id)
					rewarded_master_item.uuid = reward_id
					rewarded_master_item.masterDataInstance = {
						id = item_id,
						overrides = {},
						slots = rewarded_master_item.slots
					}
					local gear_id, gear = _penance_reward_item_to_gear(rewarded_master_item)

					Managers.data_service.gear:on_gear_created(gear_id, gear)

					local item = MasterItems.get_item_instance(gear, gear_id)

					if item then
						local skip_notification = true

						ItemUtils.mark_item_id_as_new(item, skip_notification)
					end
				end
			end

			self._wintrack_element:on_reward_claimed(index)
			Managers.telemetry_reporters:reporter("penance_view"):register_track_claim_event(index)

			local reward_items = reward.items
			self._wintrack_reward_items = {}

			for i, item in ipairs(reward_items) do
				self._wintrack_reward_items[i] = item
			end

			self._present_reward_overlay = true

			self:_play_sound(UISoundEvents.penance_menu_wintrack_reward_claim)

			-- do the next one until max claimable tier
			func(self, index+1)
		end)
	end
end)
