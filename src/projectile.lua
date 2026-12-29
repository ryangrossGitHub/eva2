projectile = {}
projectile.__index = projectile

function projectile.new(x, y, angle, flip, speed, color, length, width, seeking)
    local self = setmetatable({}, projectile)
    self.x = x
    self.y = y
    self.angle = angle
    self.flip = flip
    self.speed = speed
    self.color = color
    self.length = length
    self.width = width
    self.seeking = seeking
    self.closest = {
        dist = 0,
        x = 0,
        y = 0
    }
    return self
end

function projectile:update()
    local x_speed = self.speed
    local y_speed = self.speed
    if self.flip then
        x_speed = -x_speed
    end

    if self.angle == 0 then
        self.x = self.x + x_speed
    elseif self.angle == 45 then
        self.x = self.x + x_speed
        self.y = self.y - y_speed
    elseif self.angle == -45 then
        self.x = self.x + x_speed
        self.y = self.y + y_speed
    elseif self.angle == 90 then
        if self.flip then
            self.y = self.y + y_speed
        else
            self.y = self.y - y_speed
        end
    end

    if self.seeking then
        self:seek_enemy()
    end
end

function projectile:seek_enemy()
    if self.closest.dist == 0 then return end

    local closeness = 1 - mid(0, self.closest.dist / 96, 1)
    local steer = self.speed * (0.25 + 0.25 * closeness)
    local dx = self.closest.x + 8 - self.x
    local dy = self.closest.y + 8 - self.y

    self.x += mid(-steer, dx, steer)
    self.y += mid(-steer, dy, steer)
end

function projectile:draw()
    for offset = -flr((self.width-1)/2), flr(self.width/2) do
        if self.angle == 0 then
            line(self.x, self.y+offset, self.x+self.length, self.y+offset, self.color)
        elseif self.angle == 45 then
            if self.flip then
                line(self.x, self.y+offset, self.x-self.length, self.y-self.length+offset, self.color)
            else
                line(self.x, self.y+offset, self.x+self.length, self.y-self.length+offset, self.color)
            end
        elseif self.angle == -45 then
            if self.flip then
                line(self.x, self.y+offset, self.x-self.length, self.y+self.length+offset, self.color)
            else
                line(self.x, self.y+offset, self.x+self.length, self.y+self.length+offset, self.color)
            end
        elseif self.angle == 90 then
            if self.flip then
                line(self.x+offset, self.y, self.x+offset, self.y+self.length, self.color)
            else
                line(self.x+offset, self.y, self.x+offset, self.y-self.length, self.color)
            end
        end
    end
end

function projectile_draw_all()
    for p in all(projectile) do
        p:draw()
    end
end

function projectile_update_all()
    for i = #projectile, 1, -1 do
        local proj = projectile[i]
        proj:update()

        if proj.seeking then
            proj.closest.dist = 0
        end

        local hit = projectile_iterate_enemies("flying", proj)
        if not hit then hit = projectile_iterate_enemies("standing", proj) end
        if not hit then hit = projectile_iterate_enemies("rotating", proj) end

        if not hit and (proj.x < cam.x or proj.x > cam.x + 128
            or proj.y < cam.y or proj.y > cam.y + 128) then
            del(projectile, proj)
        end
    end
end

function projectile_iterate_enemies(enemy_type, proj)
    local hit = false
    local enemy_table = flying_enemy
    local hit_box_x = 0
    local hit_box_y = 16

    if enemy_type == "standing" then
        enemy_table = standing_enemy
        hit_box_x = 8
        hit_box_y = 24
    elseif enemy_type == "rotating" then
        enemy_table = rotating_enemy
    end

    for e in all(enemy_table) do
        if e.on_screen then
            if proj.x >= e.x + hit_box_x and proj.x < e.x + 16
            and proj.y >= e.y and proj.y < e.y + hit_box_y then
                hit = true
                projectile_handle_collision(proj, e, enemy_type)
                break
            end

            if proj.seeking then
                local d = dist_euclidean(proj.x, proj.y, e.x, e.y)
                if proj.closest.dist == 0 or d < proj.closest.dist then
                    proj.closest.dist = d
                    proj.closest.x = e.x
                    proj.closest.y = e.y
                end
            end
        end
    end

    return hit
end

function projectile_handle_collision(proj, e, type)
    del(projectile, proj)
    e.hp -= 1
    if e.hp <= 0 then
        if type == "flying" then
            del(flying_enemy, e)
        elseif type == "standing" then
            del(standing_enemy, e)
        elseif type == "rotating" then
            del(rotating_enemy, e)
        end
        add(explosion, explosion.new(e.x - 4, e.y - 8))
        sfx(62)
    end
end