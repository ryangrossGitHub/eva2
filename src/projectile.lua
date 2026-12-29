projectile = {}
projectile.__index = projectile

function projectile.new(x, y, angle, flip, speed, color, length, width)
    local self = setmetatable({}, projectile)
    self.x = x
    self.y = y
    self.angle = angle
    self.flip = flip
    self.speed = speed
    self.color = color
    self.length = length
    self.width = width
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

        local hit = false
        for e in all(flying_enemy) do
            if proj.x >= e.x and proj.x < e.x + 16
            and proj.y >= e.y and proj.y < e.y + 16 then
                hit = true
                projectile_handle_collision(proj, e, "flying")
                break
            end
        end

        if not hit then
            for e in all(standing_enemy) do
                if proj.x >= e.x + 8 and proj.x < e.x + 16
                and proj.y >= e.y and proj.y < e.y + 24 then
                    hit = true
                    projectile_handle_collision(proj, e, "standing")
                    break
                end
            end
        end

        if not hit then
            for e in all(rotating_enemy) do
                if proj.x >= e.x and proj.x < e.x + 16
                and proj.y >= e.y and proj.y < e.y + 16 then
                    hit = true
                    projectile_handle_collision(proj, e, "rotating")
                    break
                end
            end
        end

        if not hit and (proj.x < cam.x or proj.x > cam.x + 128
            or proj.y < cam.y or proj.y > cam.y + 128) then
            del(projectile, proj)
        end
    end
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