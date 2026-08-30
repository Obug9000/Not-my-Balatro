
SMODS.Back {
    key = 'rainbow_deck',
    pos = { x = 1, y = 0 },
    config = {
        extra = {
            hand_size0 = 3,
            play_size0 = 3,
            discard_size0 = 3
        },
    },
    loc_txt = {
        name = 'Rainbow Deck',
        text = {
            [1] = '{C:attention}+3{} Hands, Discards, Hand Size, Consumable Slots,',
            [2] = 'Joker Slots, Play size, Discard Size and',
            [3] = 'a Negative Eternal So And So Joker'
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    apply = function(self, back)
        G.E_MANAGER:add_event(Event({
            func = function()
                play_sound('timpani')
                local new_joker = SMODS.add_card({ set = 'Joker', key = 'j_notmybal_soandso' })
                if new_joker then
                end
                return true
            end
        }))
        G.GAME.starting_params.hands = G.GAME.starting_params.hands + 3
        G.GAME.starting_params.hands = G.GAME.starting_params.hands + 3
        G.GAME.starting_params.consumable_slots = G.GAME.starting_params.consumable_slots + 3
        G.GAME.starting_params.joker_slots = G.GAME.starting_params.joker_slots + 3
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    
                    
                    G.hand:change_size(3)
                    return true
                end
            })),
            extra = {
                
                G.E_MANAGER:add_event(Event({
                    func = function()
                        
                        
                        SMODS.change_play_limit(3)
                        return true
                    end
                })),
                colour = G.C.WHITE,
                extra = {
                    
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            
                            
                            SMODS.change_discard_limit(3)
                            return true
                        end
                    })),
                    colour = G.C.WHITE
                }
            }
        }
    end
}