projectile = {}
projectile.__index = projectile

function projectile.new(x, y, angle, flip, speed, color, length, width, seeking, delayed_damage, explosive, gravity, damage)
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
    self.damage = damage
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
    self.blink = true
    self.blink_count = 0
    self.blink_timer = 5
    if gravity == true then
        self.gravity = 0.05
        self.radius = 2
        self.fuse = 90
        self.velocity_x = flip and -speed or speed
        self.velocity_y = 0
        if angle == 45 then
            self.velocity_y = -speed
        elseif angle == -45 then
            self.velocity_y = speed
        elseif angle == 90 then
            self.velocity_x = 0
            self.velocity_y = -speed
        end
    end
    return self
end

function projectile:update()
    if self.well_active then
        self:update_gravity_well()
        return
    end

    if self.gravity_well then
        self:update_gravity_projectile()
        return
    end

    if self.gravity then
        self:update_grenade()
        return
    end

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

function projectile:update_gravity_projectile()
    self.well_distance = self.well_distance or 64
    local step = min(self.speed, self.well_distance)
    local velocity = sqrt(self.velocity_x * self.velocity_x + self.velocity_y * self.velocity_y)
    self.x += self.velocity_x / velocity * step
    self.y += self.velocity_y / velocity * step
    self.well_distance -= step
    if self.well_distance <= 0 then
        self:explode()
    end
end

function projectile:pull_gravity_enemies(enemies, center_y, strength)
    for e in all(enemies) do
        local dx = self.x - (e.x + 8)
        local dy = self.y - (e.y + center_y)
        local distance = dist_euclidean(self.x, self.y, e.x + 8, e.y + center_y)
        if distance <= 48 or self.captured[e] then
            self.captured[e] = true
            if distance > 0 then
                local pull = min(strength, distance) / distance
                e.x += dx * pull
                e.y += dy * pull
            end
        end
    end
end

function projectile:pull_gravity_targets(strength)
    self:pull_gravity_enemies(flying_enemy, 8, strength)
    self:pull_gravity_enemies(standing_enemy, 12, strength)
    self:pull_gravity_enemies(rotating_enemy, 8, strength)
end

function projectile:explode_gravity_enemies(enemies)
    for e in all(enemies) do
        if self.captured[e] then
            e.hp = 0
            del(enemies, e)
            e:explode()
        end
    end
end

function projectile:update_gravity_well()
    self:pull_gravity_targets(2)
    self.well_time -= 1
    if self.well_time <= 0 then
        self:explode_gravity_enemies(flying_enemy)
        self:explode_gravity_enemies(standing_enemy)
        self:explode_gravity_enemies(rotating_enemy)
        self.well_active = false
        self.gravity_well = false
        self:explode()
    end
end

function projectile:update_grenade()
    self.fuse -= 1
    self.velocity_y = min(self.velocity_y + self.gravity, 4)

    local left = cam.x + self.radius
    local right = cam.x + 127 - self.radius
    self.x += self.velocity_x
    if self.x < left then
        self.x = left
        if self.velocity_x < 0 then self.velocity_x = -self.velocity_x end
    elseif self.x > right then
        self.x = right
        if self.velocity_x > 0 then self.velocity_x = -self.velocity_x end
    end

    local top = cam.y + self.radius
    if self.y < top then
        self.y = top
        if self.velocity_y < 0 then self.velocity_y = -self.velocity_y * 0.75 end
    end

    local steps = flr(abs(self.velocity_y)) + 1
    local step = self.velocity_y / steps
    for i = 1, steps do
        local next_y = self.y + step
        if next_y < top then
            self.y = top
            self.velocity_y = -self.velocity_y * 0.75
            break
        elseif step > 0 and
            (lvl:get_flag(self.x - self.radius, next_y + self.radius, 0) or
             lvl:get_flag(self.x + self.radius, next_y + self.radius, 0)) then
            self.velocity_y = -self.velocity_y * 0.75
            break
        end
        self.y = next_y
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
    if self.gravity then
        if self.gravity_well then
           circfill(self.x, self.y, self.radius + 2, 1) 
        end
        circfill(self.x, self.y, self.radius, self.color)

        if self.well_active then
            circ(self.x, self.y, self.radius + self.well_time, self.color)
        end

        if self.blink then
            pset(self.x + 1, self.y - 1, 8)
        end

        if self.blink_count <= self.blink_timer then
            self.blink_count += 1
        else
            self.blink = not self.blink
            self.blink_count = 0
        end

        return
    end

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

            if proj.gravity and not proj.well_active and not proj.removed and proj.fuse <= 0 then
                proj:explode()
            end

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

            if not proj.gravity and not proj.hit and (proj.x < cam.x or proj.x > cam.x + 128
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
    if proj.gravity_well or proj.well_active then return end
    if proj.gravity and proj.removed then return end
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
            local radius = proj.radius or 0
            if proj.x + radius >= e.x + hit_box_x and proj.x - radius < e.x + 16
            and proj.y + radius >= e.y and proj.y - radius < e.y + hit_box_y then
                proj.hit = true
                if proj.delayed_damage then
                    proj.target = e
                    proj.target_type = enemy_type
                    proj.target_offset_x = proj.x - e.x
                    proj.target_offset_y = proj.y - e.y
                end
                if proj.gravity_well then
                    proj:explode()
                else
                    projectile_handle_collision(proj, e, enemy_type)
                    if proj.gravity then proj:explode() end
                end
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
        e.hp -= proj.damage
        if e.hp <= 0 then
            if type == "flying" then
                del(flying_enemy, e)
            elseif type == "standing" then
                del(standing_enemy, e)
            elseif type == "rotating" then
                del(rotating_enemy, e)
            end

            e:explode()
        else
            e:hit()
        end
    end
end

function projectile:explode()
    if not self.explosive then return end

    if self.gravity_well then
        if not self.well_active then
            self.well_active = true
            self.well_time = 20
            self.captured = {}
            self:pull_gravity_targets(0)
        end
        return
    end

    add(explosion, explosion.new(self.x - 8, self.y - 8, "small"))
    sfx(59)
    self.removed = true
end

function projectile_launch_position(x, y, torso_action, flip)
    local angle = 0
    local offset_x = 17
    local offset_y = 8
    if torso_action == "fire_0" then
        if flip then offset_x = -6 end
    elseif torso_action == "prone" then
        offset_y = 23
        offset_x = 31
        if flip then offset_x = -4 end
    elseif torso_action == "jump" then
        if flip then offset_x = -6 end
    elseif torso_action == "fire_45" then
        angle = 45
        offset_y = 0
        offset_x = 17
        if flip then offset_x = -1 end
    elseif torso_action == "fire_n45" then
        angle = -45
        offset_y = 15
        offset_x = 17
        if flip then offset_x = -2 end
    elseif torso_action == "fire_90" then
        angle = 90
        offset_y = -1
        offset_x = 10
        if flip then offset_x = 5 end
    end

    return x + offset_x, y + offset_y, angle
end