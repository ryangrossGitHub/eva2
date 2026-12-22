player = {}
player.__index = player

circle = {
    x = 97,
    y = 64,
}

function player.new(x, y)
    local self = setmetatable({}, player)
    self.x = x
    self.y = y
    self.animation_type = "running"
    self.running_animation_legs = {32, 34, 36}
    self.running_animation_legs_frame = 1
    self.running_animation_torso = {0, 0, 2, 4, 4, 2}
    self.running_animation_torso_frame = 1
    self.animation_speed = 0.1
    return self
end

function player:draw()
    if self.animation_type == "running" then
        if self.running_animation_legs_frame > #self.running_animation_legs + 1  then
            self.running_animation_legs_frame = 1
        end
        spr(self.running_animation_legs[flr(self.running_animation_legs_frame)], self.x, self.y + 16, 2, 2)


        if self.running_animation_torso_frame > #self.running_animation_torso + 1  then
            self.running_animation_torso_frame = 1
        end
        spr(self.running_animation_torso[flr(self.running_animation_torso_frame)], self.x + 2, self.y, 2, 2)
        
    end
end

function player:update()
    self.running_animation_legs_frame = self.running_animation_legs_frame + self.animation_speed
    self.running_animation_torso_frame = self.running_animation_torso_frame + self.animation_speed
end

function _init()
    palt(10, true) 
	palt(0, false)
    player = player.new(20, 78)
end

function _update60()
    player:update()
    circle.x = circle.x - 1.5

    if circle.x < 0 then
        circle.x = 97
    end
end

function _draw()
    cls()
    map(0, 0)

    player:draw()
    circfill(circle.x, circle.y, 2, 8)
    spr(128, 97, 50, 4, 4)
end