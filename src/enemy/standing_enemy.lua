standing_enemy = {}
standing_enemy.__index = standing_enemy

function standing_enemy.new(x, y)
    local self = setmetatable({}, standing_enemy)
    self.x = x
    self.y = y
    self.fire_speed = 1.5
    self.fire_cooldown = 100
    self.fire_cooldown_time = 100
    self.hp = 1
    return self
end

function standing_enemy:update()
    if (self.x >= cam.x and self.x <= cam.x + 128) 
        and (self.y >= cam.y and self.y <= cam.y + 128) then
        
        if self.fire_cooldown == 0  and abs(flr(player.x - self.x)) < 84 then
            add(projectile, projectile.new(self.x - 5, self.y + 5, 0, true, self.fire_speed, 8, 5, 1))
            sfx(63)
            self.fire_cooldown = self.fire_cooldown_time
        end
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