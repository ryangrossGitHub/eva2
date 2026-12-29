function dist_euclidean(x1, y1, x2, y2)
  local dx = abs(x2 - x1)
  local dy = abs(y2 - y1)
  if dx == 0 and dy == 0 then return 0 end
  local m = max(dx, dy)
  local n = min(dx, dy) / m
  return sqrt(n * n + 1) * m
end
