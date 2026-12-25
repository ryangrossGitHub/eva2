cam = {
    x = 0,
    y = 0
}

function _init()
    palt(10, true) 
	palt(0, false)
    player = player.new(0, 0)
    add(flying_enemy, flying_enemy.new(64, 85))
    add(flying_enemy, flying_enemy.new(104, 45))
    add(flying_enemy, flying_enemy.new(230, 62))
    add(flying_enemy, flying_enemy.new(300, 35))
    -- music(0)
end

function _update60()
    if btn(5) and player.velocity <= 0 then
        if btn(3) and not btn(0) and not btn(1) then
            player:drop()
        else
            player:jump()

            if btn(0) then
                player.x = player.x - 1
                player:set_flip(true)
            elseif btn(1) then
                player.x = player.x + 1
                player:set_flip(false)
            end
        end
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

    if btn(4) then
        player:fire()
    end

    if not btn(5) and player.velocity < -1.5 then
        player.velocity *= 0.6 -- cut upward momentum if button is released early
    end

    player:update()
    flying_enemy_update_all()
    projectile_update_all()
    explosion_update_all()

    cam.x = player.x - 24
    if cam.x < 0 then cam.x = 0 end
    if cam.x > LVL_WIDTH - 128 then cam.x = LVL_WIDTH - 128 end
end

function _draw()
    cls()
    draw_map()
    camera(cam.x, cam.y)
    player:draw()
    flying_enemy_draw_all()
    explosion_draw_all()
    projectile_draw_all()
end