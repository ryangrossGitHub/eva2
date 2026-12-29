player = {}
player.__index = player

function player.new(x, y)
    local self = setmetatable({}, player)
    self.x = x
    self.y = y
    self.velocity = 0
    self.max_velocity = 4
    self.gravity = 0.25
    self.jump_force = -5
    self.jump_start = false
    self.grounded = false
    self.flip = false
    self.legs_action = "idle"
    self.torso_action = "idle"
    self.run_animation_legs = {32, 34, 36}
    self.run_animation_torso = {0, 0, 2, 4, 4, 2}
    self.jump_animation = {6, 8}
    self.legs_idle = 32
    self.fire_0 = 12
    self.fire_45 = 44
    self.fire_n45 = 46
    self.fire_90 = 10
    self.prone = 38
    self.run_animation_legs_frame = 1
    self.run_animation_torso_frame = 1
    self.jump_animation_frame = 1
    self.jump_animation_flip = false
    self.animation_speed = 0.1
    self.animation_speed_jump = 0.2
    self.fire_cooldown = 0
    self.fire_cooldown_time = 5
    self.jump_cooldown = 0
    self.jump_cooldown_time = 2
    self.move_delay = 0
    self.move_dir = nil
    self.move_delay_time = 3
    return self
end

function player:move(dir)
    if self.move_dir != dir then
        self.move_dir = dir
        self.move_delay = self.move_delay_time
    else
        if self.move_delay > 0 then
            self.move_delay -= 1
        else
            if self.move_dir == "left" then
                self.x -= 1
            elseif self.move_dir == "right" then
                self.x += 1
            end
        end
    end
end

function player:fire()
    if self.fire_cooldown > 0 then
        return
    end

    self.fire_cooldown = self.fire_cooldown_time

    local angle = 0
    local offset_x = 17
    local offset_y = 8
    local proj_offset_x = {0, 0, 0}
    local proj_offset_y = {-4, 0, 4}
    if self.torso_action == "fire_0" then
        if self.flip then offset_x = -6 end
    elseif self.torso_action == "prone" then
        offset_y = 23
        offset_x = 31
        if self.flip then offset_x = -4 end
    elseif self.torso_action == "jump" then
        if self.flip then offset_x = -6 end
    elseif self.torso_action == "fire_45" then
        angle = 45
        offset_y = 0
        offset_x = 17
        proj_offset_x = {-4, 0, 4}
        proj_offset_y = {-4, 0, 4}
        if self.flip then 
            offset_x = -1 
            proj_offset_x = {4, 0, -4}
            proj_offset_y = {-4, 0, 4}
        end
    elseif self.torso_action == "fire_n45" then
        angle = -45
        offset_y = 15
        offset_x = 17
        proj_offset_x = {4, 0, -4}
        proj_offset_y = {-4, 0, 4}
        if self.flip then 
            offset_x = -2 
            proj_offset_x = {4, 0, -4}
            proj_offset_y = {4, 0, -4}
        end
    elseif self.torso_action == "fire_90" then
        angle = 90
        offset_y = -1
        offset_x = 10
        proj_offset_x = {4, 0, -4}
        proj_offset_y = {0, 0, 0}
        if self.flip then offset_x = 5 end
    end

    add(projectile, projectile.new(self.x + offset_x + proj_offset_x[1], self.y + offset_y + proj_offset_y[1], angle, self.flip, 3, 11, 5, 1))
    add(projectile, projectile.new(self.x + offset_x + proj_offset_x[2], self.y + offset_y + proj_offset_y[2], angle, self.flip, 3, 11, 5, 1))
    add(projectile, projectile.new(self.x + offset_x + proj_offset_x[3], self.y + offset_y + proj_offset_y[3], angle, self.flip, 3, 11, 5, 1))
    sfx(63)
end

function player:look_side()
    self.torso_action = "fire_0"
end

function player:look_up()
    self.torso_action = "fire_90"
end

function player:look_up_45()
    self.torso_action = "fire_45"
end

function player:look_down_45()
    self.torso_action = "fire_n45"
end

function player:jump()
    if not self.grounded then
        return
    end

    if self.jump_cooldown > 0 then
        return
    end

    self.torso_action = "jump"
    self.legs_action = "jump"

    self.velocity = self.jump_force
    self.jump_start = true
    self.grounded = false
end

function player:pronee()
    self.torso_action = "prone"
    self.legs_action = "prone"
    self.move_delay = self.move_delay_time
end

function player:drop()
    if self.y > 80 then return end

    self.velocity = 2
    self.jump_start = true
    self.grounded = false
end

function player:set_flip(flip)
    self.flip = flip
end

function player:set_legs_run(run)
    if run then
        self.legs_action = "run"
    else
        self.legs_action = "idle"
        self.move_delay = self.move_delay_time
    end
end

function player:set_torso_run(run)
    if run then
        self.torso_action = "run"
    else
        self.torso_action = "idle"
    end
end

function player:draw()
    if self.legs_action == "run" or self.legs_action == "idle" then
        self:draw_legs_run()
    end

    if self.torso_action == "run" or self.torso_action == "idle" then
        self:draw_torso_run()
    elseif self.torso_action == "jump" then
        self:draw_jump()
    elseif self.torso_action == "prone" then
        self:draw_prone()
    elseif self.torso_action == "fire_0" then
        self:draw_torso_fire_0()
    elseif self.torso_action == "fire_45" then
        self:draw_torso_fire_45()
    elseif self.torso_action == "fire_n45" then
        self:draw_torso_fire_n45()
    elseif self.torso_action == "fire_90" then
        self:draw_torso_fire_90()
    end
end

function player:draw_torso_run()
    if self.run_animation_torso_frame > #self.run_animation_torso + 1  then
        self.run_animation_torso_frame = 1
    end

    local offset = 3

    if self.flip then
        offset = -3
    end
    spr(self.run_animation_torso[flr(self.run_animation_torso_frame)], self.x + offset, self.y, 2, 2, self.flip, false)
end

function player:draw_legs_run()
    if self.run_animation_legs_frame > #self.run_animation_legs + 1  then
        self.run_animation_legs_frame = 1
    end
    spr(self.run_animation_legs[flr(self.run_animation_legs_frame)], self.x, self.y + 16, 2, 2, self.flip, false)
end

function player:draw_torso_fire_0()
    local offset = 2

    if self.flip then
        offset = -2
    end
    spr(self.fire_0, self.x + offset, self.y, 2, 2, self.flip, false)
end

function player:draw_torso_fire_45()
    local offset = 2

    if self.flip then
        offset = -2
    end
    spr(self.fire_45, self.x + offset, self.y, 2, 2, self.flip, false)
end

function player:draw_torso_fire_n45()
    local offset = 2

    if self.flip then
        offset = -2
    end
    spr(self.fire_n45, self.x + offset, self.y, 2, 2, self.flip, false)
end

function player:draw_torso_fire_90()
    local offset = 2

    if self.flip then
        offset = -2
    end
    spr(self.fire_90, self.x + offset, self.y, 2, 2, self.flip, false)
end

function player:draw_jump()
    if self.jump_animation_frame > #self.jump_animation + 1  then
        self.jump_animation_frame = 1
        self.jump_animation_flip = not self.jump_animation_flip
    end

    local flip_y = self.jump_animation_flip
    if self.flip then
        flip_y = not flip_y
    end
    spr(self.jump_animation[flr(self.jump_animation_frame)], self.x, self.y + 14, 2, 2, self.jump_animation_flip, flip_y)
end

function player:draw_prone()
    spr(self.prone, self.x, self.y + 16, 4, 2, self.flip, false)
end

function player:update()
    if self.fire_cooldown > 0 then
        self.fire_cooldown = self.fire_cooldown - 1
    end

    if self.legs_action == "run" then
        self.run_animation_legs_frame = self.run_animation_legs_frame + self.animation_speed
    elseif self.legs_action == "idle" then
        if self.run_animation_legs_frame != 1 and self.run_animation_legs_frame < #self.run_animation_legs + 1 then
            self.run_animation_legs_frame = self.run_animation_legs_frame + self.animation_speed
        end
    end

    if self.torso_action == "run" then
        self.run_animation_torso_frame = self.run_animation_torso_frame + self.animation_speed
    elseif self.torso_action == "idle" then
        if self.run_animation_torso_frame != 1 and self.run_animation_torso_frame < #self.run_animation_torso + 1 then
            self.run_animation_torso_frame = self.run_animation_torso_frame + self.animation_speed
        end
    elseif self.torso_action == "jump" then
        self.jump_animation_frame = self.jump_animation_frame + self.animation_speed_jump
    end

    self:update_fall()

    if self.y > cam.y + 128 then self.y = cam.y end
    if self.x < cam.x then self.x = cam.x end
    if self.x > cam.x + 128 - 16 then self.x = cam.x + 128 - 16 end
end

function player:update_fall()
    if not self.jump_start and 
        self.velocity >= 0 and -- falling down
        (lvl:get_flag(self.x + 4, self.y + 28, 0) or lvl:get_flag(self.x + 12, self.y + 28, 0)) then 
        
        self.velocity = 0
        self.grounded = true
        self.jump_cooldown -= 1
        return
    end

    if self.jump_start then
        self.jump_cooldown = self.jump_cooldown_time
        self.jump_start = false
    end

    self.velocity = self.velocity + self.gravity

    if self.velocity > self.max_velocity then
        self.velocity = self.max_velocity
    end

    self.y = self.y + self.velocity
end