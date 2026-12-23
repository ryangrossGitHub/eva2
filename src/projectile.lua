projectile = {}
projectile.__index = projectile

function projectile.new(x, y, angle, flip)
    local self = setmetatable({}, projectile)
    self.x = x
    self.y = y
    self.angle = angle
    self.flip = flip
    return self
end

function projectile:update()
    local x_speed = 2
    local y_speed = 2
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
    circfill(self.x, self.y, 1, 8)
end