rotating_enemy = {}
rotating_enemy.__index = rotating_enemy
rotation_angles = {0, 45, -45, 90}

function rotating_enemy.new(x, y, fire_cooldown_time, fire_speed, hp)
    local self = setmetatable({}, rotating_enemy)
    self.x = x
    self.y = y
    self.angle = rnd(rotation_angles)
    self.flip = rnd({true, false})
    self.rotation_cooldown = 0
    self.rotation_cooldown_time = 20
    self.fire_speed = fire_speed or 1
    self.fire_cooldown = 100
    self.fire_cooldown_time = fire_cooldown_time or 200
    self.on_screen = false
    self.hp = hp or 20
    self.damage = 3
    return self
end

function rotating_enemy:update()
    if (self.x >= cam.x and self.x <= cam.x + 128) 
        and (self.y >= cam.y and self.y <= cam.y + 128) then
        self.on_screen = true
        self:seek_player()
        if self.fire_cooldown == 0 and abs(flr(player.x - self.x)) < 94 then
            local x = 0
            local y = 0
            if self.angle == 0 then
                if self.flip then
                    x = self.x - 10
                    y = self.y + 6
                else
                    x = self.x + 22
                    y = self.y + 6
                end
            elseif self.angle == 90 then
                if self.flip then
                    x = self.x + 6
                    y = self.y + 22
                else
                    x = self.x + 6
                    y = self.y - 6
                end
            elseif self.angle == -45 then
                if self.flip then
                    x = self.x - 6
                    y = self.y + 18
                else
                    x = self.x + 20
                    y = self.y + 16
                end
            elseif self.angle == 45 then
                if self.flip then
                    x = self.x - 5
                    y = self.y - 1
                else
                    x = self.x + 20
                    y = self.y + 1
                end
            end

            add(projectile, projectile.new(x, y, self.angle, self.flip, self.fire_speed, 8, 10, 3, false, false, false, false, self.damage))
            sfx(61)
            self.fire_cooldown = self.fire_cooldown_time
        end
    else
        self.on_screen = false
    end

    if self.fire_cooldown > 0 then
        self.fire_cooldown -= 1
    end
end

function rotating_enemy:seek_player()
    if self.rotation_cooldown > 0 then
        self.rotation_cooldown -= 1
        return
    end

    local dx = player.x - self.x
    local dy = player.y + 8 - self.y

    if dx == 0 and dy == 0 then
        return
    end

    -- Reuse dy for the target direction and dx for the current direction.
    dy = flr(atan2(dx, dy) * 8 + 0.5) % 8 + 1
    if self.angle == rotation_angles[1] then
        dx = self.flip and 5 or 1
    elseif self.angle == rotation_angles[2] then
        dx = self.flip and 4 or 2
    elseif self.angle == rotation_angles[3] then
        dx = self.flip and 6 or 8
    else
        dx = self.flip and 7 or 3
    end

    dy = (dy - dx) % 8
    if dy == 0 then
        return
    elseif dy <= 4 then
        dx = dx % 8 + 1
    else
        dx = (dx + 6) % 8 + 1
    end

    if dx == 1 or dx == 5 then
        self.angle = rotation_angles[1]
    elseif dx == 2 or dx == 4 then
        self.angle = rotation_angles[2]
    elseif dx == 3 or dx == 7 then
        self.angle = rotation_angles[4]
    else
        self.angle = rotation_angles[3]
    end
    self.flip = dx >= 4 and dx <= 7
    self.rotation_cooldown = self.rotation_cooldown_time
end

function rotating_enemy:draw()
    if self.angle == 0 then
        if self.flip then
            spr(128, self.x, self.y, 2, 2)
            spr(162, self.x-8, self.y+4, 1, 1)
        else
            spr(128, self.x, self.y, 2, 2, true, false)
            spr(162, self.x+16, self.y+4, 1, 1, true, false)
        end
    elseif self.angle == 90 then
        if self.flip then
            spr(130, self.x, self.y, 2, 2, false, true)
            spr(163, self.x+4, self.y+16, 1, 1, false, true)
        else
            spr(130, self.x, self.y, 2, 2)
            spr(163, self.x+4, self.y-8, 1, 1)
        end
    elseif self.angle == -45 then
        if self.flip then
            spr(160, self.x, self.y, 2, 2)
            spr(178, self.x-8, self.y+11, 1, 1)
        else
            spr(160, self.x, self.y, 2, 2, true, false)
            spr(178, self.x+16, self.y+11, 1, 1, true, false)
        end
    elseif self.angle == 45 then
        if self.flip then
            spr(160, self.x, self.y, 2, 2, false, true)
            spr(178, self.x-8, self.y - 3, 1, 1, false, true)
        else
            spr(160, self.x, self.y, 2, 2, true, true)
            spr(178, self.x+16, self.y-3, 1, 1, true, true)
        end
    end
end

function rotating_enemy:explode()
    add(explosion, explosion.new(self.x - 8, self.y - 12, "large"))
    sfx(62)
end

function rotating_enemy:hit()
    spark_burst(self, type == "standing" and 24 or 16)
    sfx(58)
end

function rotating_enemy_draw_all()
    for e in all(rotating_enemy) do
        e:draw()
    end
end

function rotating_enemy_update_all()
    for e in all(rotating_enemy) do
        e:update()
    end
end