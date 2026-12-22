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
    elseif btn(2) and btn(0) then
        player.x = player.x - 1
        player:look_up_45()
        player:set_flip(true)
        player:set_legs_run(true)
    elseif btn(2) and btn(1) then
        player.x = player.x + 1
        player:look_up_45()
        player:set_flip(false)
        player:set_legs_run(true)
    elseif btn(2) then
        player:look_up()
        player:set_legs_run(false)
    elseif btn(3) and btn(0) then
        player.x = player.x - 1
        player:look_down_45()
        player:set_flip(true)
        player:set_legs_run(true)
    elseif btn(3) and btn(1) then
        player.x = player.x + 1
        player:look_down_45()
        player:set_flip(false)
        player:set_legs_run(true)
    elseif btn(3) then
        player:pronee()
    elseif btn(4) and btn(0) then
        player.x = player.x - 1
        player:look_side()
        player:set_flip(true)
        player:set_legs_run(true)
    elseif btn(4) and btn(1) then
        player.x = player.x + 1
        player:look_side()
        player:set_flip(false)
        player:set_legs_run(true)
    elseif btn(4) then
        player:look_side()
        player:set_legs_run(false)
    elseif btn(0) then
        player.x = player.x - 1
        player:set_legs_run(true)
        player:set_torso_run(true)
        player:set_flip(true)
    elseif btn(1) then
        player.x = player.x + 1
        player:set_legs_run(true)
        player:set_torso_run(true)
        player:set_flip(false)
    else
        player:set_legs_run(false)
        player:set_torso_run(false)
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