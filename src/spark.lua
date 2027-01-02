spark = {}
spark.__index = spark

function spark.new(x, y, angle)
    local self = setmetatable({}, spark)
    local speed = 0.5 + rnd(1)
    self.dx = cos(angle) * speed
    self.dy = sin(angle) * speed
    self.x = x + cos(angle) * 4
    self.y = y + sin(angle) * 4
    self.timer = 12
    return self
end

function spark:update()
    self.x += self.dx
    self.y += self.dy
    self.timer -= 1
end

function spark:draw()
    local color = self.timer > 6 and 10 or 9
    pset(self.x, self.y, color)
end

function spark_burst(enemy, height)
    for i = 0, 5 do
        add(spark, spark.new(enemy.x + 8, enemy.y + height / 2, i / 6 + rnd(0.1)))
    end
end

function spark_update_all()
    for i = #spark, 1, -1 do
        spark[i]:update()
        if spark[i].timer <= 0 then
            deli(spark, i)
        end
    end
end

function spark_draw_all()
    for s in all(spark) do
        s:draw()
    end
end
