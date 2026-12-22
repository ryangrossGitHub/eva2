circle = {
    x = 97,
    y = 64,
}

function _init()
    palt(10, true) 
	palt(0, false)
    player = player.new(20, 78)
end

function _update60()
    
    if btn(5) and btn(0) then
        player.x = player.x - 1
        player:jump()
        player:set_flip(true)
    elseif btn(5) and btn(1) then
        player.x = player.x + 1
        player:jump()
        player:set_flip(false)
    elseif btn(5) then
        player:jump()
    elseif btn(0) then
        player.x = player.x - 1
        player:set_run(true)
        player:set_flip(true)
    elseif btn(1) then
        player.x = player.x + 1
        player:set_run(true)
        player:set_flip(false)
    elseif btn(3) then
        player:pronee()
    elseif btn(3) and btn(0) then
        player:pronee()
        player:set_flip(true)
    elseif btn(3) and btn(1) then
        player:pronee()
        player:set_flip(false)
    else
        player:set_run(false)
    end

    player:update()
    circle.x = circle.x - 1.5

    if circle.x < 0 then
        circle.x = 97
    end
end

function _draw()
    cls()
    map(0, 0)

    player:draw()
    circfill(circle.x, circle.y, 2, 8)
    spr(128, 97, 50, 4, 4)
end