standing_enemy = {}
standing_enemy.__index = standing_enemy

function standing_enemy.new(x, y, fire_cooldown_time, fire_speed, hp)
    local self = setmetatable({}, standing_enemy)
    self.x = x
    self.y = y
    self.fire_speed = fire_speed or 1.5
    self.fire_cooldown = 100
    self.fire_cooldown_time = fire_cooldown_time or 100
    self.on_screen = false
    self.hp = hp or 10
    self.damage = 1
    return self
end

function standing_enemy:update()
    if (self.x >= cam.x and self.x <= cam.x + 128) 
        and (self.y >= cam.y and self.y <= cam.y + 128) then
        self.on_screen = true
        if self.fire_cooldown == 0  and abs(flr(player.x - self.x)) < 84 then
            add(projectile, projectile.new(self.x - 5, self.y + 5, 0, true, self.fire_speed, 8, 5, 1, false, false, false, false, self.damage))
            sfx(63)
            self.fire_cooldown = self.fire_cooldown_time
        end
    else
        self.on_screen = false
    end

    if self.fire_cooldown > 0 then
        self.fire_cooldown -= 1
    end
end

function standing_enemy:draw()
    spr(166, self.x, self.y, 2, 1)
    spr(183, self.x+8, self.y+8, 1, 1)
    spr(183, self.x+8, self.y+16, 1, 1)
end

function standing_enemy:explode()
    add(explosion, explosion.new(self.x - 4, self.y - 8, "large"))
    sfx(62)
end

function standing_enemy:hit()
    spark_burst(self, 24)
    sfx(58)
end

function standing_enemy_draw_all()
    for e in all(standing_enemy) do
        e:draw()
    end
end

function standing_enemy_update_all()
    for e in all(standing_enemy) do
        e:update()
    end
end