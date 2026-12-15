-- the opening: a little loop box is switched on; its LED lights and the
-- holes of its grille glow from the middle outward with each breath of the
-- drone, rings of sound spreading round it; the title swirls out of the
-- speaker, cell by cell, as the box fades and the drone goes on. Silent;
-- any key skips it.

local Title = include("lib/title")

local S = {}

S.DUR = 3.3
local WORD = "nianfo"
local SC = 3
local TY = 8                          -- the title's ascender line
local BX, BY, BW, BH = 42, 5, 44, 52  -- the box
local GX, GY = 64, 35                 -- the middle of its grille
local TONE = 9                        -- its plastic's grey
local SWITCH = 0.35
local WAVE0, PERIOD = 0.45, 0.6       -- the drone's breaths
local OUT0, OUT1 = 1.3, 2.0           -- the box fades
local FLY0, FLY = 1.35, 0.5
local SWIRL = 2.5                     -- how far round a cell turns on its way out
local SUB0 = 2.35
-- the grille's rings: radius and holes
local RINGS = { { 0, 1 }, { 4, 8 }, { 8, 14 }, { 12, 20 }, { 16, 26 } }

local function ease(x) x = util.clamp(x, 0, 1); return 1 - (1 - x) ^ 3 end
local function lv(x) return util.clamp(math.floor(x + 0.5), 0, 15) end

-- the same swirl every time
local function hash(i, k)
  local h = math.sin(i * 12.9898 + k * 78.233) * 43758.5453
  return h - math.floor(h)
end

local cells, x0
local function layout()
  if cells then return end
  cells = Title.cell_list(WORD, SC)
  x0 = math.floor(64 - Title.cells(WORD) * SC / 2)
  for n, c in ipairs(cells) do
    c.t = FLY0 + (c[3] - 1) * 0.07 + hash(n, 1) * 0.1
  end
end

local function rrect(x, y, w, h, r)
  screen.move(x + r, y)
  screen.line(x + w - r, y)
  screen.arc(x + w - r, y + r, r, -math.pi / 2, 0)
  screen.line(x + w, y + h - r)
  screen.arc(x + w - r, y + h - r, r, 0, math.pi / 2)
  screen.line(x + r, y + h)
  screen.arc(x + r, y + h - r, r, math.pi / 2, math.pi)
  screen.line(x, y + r)
  screen.arc(x + r, y + r, r, math.pi, math.pi * 1.5)
  screen.close()
end

-- how lit ring k of the grille is: each breath of the drone goes from the
-- middle outward
local function breath(k, t)
  local l = 0
  for w = 0, 3 do
    local a = t - (WAVE0 + w * PERIOD) - (k - 1) * 0.06
    l = math.max(l, math.exp(-(a / 0.08) ^ 2))
  end
  return l
end

-- the box, as on the wall: bl its light (0-1), on how far it is switched on
local function box(t, bl, on)
  screen.aa(1)
  screen.level(lv(TONE * bl))
  rrect(BX, BY, BW, BH, 6)
  screen.fill()
  screen.aa(0)
  -- light along the top and the left, shade along the bottom and the right
  screen.level(lv((TONE + 3) * bl))
  screen.rect(BX + 6, BY, BW - 12, 1)
  screen.rect(BX, BY + 6, 1, BH - 12)
  screen.fill()
  screen.level(lv((TONE - 3) * bl))
  screen.rect(BX + 6, BY + BH - 1, BW - 12, 1)
  screen.rect(BX + BW - 1, BY + 6, 1, BH - 12)
  screen.fill()
  -- the loop switch on the top, flicked over
  screen.level(lv((TONE - 4) * bl))
  screen.rect(BX + 14, BY - 2, 14, 2)
  screen.fill()
  screen.level(lv(14 * bl))
  screen.rect(BX + 14 + math.floor(ease((t - SWITCH) / 0.08) * 12 + 0.5), BY - 3, 2, 3)
  screen.fill()
  -- the loop's window, its numeral lit once it plays
  screen.level(lv((TONE - 4) * bl))
  screen.rect(BX + 31, BY + 3, 9, 9)
  screen.fill()
  screen.level(0)
  screen.rect(BX + 32, BY + 4, 7, 7)
  screen.fill()
  screen.level(lv((5 + 10 * on) * bl))
  screen.rect(BX + 36, BY + 5, 1, 2)
  screen.rect(BX + 36, BY + 8, 1, 2)
  screen.fill()
  -- the LED, glowing
  local led = (1 + 14 * on) * bl
  screen.aa(1)
  if on > 0 then
    screen.level(lv(led / 4))
    screen.circle(BX + 7, BY + 7, 3.2)
    screen.fill()
    screen.level(lv(led / 2))
    screen.circle(BX + 7, BY + 7, 2.2)
    screen.fill()
  end
  screen.level(lv(led))
  screen.circle(BX + 7, BY + 7, 1.3)
  screen.fill()
  -- the grille: a pressed ring round it, the holes lit with the drone
  screen.line_width(1)
  screen.level(lv((TONE + 2) * bl))
  screen.circle(GX + 0.5, GY + 0.5, 19.5)
  screen.stroke()
  screen.level(lv((TONE - 3) * bl))
  screen.circle(GX - 0.5, GY - 0.5, 19.5)
  screen.stroke()
  screen.aa(0)
  local base = TONE - 6
  for k, ring in ipairs(RINGS) do
    local lit = (on > 0) and breath(k, t) or 0
    screen.level(lv((base + (15 - base) * lit) * bl))
    local r, n = ring[1], ring[2]
    for h = 0, n - 1 do
      local a = (h / n) * 2 * math.pi + (k % 2) * math.pi / n
      screen.rect(math.floor(GX - 1 + r * math.cos(a) + 0.5), math.floor(GY - 1 + r * math.sin(a) + 0.5), 2, 2)
    end
    screen.fill()
  end
  -- the volume wheel standing out of the right side
  for yy = 0, 19 do
    screen.level(lv(((yy % 3 == 0) and 2 or 6) * bl))
    screen.rect(BX + BW, BY + 16 + yy, 2, 1)
    screen.fill()
  end
end

function S.draw(t)
  layout()
  screen.clear()
  screen.aa(0)
  screen.line_width(1)
  local fade = 1
  if t > S.DUR - 0.4 then fade = util.clamp((S.DUR - t) / 0.4, 0, 1) end
  local open = util.clamp(t / 0.2, 0, 1)
  local bl = open * (1 - util.clamp((t - OUT0) / (OUT1 - OUT0), 0, 1)) * fade
  local on = ease((t - SWITCH) / 0.1)
  -- each breath leaves the speaker as a ring of sound
  for w = 0, 3 do
    local a = t - (WAVE0 + w * PERIOD) - 0.25
    if a > 0 then
      local r = 20 + a * 70
      if r < 80 then
        screen.level(lv(4 * math.min(1, a / 0.1) * (1 - (r - 20) / 60) * fade))
        screen.move(GX + r, GY)
        screen.circle(GX, GY, r)
        screen.stroke()
      end
    end
  end
  if bl > 0 then box(t, bl, on) end
  -- the title, swirling out of the speaker to its place
  for _, c in ipairs(cells) do
    local a = t - c.t
    if a >= 0 then
      local tx, ty = x0 + c[1], TY + c[2]
      local e = ease(a / FLY)
      local vx, vy = (tx - GX) * e, (ty - GY) * e
      local r = (1 - e) * SWIRL
      local x = GX + vx * math.cos(r) - vy * math.sin(r)
      local y = GY + vx * math.sin(r) + vy * math.cos(r)
      local sz = (a >= FLY) and SC or math.max(1, math.floor(SC * e + 0.5))
      screen.level(lv(((a >= FLY) and 15 or (10 + 5 * e)) * fade))
      screen.rect(math.floor(x + 0.5), math.floor(y + 0.5), sz, sz)
      screen.fill()
    end
  end
  -- the line under it
  if t > SUB0 then
    screen.font_face(1)
    screen.font_size(8)
    screen.level(lv(util.clamp((t - SUB0) / 0.35, 0, 1) * 10 * fade))
    screen.move(64, 63)
    screen.text_center("one drone, round and round")
  end
end

-- the grid: the drone's breaths as rings from the middle
function S.grid(g, t, cols, rows)
  local fade = util.clamp(S.DUR - t, 0, 1)
  for kx = 1, cols do
    for ky = 1, rows do
      -- on sixteen by eight, whatever the grid's size
      local x, y = (kx - 0.5) * 16 / cols + 0.5, (ky - 0.5) * 8 / rows + 0.5
      local d = math.sqrt((x - 8.5) ^ 2 + (y - 4.5) ^ 2)
      local l = 0
      for w = 0, 3 do
        local a = t - (WAVE0 + w * PERIOD)
        if a > 0 and a < 1.2 then
          l = math.max(l, (1 - math.min(1, math.abs(d - a * 9))) * (1 - a / 1.2))
        end
      end
      g:led(kx, ky, lv(5 * l * fade))
    end
  end
end

return S
