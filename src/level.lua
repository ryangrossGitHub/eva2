lvl = {}
lvl.__index = lvl

function lvl.new()
    local self = setmetatable({}, lvl)
    return self
end

function lvl:get_flag(x, y, flag)
    local tx = flr(x / 8)
    local ty = flr(y / 8)
    
    -- if in the second 128-tile screen, shift left 128 tiles and down 16 rows
    if tx >= 128 then
        tx -= 128
        ty += 16
    end
    
    -- prevent reading sprite memory if player goes below the 16-tile level height
    if ty < 0 or ty >= 32 then
        return false
    end
    
    local sprite = mget(tx, ty)
    return fget(sprite, flag)
end

function lvl:get_spr(x, y)
    local tx = flr(x / 8)
    local ty = flr(y / 8)
    
    -- if in the second 128-tile screen, shift left 128 tiles and down 16 rows
    if tx >= 128 then
        tx -= 128
        ty += 16
    end
    
    -- prevent reading sprite memory if player goes below the 16-tile level height
    if ty < 0 or ty >= 32 then
        return false
    end
    
    return mget(tx, ty)
end

function lvl:draw()
    -- screen 1 (editor rows 0-15)
    map(0, 0, 0, 0, 128, 16)
    -- screen 2 (editor rows 16-31) drawn 1024px to the right
    map(0, 16, 1024, 0, 128, 16)
end

function lvl:init()
    local reset_spr = 207
    local enemy_spr = 164
    
    -- loop through actual map tiles (128 wide, 32 tall)
    for x = 0, 127 do
        for y = 0, 31 do 
            if mget(x, y) == enemy_spr then
                -- clear the 2x2 tile area
                mset(x, y, reset_spr)
                mset(x+1, y, reset_spr)
                mset(x, y+1, reset_spr)
                mset(x+1, y+1, reset_spr)

                -- convert tile coords to pixels (* 8) and apply screen 2 offset
                if y >= 16 then
                    add(flying_enemy, flying_enemy.new(x * 8 + 1024, (y - 16) * 8))
                else
                    add(flying_enemy, flying_enemy.new(x * 8, y * 8))
                end
            end
        end
    end
end