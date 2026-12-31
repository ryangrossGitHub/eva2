boss = {}
boss.__index = boss

function boss.new()
    local self = setmetatable({}, boss)
    return self
end

function boss:update()
    -- update boss logic here
end

function boss:draw()
    local x = cam.x
    local y = cam.y

    -- head
    ovalfill(x+22, y+48, x+36, y+74, 3)
    ovalfill(x+92, y+48, x+106, y+74, 3)
    ovalfill(x+25, y+21, x+103, y+105, 3)
    ovalfill(x+28, y+24, x+100, y+102, 11)
    ovalfill(x+33, y+29, x+95, y+56, 11)

    -- hair
    line(x+60, y+27, x+62, y+10, 3)

    -- face
    ovalfill(x+37, y+49, x+57, y+64, 3)
    ovalfill(x+71, y+49, x+91, y+64, 3)
    ovalfill(x+39, y+51, x+55, y+62, 10)
    ovalfill(x+73, y+51, x+89, y+62, 10)
    circfill(x+49, y+57, 3, 1)
    circfill(x+79, y+57, 3, 1)
    line(x+36, y+44, x+57, y+51, 3)
    line(x+36, y+45, x+57, y+52, 3)
    line(x+71, y+51, x+92, y+44, 3)
    line(x+71, y+52, x+92, y+45, 3)

    ovalfill(x+59, y+63, x+69, y+71, 3)
    circfill(x+62, y+65, 1, 11)
    line(x+44, y+86, x+52, y+79, 3)
    line(x+52, y+79, x+76, y+79, 3)
    line(x+76, y+79, x+84, y+86, 3)
    line(x+45, y+87, x+53, y+80, 3)
    line(x+53, y+80, x+75, y+80, 3)
    line(x+75, y+80, x+83, y+87, 3)
    pset(x+41, y+72, 10)
    pset(x+45, y+74, 10)
    pset(x+83, y+74, 10)
    pset(x+87, y+72, 10)
end