flying_enemy = {}
flying_enemy.__index = flying_enemy

function flying_enemy.new(x, y)
    local self = setmetatable({}, flying_enemy)
    self.x = x
    self.y = y
    return self
end

function flying_enemy:draw()
    spr(164, self.x, self.y, 2, 2)
end

function flying_enemy_draw_all()
    for e in all(flying_enemy) do
        e:draw()
    end
end