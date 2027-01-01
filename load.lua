local G = getgenv and getgenv() or _G
local RAW = "https://raw.githubusercontent.com/mapleleaf27/anomaly-hub/"
local GOOD = "444d0881370965ac1decb7f488a8115f935ec741"
local COPY = "FindTheAnomalyHub_good.lua"
local ld = loadstring or G.loadstring

local function get(url, least)
	for i = 1, 3 do
		local ok, s = pcall(function() return game:HttpGet(url, true) end)
		if ok and type(s) == "string" and #s >= least then return s end
		task.wait(i)
	end
end

local function start(src)
	local f = src and ld(src)
	if not f then return false end
	G.FTAHubFail = nil
	local ok = pcall(f)
	return ok and G.FTAHubFail == nil
end

local ok, info = pcall(function() return game:HttpGet("https://api.github.com/repos/mapleleaf27/anomaly-hub/commits/main", true) end)
local sha = ok and type(info) == "string" and string.match(info, '"sha"%s*:%s*"(%x+)"')
local src = sha and get(RAW .. sha .. "/hub.lua", 500000) or get(RAW .. "main/hub.lua", 500000)

if start(src) then
	pcall(function()
		if not (isfile(COPY) and readfile(COPY) == src) then writefile(COPY, src) end
	end)
	return
end
warn("[Find the Anomaly Hub] the newest version didn't start, going back to the last one that worked")
local okc, old = pcall(function() return isfile(COPY) and readfile(COPY) end)
if okc and type(old) == "string" and old ~= src and start(old) then return end
start(get(RAW .. GOOD .. "/hub.lua", 500000))
