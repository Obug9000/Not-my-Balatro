
SMODS.Consumable {
    key = 'rkey',
    set = 'Tarot',
    pos = { x = 0, y = 0 },
    config = { 
        extra = {
            ante_value0 = 1   
        } 
    },
    loc_txt = {
        name = 'R Key',
        text = {
            [1] = 'Reset to ante {C:attention}1{}'
        }
    },
    cost = 3,
    unlocked = true,
    discovered = true,
    hidden = false,
    can_repeat_soul = false,
    atlas = 'CustomConsumables',
    use = function(self, card, area, copier)
        local used_card = copier or card
        local mod = 1 - G.GAME.round_resets.ante
        ease_ante(mod)
        G.E_MANAGER:add_event(Event({
            func = function()
                
                G.GAME.round_resets.blind_ante = 1
                card_eval_status_text(used_card, 'extra', nil, nil, nil, {message = "Ante set to "..tostring(1), colour = G.C.YELLOW})
                return true
            end,
        }))
        delay(0.6)
    end,
    can_use = function(self, card)
        return true
    end
}