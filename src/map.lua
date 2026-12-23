function get_flag(x, y, flag)
    local tx = flr(x / 8)
    local ty = flr(y / 8)
    local sprite = mget(tx, ty)
    return fget(sprite, flag)
end