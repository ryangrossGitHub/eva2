flying_enemy = {}
flying_enemy.__index = flying_enemy

function flying_enemy.new(x, y, fire_cooldown_time, fire_speed, hp)
    local self = setmetatable({}, flying_enemy)
    self.x = x
    self.y = y
    self.speed = 0.2
    self.fire_speed = fire_speed or 1.5
    self.fire_cooldown = 100
    self.fire_cooldown_time = fire_cooldown_time or 100
    self.on_screen = false
    self.hp = hp or 5
    self.damage = 1
    return self
end

function flying_enemy:update()
    if (self.x >= cam.x and self.x <= cam.x + 128) 
        and (self.y >= cam.y and self.y <= cam.y + 128) then
        self.on_screen = true
        
        self:seek_player()
        if self.fire_cooldown == 0  and abs(flr(player.x - self.x)) < 64 then
            add(projectile, projectile.new(self.x - 5, self.y + 10, 0, true, self.fire_speed, 8, 5, 1, false, false, false, false, self.damage))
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

function flying_enemy:seek_player()
    local dx = player.x + 32 - self.x
    local dy = player.y - self.y

    self.x += mid(-self.speed, dx, self.speed)
    self.y += mid(-self.speed, dy, self.speed)
end

function flying_enemy:draw()
    spr(164, self.x, self.y, 2, 2)
end

function flying_enemy:explode()
    add(explosion, explosion.new(self.x - 4, self.y - 8, "large"))
    sfx(62)
end

function flying_enemy:hit()
    spark_burst(self, 16)
    sfx(58)
end

function flying_enemy_draw_all()
    for e in all(flying_enemy) do
        e:draw()
    end
end

function flying_enemy_update_all()
    for e in all(flying_enemy) do
        e:update()
    end
end