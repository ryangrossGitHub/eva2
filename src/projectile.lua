projectile = {}
projectile.__index = projectile

function projectile.new(x, y, angle, flip, speed)
    local self = setmetatable({}, projectile)
    self.x = x
    self.y = y
    self.angle = angle
    self.flip = flip
    self.speed = speed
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
        self.y = self.y - y_speed
    end
end

function projectile:draw()
    local len = 5
    if self.angle == 0 then
        line(self.x, self.y, self.x+len, self.y, 11)
    elseif self.angle == 45 then
        if self.flip then
            line(self.x, self.y, self.x-len, self.y-len, 11)
        else
            line(self.x, self.y, self.x+len, self.y-len, 11)
        end
    elseif self.angle == -45 then
        if self.flip then
            line(self.x, self.y, self.x-len, self.y+len, 11)
        else
            line(self.x, self.y, self.x+len, self.y+len, 11)
        end
    elseif self.angle == 90 then
        line(self.x, self.y, self.x, self.y-len, 11)
    end
end