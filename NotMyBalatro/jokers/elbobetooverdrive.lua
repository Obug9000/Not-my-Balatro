
SMODS.Joker{ --El Bobeto OVERDRIVE
    key = "elbobetooverdrive",
    config = {
        extra = {
            emult0 = 999999
        }
    },
    loc_txt = {
        ['name'] = 'El Bobeto OVERDRIVE',
        ['text'] = {
            [1] = '{X:red,C:white}^999999{} Mult'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 5,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 1000000000000000000,
    rarity = "notmybal_cheater_cheater_pumpkin_eater",
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["notmybal_mycustom_jokers"] = true },
    in_pool = function(self, args)
        return (
            not args 
            or args.source ~= 'sho' and args.source ~= 'buf' and args.source ~= 'jud' 
            or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            return {
                e_mult = 999999
            }
        end
    end
}