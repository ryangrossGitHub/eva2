gravity_weapon = {}
gravity_weapon.__index = gravity_weapon
gravity_weapon.update = grenade_weapon.update
gravity_weapon.fire = grenade_weapon.fire

function gravity_weapon.new()
    local self = setmetatable(grenade_weapon.new(), gravity_weapon)
    self.gravity_well = true
    self.fire_cooldown_time = 60
    self.damage = 10
    return self
end
