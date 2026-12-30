explosion = {}
explosion.__index = explosion

function explosion.new(x, y, size)
    local self = setmetatable({}, explosion)
    self.x = x
    self.y = y
    self.timer = 0
    self.size = size
    return self
end

function explosion:update()
    self.timer += 1

    if self.timer > 15 then
        del(explosion, self)
    end
end

function explosion:draw()
    if self.timer < 5 then
        if self.size == "large" then
            spr(132, self.x, self.y, 4, 2)
            spr(132, self.x, self.y + 16, 4, 2, false, true)
        elseif self.size == "small" then
            spr(168, self.x, self.y, 2, 1)
            spr(168, self.x, self.y + 8, 2, 1, false, true)
        end
    elseif self.timer < 10 then
        if self.size == "large" then
            spr(136, self.x, self.y, 4, 2)
            spr(136, self.x, self.y + 16, 4, 2, false, true)
        elseif self.size == "small" then
            spr(184, self.x, self.y, 2, 1)
            spr(184, self.x, self.y + 8, 2, 1, false, true)
        end
    elseif self.timer < 15 then
        if self.size == "large" then
            circ(self.x + 16, self.y + 16, 14, 5)
        elseif self.size == "small" then
            circ(self.x + 8, self.y + 8, 7, 5)
        end
    end
end

function explosion_update_all()
    for e in all(explosion) do
        e:update()
    end
end

function explosion_draw_all()
    for e in all(explosion) do
        e:draw()
    end
end