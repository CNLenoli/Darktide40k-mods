local mod = get_mod("enginseers_workbench")

local function apply_chain_actions(weapon_key, target_chain, update_chain)
		for chain_key, chain_value in pairs(target_chain) do
			for update_chain_key, update_chain_value in pairs(update_chain) do
				if chain_key == update_chain_key then
					if #update_chain_value > 0 then
						if #chain_value <= #update_chain_value then
							target_chain[chain_key] = {}
							chain_value = {}
							
							for i=1,#update_chain_value do
								local new_chain = {}
								if update_chain_value[i].action_name then
									new_chain.action_name = update_chain_value[i].action_name
								end
								if update_chain_value[i].chain_time then
									new_chain.chain_time = update_chain_value[i].chain_time
								end
								if update_chain_value[i].chain_until then
									new_chain.chain_until = update_chain_value[i].chain_until
								end
								table.insert(target_chain[chain_key], new_chain)
							end
						else
							target_chain[chain_key] = {}
							chain_value = {}
							
							if #update_chain_value == 0 then
								local new_chain = {}
								if update_chain_value.action_name then
									chain_value.action_name = update_chain_value.action_name
								end
								if update_chain_value.chain_time then
									chain_value.chain_time = update_chain_value.chain_time
								end
								if update_chain_value.chain_until then
									chain_value.chain_until = update_chain_value.chain_until
								end
								table.insert(target_chain[chain_key], new_chain)
							else
								for i=1,#update_chain_value do
									local new_chain = {}
									if update_chain_value.action_name then
										chain_value[i].action_name = update_chain_value.action_name
									end
									if update_chain_value.chain_time then
										chain_value[i].chain_time = update_chain_value.chain_time
									end
									if update_chain_value.chain_until then
										chain_value[i].chain_until = update_chain_value.chain_until
									end
									table.insert(target_chain[chain_key], new_chain)
								end
							end
						end
					else
						if update_chain_value.action_name then
							chain_value.action_name = update_chain_value.action_name
						end
						if update_chain_value.chain_time then
							chain_value.chain_time = update_chain_value.chain_time
						end
						if update_chain_value.chain_until then
							chain_value.chain_until = update_chain_value.chain_until
						end
					end
					
					break
				end
			end
		end
		return target_chain
	end

return {
	apply_chain_actions = apply_chain_actions
}