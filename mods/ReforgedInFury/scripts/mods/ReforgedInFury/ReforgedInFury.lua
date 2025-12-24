local mod = get_mod("ReforgedInFury")

--MALES PERSONAS
--MALE A vvvvvvvvvvvvvvv
mod:hook_require("dialogues/generated/gameplay_vo_zealot_male_a", function(gameplay_vo_zealot_male_a)
    -- Check if gameplay_vo_zealot_male_c exists
    if not gameplay_vo_zealot_male_a then
        mod:info("Failed to hook gameplay_vo_zealot_male_a: file is nil")
        return
    end

    -- Check if ability_maniac exists
    local ability_maniac = gameplay_vo_zealot_male_a.ability_maniac
    if not ability_maniac then
        mod:info("ability_maniac is missing in gameplay_vo_zealot_male_a!")
        return
    end

    -- Replace sound_events and related fields
    ability_maniac.sound_events = {
        "loc_zealot_male_a__ability_banisher_01",
        "loc_zealot_male_a__ability_banisher_02",
        "loc_zealot_male_a__ability_banisher_03",
        "loc_zealot_male_a__ability_banisher_04",
        "loc_zealot_male_a__ability_banisher_05",
        "loc_zealot_male_a__ability_banisher_06",
        "loc_zealot_male_a__ability_banisher_07",
        "loc_zealot_male_a__ability_banisher_08",
        "loc_zealot_male_a__ability_banisher_09",
        "loc_zealot_male_a__ability_banisher_10",
        "loc_zealot_male_a__ability_banisher_impact_01",
        "loc_zealot_male_a__ability_banisher_impact_02",
        "loc_zealot_male_a__ability_banisher_impact_03",
        "loc_zealot_male_a__ability_banisher_impact_04",
        "loc_zealot_male_a__ability_banisher_impact_05",
        "loc_zealot_male_a__ability_banisher_impact_06",
        "loc_zealot_male_a__ability_banisher_impact_07",
        "loc_zealot_male_a__ability_banisher_impact_08",
        "loc_zealot_male_a__ability_banisher_impact_09",
        "loc_zealot_male_a__ability_banisher_impact_10",
        "loc_zealot_male_a__ability_maniac_01",
        "loc_zealot_male_a__ability_maniac_02",
        "loc_zealot_male_a__ability_maniac_03",
        "loc_zealot_male_a__ability_maniac_04",
        "loc_zealot_male_a__ability_maniac_05",
        "loc_zealot_male_a__ability_maniac_06",
        "loc_zealot_male_a__ability_maniac_07",
        "loc_zealot_male_a__ability_maniac_08",
        "loc_zealot_male_a__ability_maniac_09",
        "loc_zealot_male_a__ability_maniac_10",
        "loc_zealot_male_a__ability_maniac_11",
        "loc_zealot_male_a__ability_maniac_12",
        "loc_zealot_male_a__ability_maniac_13",
        "loc_zealot_male_a__ability_maniac_14",
        "loc_zealot_male_a__ability_maniac_15",
    }
    ability_maniac.sound_events_duration = {
        2.300917,
        2.455333,
        2.603688,
        2.809521,
        3.143458,
        3.083333,
        3.488042,
        3.056063,
        2.870583,
        3.073083,
        2.567,
        1.200229,
        1.776313,
        1.763542,
        1.714958,
        3.143104,
        3.792229,
        1.72375,
        1.610583,
        1.974604,
        2.893063,
        2.494979,
        2.280917,
        2.103104,
        2.006438,
        2.591792,
        2.176292,
        2.529563,
        1.687104,
        2.888396,
        2.479292,
        2.381021,
        2.534813,
        1.967521,
        3.007521,
    }
    ability_maniac.sound_events_n = #ability_maniac.sound_events
    ability_maniac.randomize_indexes_n = 0
    ability_maniac.randomize_indexes = {}

    mod:info("Successfully replaced ability_maniac with ability_banisher!")
end)

--MALE B vvvvvvvvvvvvvvv

mod:hook_require("dialogues/generated/gameplay_vo_zealot_male_b", function(gameplay_vo_zealot_male_b)
    -- Check if gameplay_vo_zealot_male_c exists
    if not gameplay_vo_zealot_male_b then
        mod:info("Failed to hook gameplay_vo_zealot_male_b: file is nil")
        return
    end

    -- Check if ability_maniac exists
    local ability_maniac = gameplay_vo_zealot_male_b.ability_maniac
    if not ability_maniac then
        mod:info("ability_maniac is missing in gameplay_vo_zealot_male_b!")
        return
    end

    -- Replace sound_events and related fields
    ability_maniac.sound_events = {
        "loc_zealot_male_b__ability_banisher_01",
        "loc_zealot_male_b__ability_banisher_02",
        "loc_zealot_male_b__ability_banisher_03",
        "loc_zealot_male_b__ability_banisher_04",
        "loc_zealot_male_b__ability_banisher_05",
        "loc_zealot_male_b__ability_banisher_06",
        "loc_zealot_male_b__ability_banisher_07",
        "loc_zealot_male_b__ability_banisher_08",
        "loc_zealot_male_b__ability_banisher_09",
        "loc_zealot_male_b__ability_banisher_10",
        "loc_zealot_male_b__ability_banisher_impact_01",
        "loc_zealot_male_b__ability_banisher_impact_02",
        "loc_zealot_male_b__ability_banisher_impact_03",
        "loc_zealot_male_b__ability_banisher_impact_04",
        "loc_zealot_male_b__ability_banisher_impact_05",
        "loc_zealot_male_b__ability_banisher_impact_06",
        "loc_zealot_male_b__ability_banisher_impact_07",
        "loc_zealot_male_b__ability_banisher_impact_08",
        "loc_zealot_male_b__ability_banisher_impact_09",
        "loc_zealot_male_b__ability_banisher_impact_10",
        "loc_zealot_male_b__ability_maniac_01",
        "loc_zealot_male_b__ability_maniac_02",
        "loc_zealot_male_b__ability_maniac_03",
        "loc_zealot_male_b__ability_maniac_04",
        "loc_zealot_male_b__ability_maniac_05",
        "loc_zealot_male_b__ability_maniac_06",
        "loc_zealot_male_b__ability_maniac_07",
        "loc_zealot_male_b__ability_maniac_08",
        "loc_zealot_male_b__ability_maniac_09",
        "loc_zealot_male_b__ability_maniac_10",
        "loc_zealot_male_b__ability_maniac_11",
        "loc_zealot_male_b__ability_maniac_12",
        "loc_zealot_male_b__ability_maniac_13",
        "loc_zealot_male_b__ability_maniac_14",
        "loc_zealot_male_b__ability_maniac_15",
    }
    ability_maniac.sound_events_duration = {
        2.295417,
        2.041896,
        4.004063,
        3.237021,
        4.500417,
        3.951917,
        3.764521,
        3.690583,
        3.517417,
        3.641417,
        2.058458,
        1.825188,
        3.572021,
        1.986438,
        1.953021,
        1.530271,
        1.36025,
        1.413771,
        0.813104,
        0.850813,
        2.466708,
        2.538396,
        2.890563,
        2.132938,
        1.577604,
        1.815271,
        2.028563,
        5.450229,
        1.856542,
        1.658521,
        2.345313,
        3.104729,
        2.292292,
        3.091,
        3.235813,
    }
    ability_maniac.sound_events_n = #ability_maniac.sound_events
    ability_maniac.randomize_indexes_n = 0
    ability_maniac.randomize_indexes = {}

    mod:info("Successfully replaced ability_maniac with ability_banisher!")
end)

--MALE C vvvvvvvvvvvvvvv

mod:hook_require("dialogues/generated/gameplay_vo_zealot_male_c", function(gameplay_vo_zealot_male_c)
    -- Check if gameplay_vo_zealot_male_c exists
    if not gameplay_vo_zealot_male_c then
        mod:echo("Failed to hook gameplay_vo_zealot_male_c: file is nil")
        return
    end

    -- Check if ability_maniac exists
    local ability_maniac = gameplay_vo_zealot_male_c.ability_maniac
    if not ability_maniac then
        mod:info("ability_maniac is missing in gameplay_vo_zealot_male_c!")
        return
    end

    -- Replace sound_events and related fields
    ability_maniac.sound_events = {
        "loc_zealot_male_c__ability_banisher_01",
        "loc_zealot_male_c__ability_banisher_02",
        "loc_zealot_male_c__ability_banisher_03",
        "loc_zealot_male_c__ability_banisher_04",
        "loc_zealot_male_c__ability_banisher_05",
        "loc_zealot_male_c__ability_banisher_06",
        "loc_zealot_male_c__ability_banisher_07",
        "loc_zealot_male_c__ability_banisher_08",
        "loc_zealot_male_c__ability_banisher_09",
        "loc_zealot_male_c__ability_banisher_10",
        "loc_zealot_male_c__ability_banisher_impact_01",
		"loc_zealot_male_c__ability_banisher_impact_02",
		"loc_zealot_male_c__ability_banisher_impact_03",
		"loc_zealot_male_c__ability_banisher_impact_04",
		"loc_zealot_male_c__ability_banisher_impact_05",
		"loc_zealot_male_c__ability_banisher_impact_06",
		"loc_zealot_male_c__ability_banisher_impact_07",
		"loc_zealot_male_c__ability_banisher_impact_08",
		"loc_zealot_male_c__ability_banisher_impact_09",
		"loc_zealot_male_c__ability_banisher_impact_10",
        "loc_zealot_male_c__ability_maniac_01",
        "loc_zealot_male_c__ability_maniac_02",
        "loc_zealot_male_c__ability_maniac_03",
        "loc_zealot_male_c__ability_maniac_04",
        "loc_zealot_male_c__ability_maniac_05",
        "loc_zealot_male_c__ability_maniac_06",
        "loc_zealot_male_c__ability_maniac_07",
        "loc_zealot_male_c__ability_maniac_08",
        "loc_zealot_male_c__ability_maniac_09",
        "loc_zealot_male_c__ability_maniac_10",
        "loc_zealot_male_c__ability_maniac_11",
        "loc_zealot_male_c__ability_maniac_12",
        "loc_zealot_male_c__ability_maniac_13",
        "loc_zealot_male_c__ability_maniac_14",
        "loc_zealot_male_c__ability_maniac_15",
    }
    ability_maniac.sound_events_duration = {
        2.475813,
        2.845667,
        3.167208,
        2.931729,
        2.814229,
        3.651688,
        2.564667,
        2.744563,
        2.326813,
        2.92625,
        1.138604,
        1.646875,
        1.661438,
        2.244979,
        2.676875,
        1.284083,
        3.201958,
        2.815188,
        1.35775,
        2.140604,
        2.436104,
        2.94925,
        2.748646,
        2.338854,
        2.338792,
        2.243167,
        2.446771,
        2.341625,
        2.984271,
        2.558792,
        2.278292,
        2.536667,
        1.773,
        2.366292,
        2.356708,
    }
    ability_maniac.sound_events_n = #ability_maniac.sound_events
    ability_maniac.randomize_indexes_n = 0
    ability_maniac.randomize_indexes = {}

    mod:info("Successfully replaced ability_maniac with ability_banisher!")
end)

 --FEMALES PERSONAS
 --FEMALE A vvvvvvvvvvvvvvv

mod:hook_require("dialogues/generated/gameplay_vo_zealot_female_a", function(gameplay_vo_zealot_female_a)
    -- Check if gameplay_vo_zealot_male_c exists
    if not gameplay_vo_zealot_female_a then
        mod:info("Failed to hook gameplay_vo_zealot_female_a: file is nil")
        return
    end

    -- Check if ability_maniac exists
    local ability_maniac = gameplay_vo_zealot_female_a.ability_maniac
    if not ability_maniac then
        mod:info("ability_maniac is missing in gameplay_vo_zealot_female_a!")
        return
    end

    -- Replace sound_events and related fields
    ability_maniac.sound_events = {
        "loc_zealot_female_a__ability_banisher_01",
        "loc_zealot_female_a__ability_banisher_02",
        "loc_zealot_female_a__ability_banisher_03",
        "loc_zealot_female_a__ability_banisher_04",
        "loc_zealot_female_a__ability_banisher_05",
        "loc_zealot_female_a__ability_banisher_06",
        "loc_zealot_female_a__ability_banisher_07",
        "loc_zealot_female_a__ability_banisher_08",
        "loc_zealot_female_a__ability_banisher_09",
        "loc_zealot_female_a__ability_banisher_10",
        "loc_zealot_female_a__ability_banisher_impact_01",
        "loc_zealot_female_a__ability_banisher_impact_02",
        "loc_zealot_female_a__ability_banisher_impact_03",
        "loc_zealot_female_a__ability_banisher_impact_04",
        "loc_zealot_female_a__ability_banisher_impact_05",
        "loc_zealot_female_a__ability_banisher_impact_06",
        "loc_zealot_female_a__ability_banisher_impact_07",
        "loc_zealot_female_a__ability_banisher_impact_08",
        "loc_zealot_female_a__ability_banisher_impact_09",
        "loc_zealot_female_a__ability_banisher_impact_10",
        "loc_zealot_female_a__ability_maniac_01",
        "loc_zealot_female_a__ability_maniac_02",
        "loc_zealot_female_a__ability_maniac_03",
        "loc_zealot_female_a__ability_maniac_04",
        "loc_zealot_female_a__ability_maniac_05",
        "loc_zealot_female_a__ability_maniac_06",
        "loc_zealot_female_a__ability_maniac_07",
        "loc_zealot_female_a__ability_maniac_08",
        "loc_zealot_female_a__ability_maniac_09",
        "loc_zealot_female_a__ability_maniac_10",
        "loc_zealot_female_a__ability_maniac_11",
        "loc_zealot_female_a__ability_maniac_12",
        "loc_zealot_female_a__ability_maniac_13",
        "loc_zealot_female_a__ability_maniac_14",
        "loc_zealot_female_a__ability_maniac_15",
    }
    ability_maniac.sound_events_duration = {
        2.977688,
        2.827563,
        2.355229,
        2.308938,
        2.67025,
        2.522292,
        3.095104,
        2.654979,
        2.516958,
        2.328375,
        1.757833,
        1.043021,
        1.584479,
        1.209042,
        1.680479,
        1.944313,
        2.76825,
        1.152938,
        1.095021,
        1.313813,
        2.036188,
        1.928396,
        1.562521,
        1.598979,
        1.866688,
        1.953646,
        1.823396,
        1.98375,
        1.613813,
        2.129104,
        1.5565,
        2.201833,
        1.580208,
        1.609896,
        2.464146,
    }
    ability_maniac.sound_events_n = #ability_maniac.sound_events
    ability_maniac.randomize_indexes_n = 0
    ability_maniac.randomize_indexes = {}

    mod:info("Successfully replaced ability_maniac with ability_banisher!")
end)

--FEMALE B vvvvvvvvvvvvvvv

mod:hook_require("dialogues/generated/gameplay_vo_zealot_female_b", function(gameplay_vo_zealot_female_b)
    -- Check if gameplay_vo_zealot_male_c exists
    if not gameplay_vo_zealot_female_b then
        mod:info("Failed to hook gameplay_vo_zealot_female_b : file is nil")
        return
    end

    -- Check if ability_maniac exists
    local ability_maniac = gameplay_vo_zealot_female_b.ability_maniac
    if not ability_maniac then
        mod:info("ability_maniac is missing in gameplay_vo_zealot_female_b!")
        return
    end

    -- Replace sound_events and related fields
    ability_maniac.sound_events = {
        "loc_zealot_female_b__ability_banisher_01",
        "loc_zealot_female_b__ability_banisher_02",
        "loc_zealot_female_b__ability_banisher_03",
        "loc_zealot_female_b__ability_banisher_04",
        "loc_zealot_female_b__ability_banisher_05",
        "loc_zealot_female_b__ability_banisher_06",
        "loc_zealot_female_b__ability_banisher_07",
        "loc_zealot_female_b__ability_banisher_08",
        "loc_zealot_female_b__ability_banisher_09",
        "loc_zealot_female_b__ability_banisher_10",
        "loc_zealot_female_b__ability_banisher_impact_01",
        "loc_zealot_female_b__ability_banisher_impact_02",
        "loc_zealot_female_b__ability_banisher_impact_03",
        "loc_zealot_female_b__ability_banisher_impact_04",
        "loc_zealot_female_b__ability_banisher_impact_05",
        "loc_zealot_female_b__ability_banisher_impact_06",
        "loc_zealot_female_b__ability_banisher_impact_07",
        "loc_zealot_female_b__ability_banisher_impact_08",
        "loc_zealot_female_b__ability_banisher_impact_09",
        "loc_zealot_female_b__ability_banisher_impact_10",
        "loc_zealot_female_b__ability_maniac_01",
        "loc_zealot_female_b__ability_maniac_02",
        "loc_zealot_female_b__ability_maniac_03",
        "loc_zealot_female_b__ability_maniac_04",
        "loc_zealot_female_b__ability_maniac_05",
        "loc_zealot_female_b__ability_maniac_06",
        "loc_zealot_female_b__ability_maniac_07",
        "loc_zealot_female_b__ability_maniac_08",
        "loc_zealot_female_b__ability_maniac_09",
        "loc_zealot_female_b__ability_maniac_10",
        "loc_zealot_female_b__ability_maniac_11",
        "loc_zealot_female_b__ability_maniac_12",
        "loc_zealot_female_b__ability_maniac_13",
        "loc_zealot_female_b__ability_maniac_14",
        "loc_zealot_female_b__ability_maniac_15",
    }
    ability_maniac.sound_events_duration = {
        3.004021,
        2.705708,
        3.797708,
        3.296021,
        4.060813,
        3.610458,
        4.306,
        3.966375,
        2.620479,
        2.437542,
        2.243167,
        2.084688,
        2.730708,
        2.087604,
        2.613813,
        2.160438,
        2.009375,
        1.783417,
        2.207688,
        1.7515,
        2.431521,
        2.209542,
        2.340042,
        2.446625,
        2.010792,
        2.009417,
        2.278292,
        4.20925,
        2.170833,
        2.113104,
        2.471417,
        3.073438,
        2.078188,
        3.228042,
        2.591063,
    }
    ability_maniac.sound_events_n = #ability_maniac.sound_events
    ability_maniac.randomize_indexes_n = 0
    ability_maniac.randomize_indexes = {}

    mod:info("Successfully replaced ability_maniac with ability_banisher!")
end)

--FEMALE C vvvvvvvvvvvvvvv

mod:hook_require("dialogues/generated/gameplay_vo_zealot_female_c", function(gameplay_vo_zealot_female_c)
    -- Check if gameplay_vo_zealot_male_c exists
    if not gameplay_vo_zealot_female_c then
        mod:info("Failed to hook gameplay_vo_zealot_female_c: file is nil")
        return
    end

    -- Check if ability_maniac exists
    local ability_maniac = gameplay_vo_zealot_female_c.ability_maniac
    if not ability_maniac then
        mod:info("ability_maniac is missing in gameplay_vo_zealot_female_c!")
        return
    end

    -- Replace sound_events and related fields
    ability_maniac.sound_events = {
        "loc_zealot_female_c__ability_banisher_01",
        "loc_zealot_female_c__ability_banisher_02",
        "loc_zealot_female_c__ability_banisher_03",
        "loc_zealot_female_c__ability_banisher_04",
        "loc_zealot_female_c__ability_banisher_05",
        "loc_zealot_female_c__ability_banisher_07",
        "loc_zealot_female_c__ability_banisher_08",
        "loc_zealot_female_c__ability_banisher_09",
        "loc_zealot_female_c__ability_banisher_10",
        "loc_zealot_female_c__ability_banisher_impact_01",
        "loc_zealot_female_c__ability_banisher_impact_02",
        "loc_zealot_female_c__ability_banisher_impact_03",
        "loc_zealot_female_c__ability_banisher_impact_04",
        "loc_zealot_female_c__ability_banisher_impact_05",
        "loc_zealot_female_c__ability_banisher_impact_06",
        "loc_zealot_female_c__ability_banisher_impact_07",
        "loc_zealot_female_c__ability_banisher_impact_08",
        "loc_zealot_female_c__ability_banisher_impact_09",
        "loc_zealot_female_c__ability_banisher_impact_10",
        "loc_zealot_female_c__ability_maniac_01",
        "loc_zealot_female_c__ability_maniac_02",
        "loc_zealot_female_c__ability_maniac_03",
        "loc_zealot_female_c__ability_maniac_04",
        "loc_zealot_female_c__ability_maniac_05",
        "loc_zealot_female_c__ability_maniac_06",
        "loc_zealot_female_c__ability_maniac_07",
        "loc_zealot_female_c__ability_maniac_08",
        "loc_zealot_female_c__ability_maniac_09",
        "loc_zealot_female_c__ability_maniac_10",
        "loc_zealot_female_c__ability_maniac_11",
        "loc_zealot_female_c__ability_maniac_12",
        "loc_zealot_female_c__ability_maniac_13",
        "loc_zealot_female_c__ability_maniac_14",
        "loc_zealot_female_c__ability_maniac_15",
    }
    ability_maniac.sound_events_duration = {
        2.237521,
        3.113688,
        3.643271,
        3.967792,
        3.2885,
        2.974604,
        3.866583,
        2.704646,
        2.842188,
        1.642292,
        1.848583,
        1.264542,
        2.376104,
        2.932667,
        2.31625,
        2.371646,
        1.940146,
        0.777917,
        0.566063,
        2.555396,
        3.071583,
        2.299375,
        2.421375,
        2.137417,
        2.137146,
        1.816979,
        2.014938,
        2.687792,
        2.266938,
        2.158604,
        2.723792,
        2.185292,
        1.995958,
        2.020354,
    }
    ability_maniac.sound_events_n = #ability_maniac.sound_events
    ability_maniac.randomize_indexes_n = 0
    ability_maniac.randomize_indexes = {}

    mod:info("Successfully replaced ability_maniac with ability_banisher!")
end)