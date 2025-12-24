return {
	weapon_name= "chainsword_p1_m1",
	actions={
		action_left_heavy = {
			chain_actions={
				start_attack = {
					action_name = "action_melee_start_right",
					chain_time = 0.8,
				},
				block = {
					action_name = "action_block",
					chain_time = 0.4,
				},
				special_action = {
					action_name = "action_toggle_special",
					chain_time = 0.4,
				},
			},
			damage_profile={
				default_adm= {
					attack={
						["unarmored"]= { 0.67,1.33 },
						["armored"]= { 0.52,1.08 },
						["resistant"]= { 0.67,1.33 },
						["berserker"]= { 0.67,1.33 },
						["super_armor"]= { 0.143,0.358 },
						["disgustingly_resilient"]= { 0.85,1.65 },
						["void_shield"]= { 0.67,1.33 },
					},
					impact={
						["unarmored"]= { 0.67,1.33 },
						["armored"]= { 0.67,1.33 },
						["resistant"]= { 0.67,1.33 },
						["berserker"]= { 1.225,2.275 },
						["super_armor"]= { 0.305,0.695 },
						["disgustingly_resilient"]= { 0.67,1.33 },
						["void_shield"]= { 0.67,1.33 },
					}
				},
				cleave ={
					attack={ 5.5,10.5 },
					impact={ 5.5,10.5 },
				},
				finesse_multiplier = 1.5,
				damage={
					targets={
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.24,0.56 },
								},
								impact={
									["super_armor"]= { 0.67,1.33 },
								}
							},
							power_multiplier= {0.6,1.4},
							finesse_multiplier= {0.67,1.33},
							damage= {135,270},
							impact= {9,18},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {80,160},
							impact= {8,16},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {65,130},
							impact= {7,14},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {55,110},
							impact= {5,10},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {45,90},
							impact= {5,10},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {35,70},
							impact= {5,10},
						},
					},
					default={
						finesse_multiplier= {0.67,1.33},
						damage= {30,60},
						impact= {5,10},
					}
				}
			},
			stickiness={
				weapon_special=false,
				sticks=true,
				duration=0.3,
				tick_count=2,
				damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								damage= {80,120},
								impact= {3,6},
							},
						},
					},
				},
				last_damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.75,1.43 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.85,1.65 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								damage= {140,240},
								impact= {4,7},
							},
						},
					},
				},
			},
			special_stickiness={
				weapon_special=true,
				sticks=true,
				duration=1,
				tick_count=3,
				damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								power_multiplier= {0.5,1.5},
								finesse_multiplier= {0.2,0.6},
								damage= {225,450},
								impact= {10,20},
							},
						},
					},
				},
				last_damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.75,1.43 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.85,1.65 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								power_multiplier= {0.5,1.5},
								finesse_multiplier= {0.2,0.6},
								damage= {500,1000},
								impact= {0,0},
							},
						},
					},
				},
			},
		},
		action_right_heavy = {
			chain_actions={
				start_attack = {
					action_name = "action_melee_start_left_2",
					chain_time = 0.7,
				},
				block = {
					action_name = "action_block",
					chain_time = 0.5,
				},
				special_action = {
					action_name = "action_toggle_special",
					chain_time = 0.5,
				},
			},
			damage_profile={
				default_adm= {
					attack={
						["unarmored"]= { 0.67,1.33 },
						["armored"]= { 0.52,1.08 },
						["resistant"]= { 0.67,1.33 },
						["berserker"]= { 0.67,1.33 },
						["super_armor"]= { 0.143,0.358 },
						["disgustingly_resilient"]= { 0.85,1.65 },
						["void_shield"]= { 0.67,1.33 },
					},
					impact={
						["unarmored"]= { 0.67,1.33 },
						["armored"]= { 0.67,1.33 },
						["resistant"]= { 0.67,1.33 },
						["berserker"]= { 1.225,2.275 },
						["super_armor"]= { 0.305,0.695 },
						["disgustingly_resilient"]= { 0.67,1.33 },
						["void_shield"]= { 0.67,1.33 },
					}
				},
				cleave ={
					attack={ 5.5,10.5 },
					impact={ 5.5,10.5 },
				},
				finesse_multiplier = 1.5,
				damage={
					targets={
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.24,0.56 },
								},
								impact={
									["super_armor"]= { 0.67,1.33 },
								}
							},
							power_multiplier= {0.6,1.4},
							finesse_multiplier= {0.67,1.33},
							damage= {135,270},
							impact= {9,18},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {80,160},
							impact= {8,16},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {65,130},
							impact= {7,14},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {55,110},
							impact= {5,10},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {45,90},
							impact= {5,10},
						},
						{
							custom_adm= {
								attack={
									["super_armor"]= { 0.67,1.33 },
								},
								impact={
									["super_armor"]= { 0.41,0.891 },
								}
							},
							finesse_multiplier= {0.67,1.33},
							damage= {35,70},
							impact= {5,10},
						},
					},
					default={
						finesse_multiplier= {0.67,1.33},
						damage= {30,60},
						impact= {5,10},
					}
				}
			},
			stickiness={
				weapon_special=false,
				sticks=true,
				duration=0.3,
				tick_count=2,
				damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								damage= {80,120},
								impact= {3,6},
							},
						},
					},
				},
				last_damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.75,1.43 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.85,1.65 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								damage= {140,240},
								impact= {4,7},
							},
						},
					},
				},
			},
			special_stickiness={
				weapon_special=true,
				sticks=true,
				duration=1,
				tick_count=3,
				damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								power_multiplier= {0.5,1.5},
								finesse_multiplier= {0.2,0.6},
								damage= {225,450},
								impact= {10,20},
							},
						},
					},
				},
				last_damage_profile={
					damage={
						targets={
							{
								custom_adm={
									attack={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.75,1.43 },
										["resistant"]= { 1.035,1.965 },
										["berserker"]= { 0.85,1.65 },
										["super_armor"]= { 0.48,1.02 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									},
									impact={
										["unarmored"]= { 0.67,1.33 },
										["armored"]= { 0.67,1.33 },
										["resistant"]= { 0.67,1.33 },
										["berserker"]= { 0.67,1.33 },
										["super_armor"]= { 0.67,1.33 },
										["disgustingly_resilient"]= { 0.67,1.33 },
										["void_shield"]= { 0.67,1.33 },
									}
								},
								power_multiplier= {0.5,1.5},
								finesse_multiplier= {0.2,0.6},
								damage= {500,1000},
								impact= {0,0},
							},
						},
					},
				},
			},
		},
	},
}