SMODS.Rarity {
    key = "cheater_cheater_pumpkin_eater",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0,
    badge_colour = HEX('ff9b00'),
    loc_txt = {
        name = "Cheater Cheater Pumpkin Eater"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}

SMODS.Rarity {
    key = "other",
    pools = {
        ["Joker"] = true
    },
    default_weight = 0,
    badge_colour = HEX('6A7A8B'),
    loc_txt = {
        name = "Other"
    },
    get_weight = function(self, weight, object_type)
        return weight
    end,
}