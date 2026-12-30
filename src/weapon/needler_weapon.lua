needler_weapon = {}
needler_weapon.__index = needler_weapon

function needler_weapon.new()
    local self = setmetatable({}, needler_weapon)
    self.fire_cooldown = 0
    self.fire_cooldown_time = 5
    return self
end

function needler_weapon:update()
    if self.fire_cooldown > 0 then
        self.fire_cooldown = self.fire_cooldown - 1
    end
end

function needler_weapon:fire(x, y, torso_action, flip)
    if self.fire_cooldown > 0 then
        return
    end

    self.fire_cooldown = self.fire_cooldown_time

    local angle = 0
    local offset_x = 17
    local offset_y = 8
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
        if flip then 
            offset_x = -1 
        end
    elseif torso_action== "fire_n45" then
        angle = -45
        offset_y = 15
        offset_x = 17
        if flip then 
            offset_x = -2 
        end
    elseif torso_action== "fire_90" then
        angle = 90
        offset_y = -1
        offset_x = 10
        if flip then offset_x = 5 end
    end

    add(projectile, projectile.new(x + offset_x, y + offset_y, angle, flip, 4, 14, 1, 1, true, true, true))
    sfx(60)
end