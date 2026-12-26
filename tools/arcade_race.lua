-- Drives a race of the arcade's Three Seven in MAME 0.221 and logs every car, four times a second, to OUT.csv:
-- frame, state, ticks to the start, course, cars, step of the catch-up's limits (0x5014F7), cars in view by size, the
-- player's segments run, place, speed (metres a tick), wheel, gas; then for each car segments run, speed, catch-up, place, flags.
--
--   OUT=race WSIGN=-1 GAIN=100 TIMER=1 mame64 daytona -rompath "STUB;external_resources" -video none -sound none -nothrottle
--       -skip_gameinfo -seconds_to_run 225 -cfg_directory cfg -nvram_directory nvram -autoboot_script tools/arcade_race.lua
--
-- The control board's program (model1io, epr-14869*.25) isn't in our set: STUB/model1io has blank 64 KB files of those
-- names, and put() answers for the board. Leave GAIN at 100 to 160; GAS (0x30 to 255) sets how fast it drives; TIMER=1 keeps the clock from running out.
local m = manager:machine(); local cpu = m.devices[":maincpu"]; local mem = cpu.spaces["program"]
local OUT = os.getenv("OUT") or "race"; local GAS = tonumber(os.getenv("GAS") or "255"); local WSIGN = tonumber(os.getenv("WSIGN") or "1"); local GAIN = tonumber(os.getenv("GAIN") or "160")
local u32 = function(a) return mem:read_u32(a) end; local u16 = function(a) return mem:read_u16(a) end; local s16 = function(a) return mem:read_i16(a) end; local u8 = function(a) return mem:read_u8(a) end
local fl = function(a) return string.unpack("<f", string.pack("<I4", mem:read_u32(a))) end
local wheel, gas, brake, in0 = 0x80, 0x30, 0x30, 0xff
local function put()
  local w = mem
  w:write_u8(0x1c00000, wheel); w:write_u8(0x1c00002, gas); w:write_u8(0x1c00004, brake)
  w:write_u8(0x1c00010, in0); w:write_u8(0x1c00012, 0xff); w:write_u8(0x1c00014, 0xff); w:write_u8(0x1c0001c, 0xff)
  w:write_u8(0x1c00040, 0); w:write_u8(0x1c00042, 0x40)
end
local TIMER = os.getenv("TIMER"); local n, last, log, stuck, racing = 0, {x=0,z=0}, io.open(OUT .. ".csv", "w"), 0, 0
emu.register_frame_done(function()
  n = n + 1; local st = u32(0x501090); in0 = 0xff
  if n > 700 and n < 712 then in0 = 0xfe elseif n > 800 and n < 812 then in0 = 0xef end
  local p = u32(0x501220); gas = 0x30; brake = 0x30; wheel = 0x80
  local cars = u8(0x501084)
  if n > 850 and p ~= 0 then
    local path, i, npts = u32(p+0x134), u16(p+0x138), u16(p+0x130)
    local x, z, v = fl(p+0x1c), fl(p+0x24), fl(p+0x44)
    if path > 0x2000000 and npts > 20 and cars > 10 and n > 1500 then
      racing = racing + 1
      local ahead = 5; local j = (math.floor(i/28) + ahead) % npts
      local dx, dz = x-last.x, z-last.z; local tx, tz = fl(path+j*28)-x, fl(path+j*28+8)-z
      local d, t = math.sqrt(dx*dx+dz*dz), math.sqrt(tx*tx+tz*tz)
      local err = 0; if d > 0.05 and t > 1 then err = (dx*tz-dz*tx)/(d*t) end
      local w = 0x80 + WSIGN*GAIN*err*3; wheel = math.floor(math.max(8, math.min(248, w)))
      gas = GAS; if math.abs(err) > 0.35 then gas = 0x30 end
      last.err = err
    else gas = (n % 60 < 10) and 0xff or 0x30; wheel = 0x10 end
    last.x, last.z = x, z
  end
  if racing > 0 and u32(0x5010d0) < 0x600 and TIMER then mem:write_u32(0x5010d0, 0x800) end
  put()
  if n > 1000 and n % 15 == 0 and cars > 10 then
    local a = u32(0x501224); local t = {n, st, u32(0x501a8c), u8(0x501460), cars, u8(0x5014f7), u8(0x503201)+u8(0x503202)+u8(0x503203)+u8(0x503204), s16(p+0x60), u8(p+0x6c), string.format("%.4f", fl(p+0x44)), wheel, gas}
    for k = 1, cars do t[#t+1] = s16(a+0x60); t[#t+1] = string.format("%.3f", fl(a+0x44)); t[#t+1]=string.format("%.4f", fl(a+0x244)); t[#t+1]=u8(a+0x6c); t[#t+1]=u16(a+0x1bc); a = a + u32(a+8) end
    log:write(table.concat(t, ","), "\n"); if n % 300 == 0 then log:flush() end
  end
  if n % 300 == 0 then m:video():snapshot() end
end)
