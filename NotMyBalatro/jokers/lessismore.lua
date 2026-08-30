
SMODS.Joker{ --Less Is More
    key = "lessismore",
    config = {
        extra = {
            currenthandsize = 0
        }
    },
    loc_txt = {
        ['name'] = 'Less Is More',
        ['text'] = {
            [1] = 'This joker gain {X:red,C:white}X1{} Mult when hand size is below 8',
            [2] = '{C:inactive}Currently {X:red,C:white}X#1# {}{C:inactive} Mult{} {}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 2,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 20,
    rarity = 4,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["notmybal_mycustom_jokers"] = true },
    soul_pos = {
        x = 3,
        y = 0
    },
    in_pool = function(self, args)
        return (
            not args 
            or args.source ~= 'sho' 
            or args.source == 'buf' or args.source == 'jud' or args.source == 'rif' or args.source == 'rta' or args.source == 'sou' or args.source == 'uta' or args.source == 'wra'
        )
        and true
    end,
    
    loc_vars = function(self, info_queue, card)
        
        return {vars = {((G.hand and G.hand.config.card_limit or 0) or 0)}}
    end,
    
    calculate = function(self, card, context)
        if context.cardarea == G.jokers and context.joker_main  then
            if to_big(G.hand.config.card_limit) < to_big(8) then
                return {
                    Xmult = (G.hand and G.hand.config.card_limit or 0)
                }
            end
        end
    end
}