--[[
	freeze - Freezes screen

	Copyright (C) 2021 Jacek Jendrzej 'satbaby'
	Copyright (C) 2021 Sven Hoefer 'vanhofen'

	License: WTFPLv2
]]

local n = neutrino()
local ss = "/tmp/freeze.png"

-- video:Screenshot() exists since Lua API 1.92 and only where Neutrino is
-- built with screenshot support; without it there is nothing to freeze.
local freeze = false
local v = video.new()
if v and v.Screenshot then
	-- Screenshot{name = "freeze"} writes /tmp/freeze.png and returns
	-- nothing. A file left from an earlier run would stand in for a
	-- capture that failed, so it is removed first.
	os.remove(ss)
	v:Screenshot{name = "freeze"}
	freeze = true
end

if freeze then
	local fh = filehelpers.new()
	if fh:exist(ss, "f") then
		n:PaintBox(-1, -1, -1, -1, COL.WHITE)
		-- DisplayImage scales the picture to the size it is given.
		n:DisplayImage(ss, 0, 0, SCREEN.X_RES, SCREEN.Y_RES)
		os.remove(ss)
		local msg, data = nil, nil
		repeat
			msg, data = n:GetInput(500)
		until msg == RC.ok or msg == RC.home or msg == RC.setup or msg == RC.standby
		n:PaintBox(-1, -1, -1, -1, COL.BACKGROUND)
		-- GetInput passes only messages other than keys on to Neutrino, so
		-- the standby key is answered here, once the screen is cleared.
		if msg == RC.standby then
			misc.new():postMsg(POSTMSG.STANDBY_ON)
		end
	end
end
