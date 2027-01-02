grenade_weapon = {}
grenade_weapon.__index = grenade_weapon

function grenade_weapon.new()
    local self = setmetatable({}, grenade_weapon)
    self.fire_cooldown = 0
    self.fire_cooldown_time = 20
    self.damage = 10
    return self
end

function grenade_weapon:update()
    if self.fire_cooldown > 0 then
        self.fire_cooldown -= 1
    end
end

function grenade_weapon:fire(x, y, torso_action, flip)
    if self.fire_cooldown > 0 then
        return
    end

    self.fire_cooldown = self.fire_cooldown_time
    local spawn_x, spawn_y, angle = projectile_launch_position(x, y, torso_action, flip)
    local color = self.gravity_well and 12 or 7
    local proj = projectile.new(spawn_x, spawn_y, angle, flip, 3, color, 0, 0, false, false, true, true, self.damage)
    proj.gravity_well = self.gravity_well
    add(projectile, proj)
    sfx(61)
end
