grinch = {}
grinch.__index = grinch

function grinch.new()
    local self = setmetatable({}, grinch)
    return self
end

function grinch:update()
    -- update boss logic here
end

function grinch:draw()
    local x = cam.x
    local y = cam.y

    self:draw_head(x, y)
    self:draw_hair(x, y)
    self:draw_eyes(x, y)
    self:draw_eyebrows(x, y)
    self:draw_nose(x, y)
    self:draw_angry_mouth(x, y)
end

function grinch:draw_head(x, y)
    ovalfill(x+22, y+48, x+36, y+74, 3)
    ovalfill(x+92, y+48, x+106, y+74, 3)
    ovalfill(x+25, y+21, x+103, y+105, 3)
    ovalfill(x+28, y+24, x+100, y+102, 11)
    ovalfill(x+33, y+29, x+95, y+56, 11)
end

function grinch:draw_hair(x, y)
    line(x+58, y+20, x+55, y+12, 3)
    line(x+60, y+20, x+62, y+5, 3)
    line(x+62, y+5, x+72, y+0, 3)
    line(x+62, y+20, x+64, y+5, 3)
    line(x+64, y+5, x+80, y+0, 3)
    line(x+64, y+20, x+66, y+5, 3)
    line(x+66, y+5, x+90, y+3, 3)
    line(x+66, y+20, x+68, y+5, 3)
    line(x+68, y+5, x+85, y+7, 3)
    line(x+85, y+7, x+87, y+15, 3)
    line(x+68, y+20, x+71, y+10, 3)
    line(x+71, y+10, x+77, y+9, 3)
    line(x+77, y+9, x+81, y+11, 3)
end

function grinch:draw_eyes(x, y)
    ovalfill(x+37, y+49, x+57, y+64, 3)
    ovalfill(x+71, y+49, x+91, y+64, 3)
    ovalfill(x+39, y+51, x+55, y+62, 10)
    ovalfill(x+73, y+51, x+89, y+62, 10)
    circfill(x+49, y+57, 3, 1)
    circfill(x+79, y+57, 3, 1)
end

function grinch:draw_eyebrows(x, y)
    line(x+36, y+44, x+57, y+51, 3)
    line(x+36, y+45, x+57, y+52, 3)
    line(x+71, y+51, x+92, y+44, 3)
    line(x+71, y+52, x+92, y+45, 3)
end

function grinch:draw_nose(x, y)
    ovalfill(x+59, y+63, x+69, y+71, 3)
    circfill(x+62, y+65, 1, 11)
end

function grinch:draw_angry_mouth(x, y)
    line(x+44, y+86, x+52, y+79, 3)
    line(x+52, y+79, x+76, y+79, 3)
    line(x+76, y+79, x+84, y+86, 3)
    line(x+45, y+87, x+53, y+80, 3)
    line(x+53, y+80, x+75, y+80, 3)
    line(x+75, y+80, x+83, y+87, 3)
end