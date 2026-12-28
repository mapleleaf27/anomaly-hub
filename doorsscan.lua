local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local me = Players.LocalPlayer
while not me do
	task.wait(0.2)
	me = Players.LocalPlayer
end
local old = me:WaitForChild("PlayerGui"):FindFirstChild("DoorsScan")
if old then
	old:Destroy()
end

local MAX = 1400
local start = os.clock()
local lines, links, seen, count, remotes = {}, {}, {}, {}, {}
local open, full = true, false
local status

local function clean(text)
	text = tostring(text)
	for _, p in ipairs(Players:GetPlayers()) do
		for _, n in ipairs({ p.Name, p.DisplayName }) do
			local at, stop = string.find(text, n, 1, true)
			while at and n ~= "" do
				text = string.sub(text, 1, at - 1) .. "PLAYER" .. string.sub(text, stop + 1)
				at, stop = string.find(text, n, at + 6, true)
			end
		end
	end
	return (string.gsub(string.sub(text, 1, 90), "[\r\n]", " "))
end

local function add(text)
	if #lines >= MAX then
		full = true
		return
	end
	lines[#lines + 1] = text
end

local function clock()
	return string.format("%.1f", os.clock() - start)
end

local function room()
	local ok, v = pcall(function()
		return RS.GameData.LatestRoom.Value
	end)
	return ok and tostring(v) or "?"
end

local function mine(d)
	for _, p in ipairs(Players:GetPlayers()) do
		local c = p.Character
		if c and (d == c or d:IsDescendantOf(c)) then
			return true
		end
	end
	return false
end

local function facts(d)
	local out = {}
	for k, v in pairs(d:GetAttributes()) do
		out[#out + 1] = clean(k) .. "=" .. clean(v)
	end
	table.sort(out)
	if d:IsA("ProximityPrompt") then
		out[#out + 1] = "prompt '" .. clean(d.ActionText) .. "' '" .. clean(d.ObjectText) .. "' hold " .. tostring(d.HoldDuration) .. " reach " .. tostring(d.MaxActivationDistance)
	elseif d:IsA("ValueBase") then
		out[#out + 1] = "value " .. clean(d.Value)
	elseif d:IsA("Sound") then
		out[#out + 1] = "sound " .. clean(d.SoundId)
	elseif d:IsA("TextLabel") then
		out[#out + 1] = "text '" .. clean(d.Text) .. "'"
	end
	return #out > 0 and " {" .. table.concat(out, ", ", 1, math.min(#out, 8)) .. "}" or ""
end

local LOUD = { "Model", "Folder", "ProximityPrompt", "ValueBase", "Sound", "Tool", "LuaSourceContainer", "RemoteEvent", "RemoteFunction", "TextLabel" }
local function loud(d)
	for _, c in ipairs(LOUD) do
		if d:IsA(c) then
			return true
		end
	end
	return next(d:GetAttributes()) ~= nil
end

local function tree(d, depth, deepest)
	if not open or full or mine(d) then
		return
	end
	local key = (d.Parent and d.Parent.Name or "") .. "/" .. d.Name .. "/" .. d.ClassName
	count[key] = (count[key] or 0) + 1
	if seen[key] and depth > 0 then
		return
	end
	seen[key] = true
	if depth == 0 or loud(d) then
		local ok, more = pcall(facts, d)
		add(string.rep(" ", depth) .. clean(d.Name) .. " [" .. d.ClassName .. "]" .. (ok and more or ""))
	end
	if depth < deepest then
		for _, c in ipairs(d:GetChildren()) do
			tree(c, depth + 1, deepest)
		end
	end
end

local function safe(f)
	return function(...)
		if open then
			pcall(f, ...)
		end
	end
end

local function scanRoom(r)
	task.wait(1.5)
	add("ROOM " .. clean(r.Name) .. " at " .. clock() .. "s")
	tree(r, 0, 9)
end

local function thing(d)
	task.wait(0.1)
	if mine(d) or not (d:IsA("Model") or d:IsA("BasePart")) then
		return
	end
	local key = "new/" .. d.Name
	count[key] = (count[key] or 0) + 1
	if count[key] > 6 then
		return
	end
	local born = os.clock()
	add("APPEARED " .. clean(d.Name) .. " [" .. d.ClassName .. "] at " .. clock() .. "s room " .. room())
	if count[key] == 1 then
		tree(d, 0, 5)
	end
	local link
	link = d.AncestryChanged:Connect(function(_, parent)
		if parent == nil and open then
			link:Disconnect()
			add("GONE " .. clean(d.Name) .. " after " .. string.format("%.1f", os.clock() - born) .. "s")
		end
	end)
	links[#links + 1] = link
end

local function listen(r)
	if not r:IsA("RemoteEvent") or remotes[r] then
		return
	end
	local info = { name = clean(r.Name), n = 0, shapes = {} }
	remotes[r] = info
	links[#links + 1] = r.OnClientEvent:Connect(safe(function(...)
		info.n = info.n + 1
		local out = {}
		for i = 1, math.min(select("#", ...), 6) do
			local v = select(i, ...)
			local t = typeof(v)
			out[i] = (t == "string" or t == "boolean") and clean(v) or t == "Instance" and "<" .. v.ClassName .. " " .. clean(v.Name) .. ">" or t
		end
		local shape = table.concat(out, ", ")
		if #info.shapes < 6 and not table.find(info.shapes, shape) then
			info.shapes[#info.shapes + 1] = shape
			add("REMOTE " .. info.name .. "(" .. shape .. ") at " .. clock() .. "s room " .. room())
		end
	end))
end

local function report()
	local out = { "DOORSSCAN1 place " .. tostring(game.PlaceId) .. " room " .. room() .. " time " .. clock() .. "s lines " .. #lines .. (full and " FULL" or "") }
	for _, l in ipairs(lines) do
		out[#out + 1] = l
	end
	local names = {}
	for _, r in pairs(remotes) do
		names[#names + 1] = r.name .. (r.n > 0 and "x" .. r.n or "")
	end
	table.sort(names)
	out[#out + 1] = "REMOTES " .. table.concat(names, " ")
	return table.concat(out, "\n")
end

local gui = Instance.new("ScreenGui")
gui.Name = "DoorsScan"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999999
local box = Instance.new("Frame")
box.AnchorPoint = Vector2.new(0.5, 0)
box.Position = UDim2.new(0.5, 0, 0, 6)
box.Size = UDim2.fromOffset(300, 40)
box.BackgroundColor3 = Color3.fromRGB(24, 24, 30)
box.BorderSizePixel = 0
box.Parent = gui
status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -140, 1, 0)
status.Position = UDim2.fromOffset(8, 0)
status.BackgroundTransparency = 1
status.TextColor3 = Color3.new(1, 1, 1)
status.TextSize = 13
status.TextXAlignment = Enum.TextXAlignment.Left
status.Text = "Scanning..."
status.Parent = box
local function button(text, x, w, f)
	local b = Instance.new("TextButton")
	b.Size = UDim2.fromOffset(w, 30)
	b.Position = UDim2.new(1, x, 0, 5)
	b.BackgroundColor3 = Color3.fromRGB(70, 110, 200)
	b.BorderSizePixel = 0
	b.TextColor3 = Color3.new(1, 1, 1)
	b.TextSize = 13
	b.Text = text
	b.Parent = box
	b.Activated:Connect(f)
	return b
end
local copy
copy = button("Copy", -128, 80, function()
	local text = report()
	local put = setclipboard or toclipboard
	local ok = put ~= nil and pcall(put, text)
	local saved = writefile ~= nil and pcall(writefile, "DoorsScan.txt", text)
	copy.Text = ok and "Copied!" or saved and "Saved file" or "Can't copy"
	task.delay(2, function()
		copy.Text = "Copy"
	end)
end)
button("X", -42, 36, function()
	open = false
	for _, l in ipairs(links) do
		l:Disconnect()
	end
	gui:Destroy()
end)
gui.Parent = me.PlayerGui

task.spawn(safe(function()
	add("GAME DATA")
	local data = RS:FindFirstChild("GameData")
	if data then
		tree(data, 0, 3)
	end
	for _, d in ipairs(RS:GetDescendants()) do
		listen(d)
	end
	add("WORKSPACE")
	for _, d in ipairs(workspace:GetChildren()) do
		if d.Name ~= "CurrentRooms" and not mine(d) then
			tree(d, 0, 2)
		end
	end
	local rooms = workspace:WaitForChild("CurrentRooms", 30)
	if not rooms then
		add("NO ROOMS FOUND: start a run first")
		return
	end
	links[#links + 1] = rooms.ChildAdded:Connect(safe(scanRoom))
	for _, r in ipairs(rooms:GetChildren()) do
		task.spawn(safe(scanRoom), r)
	end
end))
links[#links + 1] = workspace.ChildAdded:Connect(safe(thing))
links[#links + 1] = RS.DescendantAdded:Connect(safe(listen))
task.spawn(function()
	while open do
		status.Text = "Room " .. room() .. " | " .. #lines .. " lines" .. (full and " FULL" or "")
		task.wait(1)
	end
end)
