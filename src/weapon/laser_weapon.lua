laser_weapon = {}
laser_weapon.__index = laser_weapon

function laser_weapon.new()
    local self = setmetatable({}, laser_weapon)
    self.fire_cooldown = 0
    self.fire_cooldown_time = 5
    self.damage = 1
    return self
end

function laser_weapon:update()
    if self.fire_cooldown > 0 then
        self.fire_cooldown = self.fire_cooldown - 1
    end
end

function laser_weapon:fire(x, y, torso_action, flip)
    if self.fire_cooldown > 0 then
        return
    end

    self.fire_cooldown = self.fire_cooldown_time

    local angle = 0
    local offset_x = 17
    local offset_y = 8
    local proj_offset_x = {0, 0, 0}
    local proj_offset_y = {-4, 0, 4}
    if torso_action == "fire_0" then
        if flip then offset_x = -6 end
    elseif torso_action== "prone" then
        offset_y = 23
        offset_x = 31
        if flip then offset_x = -4 end
    elseif torso_action== "jump" then
        if flip then offset_x = -6 end
    elseif torso_action== "fire_45" then
        angle = 45
        offset_y = 0
        offset_x = 17
        proj_offset_x = {-4, 0, 4}
        proj_offset_y = {-4, 0, 4}
        if flip then 
            offset_x = -1 
            proj_offset_x = {4, 0, -4}
            proj_offset_y = {-4, 0, 4}
        end
    elseif torso_action== "fire_n45" then
        angle = -45
        offset_y = 15
        offset_x = 17
        proj_offset_x = {4, 0, -4}
        proj_offset_y = {-4, 0, 4}
        if flip then 
            offset_x = -2 
            proj_offset_x = {4, 0, -4}
            proj_offset_y = {4, 0, -4}
        end
    elseif torso_action== "fire_90" then
        angle = 90
        offset_y = -1
        offset_x = 10
        proj_offset_x = {4, 0, -4}
        proj_offset_y = {0, 0, 0}
        if flip then offset_x = 5 end

        flip = false
    end

    add(projectile, projectile.new(x + offset_x + proj_offset_x[1], y + offset_y + proj_offset_y[1], angle, flip, 3, 11, 5, 1, false, false, false, false, self.damage))
    add(projectile, projectile.new(x + offset_x + proj_offset_x[2], y + offset_y + proj_offset_y[2], angle, flip, 3, 11, 5, 1, false, false, false, false, self.damage))
    add(projectile, projectile.new(x + offset_x + proj_offset_x[3], y + offset_y + proj_offset_y[3], angle, flip, 3, 11, 5, 1, false, false, false, false, self.damage))
    sfx(63)
end