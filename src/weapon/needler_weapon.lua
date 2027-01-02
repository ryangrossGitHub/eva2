needler_weapon = {}
needler_weapon.__index = needler_weapon

function needler_weapon.new()
    local self = setmetatable({}, needler_weapon)
    self.fire_cooldown = 0
    self.fire_cooldown_time = 5
    self.damage = 2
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

    local spawn_x, spawn_y, angle = projectile_launch_position(x, y, torso_action, flip)
    if torso_action == "fire_90" and flip then
        flip = false
    end
    
    add(projectile, projectile.new(spawn_x, spawn_y, angle, flip, 4, 14, 1, 1, true, true, true, false, self.damage))
    sfx(60)
end