explosion = {}
explosion.__index = explosion

function explosion.new(x, y)
    local self = setmetatable({}, explosion)
    self.x = x
    self.y = y
    self.timer = 0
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
        spr(132, self.x, self.y, 4, 2)
        spr(132, self.x, self.y + 16, 4, 2, false, true)
    elseif self.timer < 10 then
        spr(136, self.x, self.y, 4, 2)
        spr(136, self.x, self.y + 16, 4, 2, false, true)
    elseif self.timer < 15 then
        circ(self.x + 16, self.y + 16, 14, 5)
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