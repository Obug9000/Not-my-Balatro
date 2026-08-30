
SMODS.Joker{ --Os = Mult
    key = "osmult",
    config = {
        extra = {
            xmult0 = 3,
            xmult = 1.5,
            xmult2 = 4,
            xmult3 = 3.5,
            xmult4 = 3.5
        }
    },
    loc_txt = {
        ['name'] = 'Os = Mult',
        ['text'] = {
            [1] = 'Gain different amounts of {X:red,C:white}XMult{} depending on',
            [2] = 'which operating system you are using',
            [3] = '{C:inactive}Note: If you are using proton/wine for Linux it will count',
            [4] = 'as windows{}'
        },
        ['unlock'] = {
            [1] = 'Unlocked by default.'
        }
    },
    pos = {
        x = 1,
        y = 0
    },
    display_size = {
        w = 71 * 1, 
        h = 95 * 1
    },
    cost = 6,
    rarity = 2,
    blueprint_compat = true,
    eternal_compat = true,
    perishable_compat = true,
    unlocked = true,
    discovered = true,
    atlas = 'CustomJokers',
    pools = { ["notmybal_mycustom_jokers"] = true },
    
    calculate = function(self, card, context)
        if context.after and context.cardarea == G.jokers  then
        end
        if context.cardarea == G.jokers and context.joker_main  then
            if love.system.getOS() == "Linux" then
                return {
                    Xmult = 3,
                    message = "Linux!"
                }
            elseif love.system.getOS() == "Windows" then
                return {
                    Xmult = 1.5,
                    message = "Windows!"
                }
            elseif love.system.getOS() == "iOS" then
                return {
                    Xmult = 4,
                    message = "iOS!"
                }
            elseif love.system.getOS() == "Android" then
                return {
                    Xmult = 3.5,
                    message = "Android!"
                }
            elseif love.system.getOS() == "OS X" then
                return {
                    Xmult = 3.5,
                    message = "OS X!"
                }
            end
        end
    end
}