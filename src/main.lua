player = {}
player.__index = player

function player.new(x, y)
    local self = setmetatable({}, player)
    self.x = x
    self.y = y
    self.animation_type = "running"
    self.running_animation_legs = {32, 34, 36}
    self.running_animation_legs_frame = 1
    self.running_animation_torso = {0, 0, 2, 4, 4, 2}
    self.running_animation_torso_frame = 1
    self.animation_speed = 0.05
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
    player = player.new(0, 0)
end

function _update60()
    player:update()
end

function _draw()
    cls()
    player:draw()
end