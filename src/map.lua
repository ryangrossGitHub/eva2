function get_flag(x, y, flag)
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

function draw_map()
    -- screen 1 (editor rows 0-15)
    map(0, 0, 0, 0, 128, 16)
    -- screen 2 (editor rows 16-31) drawn 1024px to the right
    map(0, 16, 1024, 0, 128, 16)
end