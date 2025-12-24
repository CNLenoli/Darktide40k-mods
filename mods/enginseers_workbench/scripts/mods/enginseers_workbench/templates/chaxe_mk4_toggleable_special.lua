local special_sticky={
	sticks=true,
	block_chains=true,
	duration=0.3,
	tick_count=2,
	damage_profile={
		weapon_special=true,
		cleave ={
			attack={ 0.001,0.001 },
			impact={ 0.001,0.001 },
		},
		damage={
			targets={
				{
					custom_adm={
						attack={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.174,0.426 },
							["resistant"]= { 0.594,1.206 },
							["berserker"]= { 0.67,1.33 },
							["super_armor"]= { 0.48,1.02 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						},
						impact={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.67,1.33 },
							["resistant"]= { 0.67,1.33 },
							["berserker"]= { 0.305,0.695 },
							["super_armor"]= { 0.305,0.695 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						}
					},
					damage= {30,60},
					impact= {10,10},
				},
			},
		},
	},
	last_damage_profile={
		weapon_special=true,
		cleave ={
			attack={ 0.001,0.001 },
			impact={ 0.001,0.001 },
		},
		damage={
			targets={
				{
					custom_adm={
						attack={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.75,1.43 },
							["resistant"]= { 0.85,1.65 },
							["berserker"]= { 0.67,1.33 },
							["super_armor"]= { 0.48,1.02 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						},
						impact={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.67,1.33 },
							["resistant"]= { 0.67,1.33 },
							["berserker"]= { 0.305,0.695 },
							["super_armor"]= { 0.305,0.695 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						}
					},
					damage= {50,275},
					impact= {5,10},
				},
			},
		},
	},
	dodge_damage_profile={
		weapon_special=true,
		damage={
			default_adm={
				attack={
					["unarmored"]= 0,
					["armored"]= 0,
					["resistant"]= 0,
					["berserker"]= 0,
					["super_armor"]= 0,
					["disgustingly_resilient"]= 0,
					["void_shield"]= 0,
				},
				impact={
					["unarmored"]= 1,
					["armored"]= 1,
					["resistant"]= 1,
					["berserker"]= 0.5,
					["super_armor"]= 0.5,
					["disgustingly_resilient"]= 1,
					["void_shield"]= 0,
				}
			},
			targets={
				{
					damage= {0,0},
					impact= {12,16},
				},
			},
		},
	}
}

local heavy_special_sticky={
	attack_strength="heavy",
	sticks=true,
	block_chains=true,
	duration=1,
	tick_count=3,
	damage_profile={
		weapon_special=true,
		cleave ={
			attack={ 0.001,0.001 },
			impact={ 0.001,0.001 },
		},
		damage={
			targets={
				{
					custom_adm={
						attack={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.174,0.426 },
							["resistant"]= { 0.594,1.206 },
							["berserker"]= { 0.67,1.33 },
							["super_armor"]= { 0.48,1.02 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						},
						impact={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.67,1.33 },
							["resistant"]= { 0.67,1.33 },
							["berserker"]= { 0.305,0.695 },
							["super_armor"]= { 0.305,0.695 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						}
					},
					damage= {200,400},
					impact= {12,16},
				},
			},
		},
	},
	last_damage_profile={
		attack_strength="heavy",
		weapon_special=true,
		cleave ={
			attack={ 0.001,0.001 },
			impact={ 0.001,0.001 },
		},
		damage={
			targets={
				{
					custom_adm={
						attack={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.75,1.43 },
							["resistant"]= { 0.85,1.65 },
							["berserker"]= { 0.67,1.33 },
							["super_armor"]= { 0.52,1.08 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						},
						impact={
							["unarmored"]= { 0.67,1.33 },
							["armored"]= { 0.67,1.33 },
							["resistant"]= { 0.67,1.33 },
							["berserker"]= { 0.305,0.695 },
							["super_armor"]= { 0.305,0.695 },
							["disgustingly_resilient"]= { 0.67,1.33 },
							["void_shield"]= { 0.67,1.33 },
						}
					},
					damage= {550,1100},
					impact= {0,0},
				},
			},
		},
	},
	dodge_damage_profile={
		attack_strength="heavy",
		weapon_special=true,
		damage={
			default_adm={
				attack={
					["unarmored"]= 0,
					["armored"]= 0,
					["resistant"]= 0,
					["berserker"]= 0,
					["super_armor"]= 0,
					["disgustingly_resilient"]= 0,
					["void_shield"]= 0,
				},
				impact={
					["unarmored"]= 1,
					["armored"]= 1,
					["resistant"]= 1,
					["berserker"]= 0.5,
					["super_armor"]= 0.5,
					["disgustingly_resilient"]= 1,
					["void_shield"]= 0,
				}
			},
			targets={
				{
					damage= {0,0},
					impact= {12,16},
				},
			},
		},
	}
}

local light_damage_profile={
	attack_strength="light",
	weapon_special=false,
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.75,1.43 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 2,4 },
		impact={ 2,4 },
	},
	finesse_multiplier= 1.5,
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 0.48,1.02 },
						["super_armor"]= { 0.174,0.426 },
					},
					impact={
						["super_armor"]= { 0.25,0.375 },
					}
				},
				finesse_multiplier= {0.4,1},
				power_multiplier={0.6,1.4},
				damage= {80,140},
				impact= {4,8},
			},
			{
				damage= {20,30},
				impact= {3,6},
			},
		},
		default={
			damage= {0,0},
			impact= {1,3},
		}
	}
}

local light_cleave_damage_profile={
	attack_strength="light",
	weapon_special=false,
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.75,1.43 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 3,6 },
		impact={ 3,6 },
	},
	finesse_multiplier= 1.5,
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 0.48,1.02 },
						["super_armor"]= { 0.174,0.426 },
					},
					impact={
						["super_armor"]= { 0.25,0.375 },
					}
				},
				finesse_multiplier= {0.4,1},
				power_multiplier={0.6,1.4},
				damage= {80,140},
				impact= {4,8},
			},
			{
				damage= {20,30},
				impact= {3,6},
			},
		},
		default={
			damage= {0,0},
			impact= {1,3},
		}
	}
}


local light_tank_damage_profile={
	attack_strength="light",
	weapon_special=false,
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.85,1.65 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 5,9 },
		impact={ 5,9 },
	},
	finesse_multiplier= 1.5,
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 0.48,1.02 },
						["super_armor"]= { 0.174,0.426 },
					},
					impact={
						["super_armor"]= { 0.25,0.375 },
					}
				},
				damage= {90,140},
				impact= {8,16},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 1.035,1.965 },
						["resistant"]= { 1.035,1.965 },
						["super_armor"]= { 0.48,1.02 },
					},
					impact={
						["super_armor"]= { 0.25,0.375 },
					}
				},
				damage= {80,120},
				impact= {7,16},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 1.035,1.965},
						["resistant"]= { 1.035,1.965 },
						["super_armor"]= { 0.48,1.02 },
					},
					impact={
						["super_armor"]= { 0.25,0.375 },
					}
				},
				damage= {60,110},
				impact= {6,12},
			},
			{
				damage= {50,90},
				impact= {4,8},
			},
		},
		default={
			damage= {20,30},
			impact= {3,6},
		}
	}
}

local light_special_damage_profile={
	attack_strength="light",
	weapon_special=true,
	ignore_stagger_reduction=true,
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.85,1.65 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 0.001,0.001 },
		impact={ 0.001,0.001 },
	},
	finesse_multiplier= 1.5,
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 1.035,1.965 },
						["resistant"]= { 1.035,1.965 },
						["super_armor"]= { 0.48,1.02 },
					},
					impact={
						["super_armor"]= { 0.25,0.375 },
					}
				},
				finesse_multiplier= {0.4,1},
				power_multiplier={0.6,1.4},
				damage= {120,190},
				impact= {4,8},
			},
			{
				damage= {20,30},
				impact= {3,6},
			},
		},
		default={
			damage= {0,0},
			impact= {1,3},
		}
	}
}

local light_tank_special_damage_profile={
	attack_strength="light",
	weapon_special=true,
	ignore_stagger_reduction=true,
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.85,1.65 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 0.001,0.001 },
		impact={ 0.001,0.001 },
	},
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 1.035,1.965 },
						["resistant"]= { 1.035,1.965 },
						["super_armor"]= { 0.48,1.02 },
					},
					impact={
						["super_armor"]= { 0.75,1.43 },
					}
				},
				damage= {120,190},
				impact= {10,18},
			},
			{
				damage= {20,30},
				impact= {3,6},
			},
		},
		default={
			damage= {0,0},
			impact= {1,3},
		}
	}
}

local heavy_damage_profile={
	attack_strength="heavy",
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.85,1.65 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 5.5,10.5 },
		impact={ 5.5,10.5 },
	},
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 0.48,1.02 },
						["super_armor"]= { 0.174,0.426 },
					},
					impact={
						["super_armor"]= { 0.75,1.43 },
					}
				},
				finesse_multiplier= {0.305,0.695},
				power_multiplier= {0.6,1.4},
				damage= {150,300},
				impact= {10,18},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {100,200},
				impact= {6,18},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {75,140},
				impact= {5,13},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {10,55},
				impact= {6,8},
			},
		},
		default={
			damage= {0,0},
			impact= {4,6},
		}
	}
}

local heavy_smiter_damage_profile={
	attack_strength="heavy",
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.85,1.65 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 0.001,0.001 },
		impact={ 0.001,0.001 },
	},
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 0.48,1.02 },
						["super_armor"]= { 0.174,0.426 },
					},
					impact={
						["super_armor"]= { 0.67,1.33 },
					}
				},
				finesse_multiplier= {0.305,0.695},
				power_multiplier= {0.7,1.1},
				damage= {100,220},
				impact= {7,15},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {50,100},
				impact= {6,12},
			},
		},
		default={
			damage= {0,0},
			impact= {4,6},
		}
	}
}

local heavy_special_damage_profile={
	attack_strength="heavy",
	weapon_special=true,
	ignore_stagger_reduction=true,
	default_adm= {
		attack={
			["unarmored"]= { 0.75,1.43 },
			["armored"]= { 0.48,1.02 },
			["resistant"]= { 0.67,1.33 },
			["berserker"]= { 0.85,1.65 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.85,1.65 },
			["void_shield"]= { 0.48,1.02 },
		},
		impact={
			["unarmored"]= { 0.67,1.33 },
			["armored"]= { 0.67,1.33 },
			["resistant"]= { 0.143,0.358 },
			["berserker"]= { 0.143,0.358 },
			["super_armor"]= { 0,0 },
			["disgustingly_resilient"]= { 0.67,1.33 },
			["void_shield"]= { 0.67,1.33 },
		}
	},
	cleave ={
		attack={ 0.001,0.001 },
		impact={ 0.001,0.001 },
	},
	damage={
		targets={
			{
				custom_adm={
					attack={
						["armored"]= { 0.48,1.02 },
						["super_armor"]= { 0.174,0.426 },
					},
					impact={
						["super_armor"]= { 0.75,1.43 },
					}
				},
				finesse_multiplier= {0.305,0.695},
				power_multiplier= {0.6,1.4},
				damage= {150,300},
				impact= {10,18},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {100,200},
				impact= {6,18},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {75,140},
				impact= {5,13},
			},
			{
				custom_adm={
					attack={
						["armored"]= { 0.67,1.33 },
					},
					impact={
						["super_armor"]= { 0.41,0.891 },
					}
				},
				damage= {10,55},
				impact= {6,8},
			},
		},
		default={
			damage= {0,0},
			impact= {4,6},
		}
	}
}

return {
	weapon_name= "chainaxe_p1_m1",
	special_details ={
		special_duration=0,
		num_activations=0,
	},
	actions={
		action_right_light_pushfollow={
			range= 1.35,
			chain_actions={
				start_attack={
					action_name = "action_melee_start_left",
					chain_time = 0.8,
				},
				special_action={
					action_name = "action_toggle_special",
					chain_time = 0.35,
				},
				block={
					action_name= "action_block",
					chain_time = 0.8,
				},
			},
			damage_profile=light_tank_damage_profile,
			damage_profile_special_active=light_tank_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
		action_left_down_light={
			during_sprint=true,
			range= 1.25,
			chain_actions={
				start_attack={
					{
						action_name = "action_melee_start_right_special",
						chain_time = 0.2,
					},
					{
						action_name= "action_melee_start_right",
						chain_time= 0.6,
					},
				},
				special_action={
					action_name = "action_toggle_special",
					chain_time = 0.25,
				},
				block={
					action_name= "action_block",
					chain_time = 0.25,
					chain_until = 0.1,
				},
			},
			damage_profile=light_damage_profile,
			damage_profile_special_active=light_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
		action_right_diagonal_light={
			during_sprint=true,
			range= 1.25,
			chain_actions={
				start_attack={
					action_name= "action_melee_start_left_2",
					chain_time= 0.6,
				},
			},
			damage_profile=light_damage_profile,
			damage_profile_special_active=light_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
		action_left_light={
			during_sprint=true,
			range= 1.25,
			chain_actions={
				start_attack={
					action_name= "action_melee_start_right_2",
					chain_time= 0.6,
				},
				special_action={
					action_name = "action_toggle_special",
				},
				block={
					action_name= "action_block",
					chain_time = 0.25,
				}
			},
			damage_profile=light_cleave_damage_profile,
			damage_profile_special_active=light_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
		action_right_down_light={
			during_sprint=true,
			range= 1.25,
			chain_actions={
				start_attack={
					{
						action_name = "action_melee_start_left_special",
						chain_time= 0.6,
					},
					{
						action_name= "action_melee_start_left",
						chain_time= 0.6,
					},
				},
			},
			damage_profile=light_damage_profile,
			damage_profile_special_active=light_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
		action_left_heavy={
			during_sprint=true,
			range= 1.25,
			damage_profile=heavy_damage_profile,
			damage_profile_special_active=heavy_special_damage_profile,
			stickiness={
			},
			special_stickiness=heavy_special_sticky,
		},
		action_right_heavy={
			during_sprint=true,
			range= 1.25,
			damage_profile=heavy_damage_profile,
			damage_profile_special_active=heavy_special_damage_profile,
			stickiness={
			},
			special_stickiness=heavy_special_sticky,
		},
		action_heavy_special={
			during_sprint=true,
			range= 1.25,
			chain_actions={
				start_attack = {
					action_name = "action_melee_start_right",
					chain_time = 0.2,
				},
			},
			damage_profile=heavy_smiter_damage_profile,
			damage_profile_special_active=heavy_special_damage_profile,
			stickiness={
			},
			special_stickiness=heavy_special_sticky,
		},
		action_melee_start_right_special={
			copy_from="action_melee_start_right_2",
			chain_actions={
				light_attack = {
					action_name = "action_right_diagonal_light",
					chain_time = 0.2,
				},
			},
			action_condition_func = function (action_settings, condition_func_params, used_input)
				return condition_func_params.inventory_slot_component.special_active
			end,
		},
		action_melee_start_left={
			chain_actions={
				light_attack = {
					action_name = "action_left_sweep_light",
					chain_time = 0,
				},
			},
		},
		action_left_sweep_light={
			copy_from="action_left_heavy",
			chain_actions={
				start_attack = {
					action_name = "action_melee_start_right",
					chain_time = 0.4,
				},
			},
			damage_profile=light_cleave_damage_profile,
			damage_profile_special_active=light_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
		action_melee_start_right={
			chain_actions={
				light_attack = {
					action_name = "action_right_sweep_light",
					chain_time = 0.1,
				},
			},
		},
		action_right_sweep_light={
			copy_from="action_right_light_pushfollow",
			chain_actions={
				start_attack={
					action_name= "action_melee_start_left_2",
					chain_time= 0.5,
				},
			},
			damage_profile=light_cleave_damage_profile,
			damage_profile_special_active=light_special_damage_profile,
			stickiness={
			},
			special_stickiness=special_sticky,
		},
	},
}