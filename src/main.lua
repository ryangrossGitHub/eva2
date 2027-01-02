cam = {
    x = 0,
    y = 0
}

function _init()
    palt(10, true) 
	palt(0, false)
    weapon = gravity_weapon.new()
    player = player.new(0, 0, weapon)
    lvl = lvl.new()
    lvl:init()
    music(0)
end

function _update60()
    if btn(5) and player.velocity <= 0 then
        if btn(3) and not btn(0) and not btn(1) then
            player:drop()
        else
            player:jump()

            if btn(0) then
                player:move("left")
                player:set_flip(true)
            elseif btn(1) then
                player:move("right")
                player:set_flip(false)
            end
        end
    elseif btn(2) and btn(0) then
        player:move("left")
        player:look_up_45()
        player:set_flip(true)
        player:set_legs_run(true)
    elseif btn(2) and btn(1) then
        player:move("right")
        player:look_up_45()
        player:set_flip(false)
        player:set_legs_run(true)
    elseif btn(2) then
        player:look_up()
        player:set_legs_run(false)
    elseif btn(3) and btn(0) then
        player:move("left")
        player:look_down_45()
        player:set_flip(true)
        player:set_legs_run(true)
    elseif btn(3) and btn(1) then
        player:move("right")
        player:look_down_45()
        player:set_flip(false)
        player:set_legs_run(true)
    elseif btn(3) then
        player:pronee()
    elseif btn(4) and btn(0) then
        player:move("left")
        player:look_side()
        player:set_flip(true)
        player:set_legs_run(true)
    elseif btn(4) and btn(1) then
        player:move("right")
        player:look_side()
        player:set_flip(false)
        player:set_legs_run(true)
    elseif btn(4) then
        player:look_side()
        player:set_legs_run(false)
    elseif btn(0) then
        player:move("left")
        player:set_legs_run(true)
        player:set_torso_run(true)
        player:set_flip(true)
    elseif btn(1) then
        player:move("right")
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
    standing_enemy_update_all()
    rotating_enemy_update_all()
    spark_update_all()
    projectile_update_all()
    explosion_update_all()

    if cam.x < LVL_WIDTH - 128 then cam.x = player.x - 24 end
    if cam.x < 0 then cam.x = 0 end
    if cam.x > LVL_WIDTH - 128 then 
        cam.x = LVL_WIDTH - 128 
    end

    if player.x >= LVL_WIDTH - 16 then
        load("ytf_boss1.p8")
    end
end

function _draw()
    cls()
    lvl:draw()
    camera(cam.x, cam.y)
    flying_enemy_draw_all()
    explosion_draw_all()
    standing_enemy_draw_all()
    rotating_enemy_draw_all()
    player:draw()
    projectile_draw_all()
    spark_draw_all()
end