
SMODS.Enhancement {
    key = 'bigsteel',
    pos = { x = 0, y = 0 },
    config = {
        extra = {
            xmult0 = 3
        }
    },
    loc_txt = {
        name = 'Big steel',
        text = {
            [1] = '{X:red,C:white}X3{} Mult while held in hand'
        }
    },
    atlas = 'CustomEnhancements',
    any_suit = true,
    replace_base_card = false,
    no_rank = false,
    no_suit = false,
    always_scores = false,
    unlocked = true,
    discovered = true,
    no_collection = false,
    weight = 5,
    calculate = function(self, card, context)
        if context.cardarea == G.hand and context.main_scoring then
            return {
                Xmult = 3
            }
        end
    end
}