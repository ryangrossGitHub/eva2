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

    if self.timer >= 15 then
        del(explosion, self)
        return
    end

    local collateral_size = 16
    if self.size == "small" then
        collateral_size = 8
    end

    self:handle_projectile_collateral(collateral_size)
    self:handle_enemy_collateral(self.x, self.y, flying_enemy, collateral_size)
    self:handle_enemy_collateral(self.x, self.y, standing_enemy, collateral_size)
    self:handle_enemy_collateral(self.x, self.y, rotating_enemy, collateral_size)
end

function explosion:handle_projectile_collateral(collateral_size)
    local radius = collateral_size / 2
    local x = self.x + radius
    local y = self.y + radius
    for p in all(projectile) do
        if not p.removed and dist_euclidean(p.x, p.y, x, y) < radius then
            p:explode()
        end
    end
end

function explosion:handle_enemy_collateral(x, y, table, collateral_size)
    for e in all(table) do
        if e.on_screen then
            if dist_euclidean(e.x, e.y, x, y) < collateral_size then
                e.hp -= 1
                if e.hp <= 0 then
                    del(table, e)
                    e:explode()
                end
            end
        end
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