lvl = {}
lvl.__index = lvl

function lvl.new(fire_cooldown_time, fire_speed, hp)
    local self = setmetatable({}, lvl)
    self.fire_cooldown_time = fire_cooldown_time
    self.fire_speed = fire_speed
    self.hp = hp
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
    local flying_enemy_spr = 164
    local standing_enemy_spr = 166
    local rotating_enemy_spr = 128

    -- loop through actual map tiles (128 wide, 32 tall)
    for x = 0, 127 do
        for y = 0, 31 do 
            if mget(x, y) == flying_enemy_spr then
                lvl:add_enemy_from_map(x, y, reset_spr, 2, 2, "flying")
            elseif mget(x, y) == standing_enemy_spr then
                lvl:add_enemy_from_map(x, y, reset_spr, 2, 3, "standing")
            elseif mget(x, y) == rotating_enemy_spr then
                lvl:add_enemy_from_map(x, y, reset_spr, 2, 2, "rotating")
            end
        end
    end
end

function lvl:add_enemy_from_map(x, y, reset_spr, reset_w, reset_h, type)
    for i=0, reset_h-1 do
        for j=0, reset_w-1 do
            mset(x+j, y+i, reset_spr)
        end
    end

    -- convert tile coords to pixels (* 8) and apply screen 2 offset
    local px = x * 8
    local py = y * 8
    if y >= 16 then
        px += 1024
        py -= 16 * 8
    end

    if type == "flying" then
        add(flying_enemy, flying_enemy.new(px, py))
    elseif type == "standing" then
        add(standing_enemy, standing_enemy.new(px, py))
    elseif type == "rotating" then
        add(rotating_enemy, rotating_enemy.new(px, py, self.fire_cooldown_time, self.fire_speed, self.hp))
    end

end