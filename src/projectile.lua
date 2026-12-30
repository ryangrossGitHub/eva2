projectile = {}
projectile.__index = projectile

function projectile.new(x, y, angle, flip, speed, color, length, width, seeking, delayed_damage, explosive)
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
    self.delayed_damage = delayed_damage
    self.delayed_damage_time = 0
    self.delayed_damage_timer = 50
    self.hit = false
    self.explosive = explosive
    return self
end

function projectile:update()
    if not self.hit then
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
    else
        self.delayed_damage_time += 1
        if self.target then
            self.x = self.target.x + self.target_offset_x
            self.y = self.target.y + self.target_offset_y
        end
    end

    if self.seeking and not self.hit then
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
        if not proj.removed then
            proj:update()

            if proj.delayed_damage and proj.delayed_damage_time >= proj.delayed_damage_timer then
                proj:explode()
                proj.removed = true
                if proj.target and proj.target.hp > 0 then
                    projectile_handle_collision(proj, proj.target, proj.target_type)
                end
            end

            if proj.seeking then
                proj.closest.dist = 0
            end

            projectile_iterate_enemies("flying", proj)
            projectile_iterate_enemies("standing", proj)
            projectile_iterate_enemies("rotating", proj)

            if not proj.hit and (proj.x < cam.x or proj.x > cam.x + 128
                or proj.y < cam.y or proj.y > cam.y + 128) then
                proj.removed = true
            end
        end
    end

    for i = #projectile, 1, -1 do
        if projectile[i].removed then
            deli(projectile, i)
        end
    end
end

function projectile_iterate_enemies(enemy_type, proj)
    if proj.delayed_damage and proj.hit then return end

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
                proj.hit = true
                if proj.delayed_damage then
                    proj.target = e
                    proj.target_type = enemy_type
                    proj.target_offset_x = proj.x - e.x
                    proj.target_offset_y = proj.y - e.y
                end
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
end

function projectile_handle_collision(proj, e, type)
    if (not proj.delayed_damage)
    or (proj.delayed_damage and proj.delayed_damage_time >= proj.delayed_damage_timer) then
        proj.removed = true
        e.hp -= 1
        if e.hp <= 0 then
            if type == "flying" then
                del(flying_enemy, e)
            elseif type == "standing" then
                del(standing_enemy, e)
            elseif type == "rotating" then
                del(rotating_enemy, e)
            end

            e:explode()
        end
    end
end

function projectile:explode()
    if not self.explosive then return end
    
    add(explosion, explosion.new(self.x, self.y, "small"))
    sfx(59)
    self.removed = true
end