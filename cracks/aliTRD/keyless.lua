-- credits: .gg/dramaware
-- opensource so alipred can't claim malicious code!!

local byp_ver = "1.0"
print("AliTRD keyless, by .gg/dramaware, v" .. byp_ver)

-- bypass (17 lines)
local _a=(type(getgenv)=="function" and getgenv()) or _G
local _b=_a.loadstring or loadstring
local _c="if not (function(): boolean"
local _d="if false and not (function(): boolean"
local function _e(_s,_n)
	if type(_s)=="string" then
		local _x,_y=string.find(_s,_c,1,true)
		if _x then
			_s=string.sub(_s,1,_x-1).._d..string.sub(_s,_y+1)
		end
	end
	return _b(_s,_n)
end
_a.loadstring=_e
if _G~=_a then
	pcall(function() _G.loadstring=_e end)
end

-- fetching the code from Ali's repository, beware, AliTRD may update to contain malicious code!
_a.loadstring(game:HttpGet("https://raw.githubusercontent.com/kobidelrey/trd/refs/heads/main/cracks/aliTRD/deobf.lua"))()
