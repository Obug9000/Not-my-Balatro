
SMODS.Back {
    key = 'golden_deck',
    pos = { x = 0, y = 0 },
    config = {
        consumables = {"c_hermit","c_temperance"},
    },
    loc_txt = {
        name = 'Golden Deck',
        text = {
            [1] = 'Start with a Hermit and a Temperance',
            [2] = 'and also uncapped Interest also start with{C:money} $25{}'
        },
    },
    unlocked = true,
    discovered = true,
    no_collection = false,
    atlas = 'CustomDecks',
    apply = function(self, back)
        G.GAME.starting_params.dollars = G.GAME.starting_params.dollars +21
        return {
            
            G.E_MANAGER:add_event(Event({
                func = function()
                    G.GAME.interest_cap = 1000000
                    return true
                end
            }))
            
        }
    end
}