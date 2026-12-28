local build
local function tell(text)
	pcall(function()
		game:GetService("StarterGui"):SetCore("SendNotification", { Title = "Chess hub", Text = text, Duration = 12 })
	end)
end
build = function(again)
	xpcall(function()
local Players = game:GetService("Players")
local Http = game:GetService("HttpService")
local Input = game:GetService("UserInputService")
local me = Players.LocalPlayer
while not me do
	task.wait(0.2)
	me = Players.LocalPlayer
end
local START = "rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq - 0 1"
local NUM = { P = 1, N = 2, B = 3, R = 4, Q = 5, K = 6 }
local LET = { "P", "N", "B", "R", "Q", "K" }
local VAL = { 100, 320, 330, 500, 900, 0 }
local STEP = { [2] = { 21, 19, 12, 8, -21, -19, -12, -8 }, [3] = { 11, 9, -11, -9 }, [4] = { 10, -10, 1, -1 }, [5] = { 11, 9, -11, -9, 10, -10, 1, -1 }, [6] = { 11, 9, -11, -9, 10, -10, 1, -1 } }

local Chess = {}
function Chess.name(q)
	return string.sub("abcdefgh", q % 10, q % 10) .. (math.floor(q / 10) - 1)
end
function Chess.square(t)
	return (string.byte(t, 1) - 96) + (tonumber(string.sub(t, 2, 2)) + 1) * 10
end
function Chess.read(fen)
	local s, w = { castle = {}, at = {} }, {}
	for x in string.gmatch(fen, "%S+") do
		w[#w + 1] = x
	end
	for q = 1, 120 do
		s[q] = 7
	end
	local rank, file = 8, 1
	for c in string.gmatch(w[1], ".") do
		if c == "/" then
			rank, file = rank - 1, 1
		elseif tonumber(c) then
			for _ = 1, tonumber(c) do
				s[(rank + 1) * 10 + file] = 0
				file = file + 1
			end
		else
			local up = string.upper(c)
			local q = (rank + 1) * 10 + file
			s[q] = c == up and NUM[up] or -NUM[up]
			if up == "K" then
				s.at[c == up and 1 or -1] = q
			end
			file = file + 1
		end
	end
	s.turn = w[2] == "b" and -1 or 1
	for c in string.gmatch(w[3] or "-", "[KQkq]") do
		s.castle[c] = true
	end
	s.ep = w[4] and w[4] ~= "-" and Chess.square(w[4]) or 0
	s.half, s.full = tonumber(w[5]) or 0, tonumber(w[6]) or 1
	return s
end
function Chess.write(s)
	local out = {}
	for rank = 8, 1, -1 do
		local n, row = 0, ""
		for file = 1, 8 do
			local p = s[(rank + 1) * 10 + file]
			if p == 0 then
				n = n + 1
			else
				row = row .. (n > 0 and n or "") .. (p > 0 and LET[p] or string.lower(LET[-p]))
				n = 0
			end
		end
		out[#out + 1] = row .. (n > 0 and n or "")
	end
	local c = (s.castle.K and "K" or "") .. (s.castle.Q and "Q" or "") .. (s.castle.k and "k" or "") .. (s.castle.q and "q" or "")
	return table.concat(out, "/") .. " " .. (s.turn == 1 and "w" or "b") .. " " .. (c == "" and "-" or c) .. " " .. (s.ep > 0 and Chess.name(s.ep) or "-") .. " " .. s.half .. " " .. s.full
end
function Chess.hit(s, q, by)
	if s[q - 9 * by] == by or s[q - 11 * by] == by then
		return true
	end
	for _, d in ipairs(STEP[2]) do
		if s[q + d] == 2 * by then
			return true
		end
	end
	for i, d in ipairs(STEP[6]) do
		local r = q + d
		if s[r] == 6 * by then
			return true
		end
		while s[r] == 0 do
			r = r + d
		end
		local p = s[r]
		if p ~= 7 and (p == 5 * by or p == (i <= 4 and 3 or 4) * by) then
			return true
		end
	end
	return false
end
function Chess.check(s, side)
	return Chess.hit(s, s.at[side], -side)
end
function Chess.moves(s, loud)
	local out, t = {}, s.turn
	local function add(a, b, pr)
		out[#out + 1] = { a, b, pr }
	end
	local function pawn(a, b)
		local r = math.floor(b / 10)
		if r == 9 or r == 2 then
			add(a, b, 5)
			if not loud then
				add(a, b, 4)
				add(a, b, 3)
				add(a, b, 2)
			end
		else
			add(a, b)
		end
	end
	for r = 20, 90, 10 do
		for a = r + 1, r + 8 do
			local p = s[a] * t
			if s[a] ~= 7 and p > 0 then
				if p == 1 then
					local b = a + 10 * t
					if s[b] == 0 then
						local last = math.floor(b / 10)
						if not loud or last == 9 or last == 2 then
							pawn(a, b)
						end
						if not loud and r == (t == 1 and 30 or 80) and s[b + 10 * t] == 0 then
							add(a, b + 10 * t)
						end
					end
					for d = -1, 1, 2 do
						local c = b + d
						if s[c] ~= 7 and (s[c] * t < 0 or c == s.ep and s[c] == 0) then
							pawn(a, c)
						end
					end
				else
					for _, d in ipairs(STEP[p]) do
						local b = a + d
						while s[b] ~= 7 do
							local o = s[b] * t
							if o > 0 then
								break
							end
							if o < 0 or not loud then
								add(a, b)
							end
							if o < 0 or p == 2 or p == 6 then
								break
							end
							b = b + d
						end
					end
				end
			end
		end
	end
	if not loud then
		local k = t == 1 and 25 or 95
		local short, long = t == 1 and "K" or "k", t == 1 and "Q" or "q"
		if (s.castle[short] or s.castle[long]) and s[k] == 6 * t and not Chess.hit(s, k, -t) then
			if s.castle[short] and s[k + 1] == 0 and s[k + 2] == 0 and s[k + 3] == 4 * t and not Chess.hit(s, k + 1, -t) then
				add(k, k + 2)
			end
			if s.castle[long] and s[k - 1] == 0 and s[k - 2] == 0 and s[k - 3] == 0 and s[k - 4] == 4 * t and not Chess.hit(s, k - 1, -t) then
				add(k, k - 2)
			end
		end
	end
	return out
end
local LOSE = { [25] = { "K", "Q" }, [21] = { "Q" }, [28] = { "K" }, [95] = { "k", "q" }, [91] = { "q" }, [98] = { "k" } }
function Chess.make(s, m)
	local a, b, t = m[1], m[2], s.turn
	local p, o = s[a], s[b]
	local c = s.castle
	local u = { a, b, p, o, s.ep, s.half, c, 0 }
	if LOSE[a] or LOSE[b] then
		s.castle = { K = c.K, Q = c.Q, k = c.k, q = c.q }
		for _, q in ipairs({ a, b }) do
			for _, x in ipairs(LOSE[q] or {}) do
				s.castle[x] = nil
			end
		end
	end
	s[a], s[b] = 0, m[3] and m[3] * t or p
	s.half = s.half + 1
	if p == t then
		s.half = 0
		if b == s.ep then
			s[b - 10 * t] = 0
			u[8] = 1
		end
	elseif p == 6 * t then
		s.at[t] = b
		if b - a == 2 then
			s[a + 1], s[a + 3] = 4 * t, 0
			u[8] = 2
		elseif a - b == 2 then
			s[a - 1], s[a - 4] = 4 * t, 0
			u[8] = 3
		end
	end
	if o ~= 0 then
		s.half = 0
	end
	s.ep = p == t and math.abs(b - a) == 20 and (a + b) / 2 or 0
	if t == -1 then
		s.full = s.full + 1
	end
	s.turn = -t
	return u
end
function Chess.undo(s, u)
	local a, b, t = u[1], u[2], -s.turn
	s.turn = t
	if t == -1 then
		s.full = s.full - 1
	end
	s[a], s[b], s.ep, s.half, s.castle = u[3], u[4], u[5], u[6], u[7]
	if u[3] == 6 * t then
		s.at[t] = a
	end
	if u[8] == 1 then
		s[b - 10 * t] = -t
	elseif u[8] == 2 then
		s[a + 1], s[a + 3] = 0, 4 * t
	elseif u[8] == 3 then
		s[a - 1], s[a - 4] = 0, 4 * t
	end
end
function Chess.legal(s)
	local out = {}
	for _, m in ipairs(Chess.moves(s)) do
		local u = Chess.make(s, m)
		if not Chess.check(s, -s.turn) then
			out[#out + 1] = m
		end
		Chess.undo(s, u)
	end
	return out
end
function Chess.uci(m)
	return Chess.name(m[1]) .. Chess.name(m[2]) .. (m[3] and string.lower(LET[m[3]]) or "")
end
function Chess.find(s, uci)
	for _, m in ipairs(Chess.legal(s)) do
		if Chess.uci(m) == uci then
			return m
		end
	end
	return nil
end
function Chess.san(s, m)
	local p = math.abs(s[m[1]])
	local text
	if p == 6 and math.abs(m[2] - m[1]) == 2 then
		text = m[2] > m[1] and "O-O" or "O-O-O"
	else
		local takes = s[m[2]] ~= 0 or p == 1 and m[2] == s.ep
		if p == 1 then
			text = takes and string.sub(Chess.name(m[1]), 1, 1) or ""
		else
			text = LET[p]
			local twin, file, rank = false, false, false
			for _, o in ipairs(Chess.legal(s)) do
				if o[2] == m[2] and o[1] ~= m[1] and s[o[1]] == s[m[1]] then
					twin = true
					file = file or o[1] % 10 == m[1] % 10
					rank = rank or math.floor(o[1] / 10) == math.floor(m[1] / 10)
				end
			end
			if twin then
				local n = Chess.name(m[1])
				text = text .. (not file and string.sub(n, 1, 1) or not rank and string.sub(n, 2, 2) or n)
			end
		end
		text = text .. (takes and "x" or "") .. Chess.name(m[2]) .. (m[3] and "=" .. LET[m[3]] or "")
	end
	local u = Chess.make(s, m)
	if Chess.check(s, s.turn) then
		text = text .. (#Chess.legal(s) == 0 and "#" or "+")
	end
	Chess.undo(s, u)
	return text
end

local Mini = { nodes = 0 }
function Mini.score(s)
	local total, heavy = 0, 0
	for r = 20, 90, 10 do
		for q = r + 1, r + 8 do
			local p = s[q]
			if p ~= 0 then
				local t = p > 0 and 1 or -1
				local k = p * t
				local rank = t == 1 and r / 10 - 2 or 9 - r / 10
				local mid = 3.5 - math.max(math.abs(q % 10 - 4.5), math.abs(r / 10 - 5.5))
				local v = VAL[k]
				if k == 1 then
					v = v + rank * rank * 2 + (mid >= 2 and 12 or 0)
				elseif k == 2 then
					v = v + mid * 14 - 20
				elseif k == 3 then
					v = v + mid * 7 - (rank == 0 and 12 or 0)
				elseif k == 4 then
					v = v + (rank == 6 and 20 or 0)
				elseif k == 5 then
					v = v + mid * 2
				end
				if k > 1 and k < 6 then
					heavy = heavy + VAL[k]
				end
				total = total + v * t
			end
		end
	end
	for t = -1, 1, 2 do
		local q = s.at[t]
		local rank = t == 1 and math.floor(q / 10) - 2 or 9 - math.floor(q / 10)
		local mid = 3.5 - math.max(math.abs(q % 10 - 4.5), math.abs(math.floor(q / 10) - 5.5))
		if heavy > 2600 then
			total = total + t * ((rank == 0 and 25 or -20 * rank) + ((q % 10 >= 7 or q % 10 <= 3) and 15 or 0))
		else
			total = total + t * mid * 12
		end
	end
	return total * s.turn
end
local function rank(s, list, first)
	for _, m in ipairs(list) do
		local o = math.abs(s[m[2]])
		m.k = (o > 0 and o * 10 - math.abs(s[m[1]]) + 100 or 0) + (m[3] == 5 and 90 or 0) + (first and first[1] == m[1] and first[2] == m[2] and first[3] == m[3] and 1000 or 0)
	end
	table.sort(list, function(a, b)
		return a.k > b.k
	end)
	return list
end
function Mini.search(s, depth, a, b, ply)
	Mini.nodes = Mini.nodes + 1
	if Mini.nodes % 400 == 0 then
		if os.clock() > Mini.stop then
			error("time", 0)
		end
		if os.clock() - Mini.slice > 0.008 then
			task.wait()
			Mini.slice = os.clock()
		end
	end
	local hot = Chess.check(s, s.turn)
	if hot and ply < 12 then
		depth = depth + 1
	end
	if depth <= 0 then
		local v = Mini.score(s)
		if v >= b then
			return v
		end
		a = math.max(a, v)
	end
	if s.half >= 100 then
		return 0
	end
	local any = false
	for _, m in ipairs(rank(s, Chess.moves(s, depth <= 0))) do
		local u = Chess.make(s, m)
		if Chess.check(s, -s.turn) then
			Chess.undo(s, u)
		else
			any = true
			local v = -Mini.search(s, depth - 1, -b, -a, ply + 1)
			Chess.undo(s, u)
			if v >= b then
				return v
			end
			a = math.max(a, v)
		end
	end
	if not any and depth > 0 then
		return hot and ply - 10000 or 0
	end
	return a
end
function Mini.think(fen, seconds, deepest, noise)
	while Mini.busy do
		task.wait()
	end
	Mini.busy = true
	Mini.stop, Mini.slice, Mini.nodes = os.clock() + seconds, os.clock(), 0
	local best, score, reached, all
	pcall(function()
		for depth = 1, deepest do
			local s = Chess.read(fen)
			local top, a, list = nil, -20000, {}
			for _, m in ipairs(rank(s, Chess.legal(s), best)) do
				local u = Chess.make(s, m)
				local v = -Mini.search(s, depth - 1, -20000, noise and 20000 or -a, 1)
				Chess.undo(s, u)
				if noise then
					v = v + (math.random() - 0.5) * 2 * noise
				end
				list[#list + 1] = { Chess.uci(m), v }
				if v > a then
					a, top = v, m
				end
			end
			best, score, reached, all = top, a, depth, list
		end
	end)
	Mini.busy = false
	if not best then
		best, score = Chess.legal(Chess.read(fen))[1], 0
	end
	local side = Chess.read(fen).turn
	return { best = Chess.uci(best), cp = score * side, depth = reached or 0, by = "backup", all = all or {} }
end

local Fish = { online = nil, wait = 0, known = {}, more = {} }
function Fish.ask(fen, depth, raw)
	local old = not raw and Fish.known[fen]
	if old and old.asked >= depth then
		return old
	end
	local got
	for try = 1, os.clock() >= Fish.wait and 2 or 0 do
		local ok, body = pcall(function()
			return game:HttpGet("https://stockfish.online/api/s/v2.php?fen=" .. Http:UrlEncode(fen) .. "&depth=" .. math.clamp(depth, 6, 15))
		end)
		local fine, d = pcall(function()
			return Http:JSONDecode(body)
		end)
		local best = ok and fine and type(d) == "table" and d.success and string.match(tostring(d.bestmove), "([a-h]%d[a-h]%d[qrbn]?)")
		if best and Chess.find(Chess.read(fen), best) then
			local mate = tonumber(d.mate)
			local cp = mate and mate ~= 0 and (mate > 0 and 10000 or -10000) - mate or (tonumber(d.evaluation) or 0) * 100
			got = { best = best, cp = cp, depth = depth, by = "stockfish" }
			Fish.online = true
			break
		elseif try == 1 then
			task.wait(0.6)
		else
			Fish.online = false
			Fish.wait = os.clock() + 8
		end
	end
	got = got or Mini.think(fen, 1.5, 6)
	got.asked = got.by == "stockfish" and depth or 0
	if not raw and (got.by == "stockfish" or not old) then
		Fish.known[fen] = got
	end
	return got
end

function Fish.others(fen, alive)
	local main = Fish.known[fen]
	if not main or Fish.more[fen] then
		return
	end
	local all, out, s = Mini.think(fen, 1.5, 2, 0).all, {}, Chess.read(fen)
	table.sort(all, function(a, b)
		return a[2] > b[2]
	end)
	local tried = 0
	for _, x in ipairs(all) do
		if tried == 3 or #out == 2 or not alive() then
			break
		end
		if x[1] ~= main.best then
			tried = tried + 1
			local t = Chess.read(fen)
			Chess.make(t, Chess.find(t, x[1]))
			if #Chess.legal(t) > 0 then
				local v = Fish.ask(Chess.write(t), 10)
				if v.by == main.by and (main.cp - v.cp) * s.turn < 80 then
					out[#out + 1] = x[1]
				end
			end
		end
	end
	if alive() then
		Fish.more[fen] = out
	end
end

local LEVELS = { { "Beginner bot", noise = 170, deep = 1 }, { "Casual bot", noise = 70, deep = 2 }, { "Club bot", noise = 12, deep = 3 }, { "Stockfish, full power", fish = 15 } }
local G = { base = START, moves = {}, sans = {}, fens = { START }, ply = 0, side = 1, flip = false, level = 4, past = false, arrows = true, free = false, coach = true, bar = true, tab = "Play", gen = 0 }
local function here()
	return G.fens[G.ply + 1]
end
local function push(m)
	local s = Chess.read(G.fens[#G.fens])
	G.sans[#G.sans + 1] = Chess.san(s, m)
	G.moves[#G.moves + 1] = m
	Chess.make(s, m)
	G.fens[#G.fens + 1] = Chess.write(s)
	G.ply = #G.moves
end
local function ending(i)
	local fen = G.fens[i or #G.fens]
	local s = Chess.read(fen)
	if #Chess.legal(s) == 0 then
		if Chess.check(s, s.turn) then
			return (s.turn == 1 and "Black" or "White") .. " wins by checkmate.", -s.turn
		end
		return "Draw by stalemate.", 0
	end
	if s.half >= 100 then
		return "Draw by the fifty-move rule.", 0
	end
	local key, seen = string.match(fen, "^%S+ %S+ %S+ %S+"), 0
	for k = 1, i or #G.fens do
		if string.match(G.fens[k], "^%S+ %S+ %S+ %S+") == key then
			seen = seen + 1
		end
	end
	if seen >= 3 then
		return "Draw by repetition.", 0
	end
	local small, big = 0, 0
	for q = 21, 98 do
		local p = math.abs(s[q])
		if p == 2 or p == 3 then
			small = small + 1
		elseif p == 1 or p == 4 or p == 5 then
			big = big + 1
		end
	end
	if big == 0 and small <= 1 then
		return "Draw. Nobody has enough pieces to win.", 0
	end
	return nil
end
local function chance(cp)
	return 50 + 50 * (2 / (1 + math.exp(-0.00368208 * math.clamp(cp, -1500, 1500))) - 1)
end
local function value(i)
	local text, won = ending(i)
	if text then
		return { cp = won * 10000, by = "rules" }
	end
	return Fish.known[G.fens[i]]
end
local function judge(i)
	local a, b = value(i), value(i + 1)
	if not a or not b or not a.best or (b.by ~= "rules" and a.by ~= b.by) then
		return nil
	end
	local s = Chess.read(G.fens[i])
	local drop = Chess.uci(G.moves[i]) == a.best and 0 or math.max(0, (chance(a.cp) - chance(b.cp)) * s.turn)
	return { side = s.turn, drop = drop, kind = drop >= 15 and 3 or drop >= 10 and 2 or drop >= 5 and 1 or 0, better = Chess.san(s, Chess.find(s, a.best)) }
end

local C = { bg = Color3.fromRGB(42, 16, 22), win = Color3.fromRGB(58, 24, 32), up = Color3.fromRGB(75, 34, 44), line = Color3.fromRGB(106, 54, 65), ink = Color3.fromRGB(255, 243, 236), dim = Color3.fromRGB(220, 184, 176), acc = Color3.fromRGB(95, 211, 224), dark = Color3.fromRGB(16, 39, 43), lt = Color3.fromRGB(243, 225, 207), dk = Color3.fromRGB(185, 96, 79), arrow = Color3.fromRGB(15, 127, 143) }
local host = me:WaitForChild("PlayerGui")
if host:FindFirstChild("ChessHub") then
	host.ChessHub:Destroy()
end
local function new(class, props, parent)
	local o = Instance.new(class)
	for k, v in pairs(props) do
		o[k] = v
	end
	o.Parent = parent
	return o
end
local function round(o, r)
	new("UICorner", { CornerRadius = UDim.new(0, r) }, o)
	return o
end
local gui = new("ScreenGui", { Name = "ChessHub", ResetOnSpawn = false, IgnoreGuiInset = true, DisplayOrder = 999999, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, host)
local win = round(new("Frame", { BackgroundColor3 = C.bg, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Active = true, ClipsDescendants = true }, gui), 12)
new("UIStroke", { Color = C.line }, win)
local top = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 38), Active = true, ZIndex = 3 }, win)
local function label(parent, text, size, props)
	local o = new("TextLabel", { BackgroundTransparency = 1, Text = text, TextSize = size, TextColor3 = C.ink, Font = Enum.Font.GothamMedium, TextXAlignment = Enum.TextXAlignment.Left, TextWrapped = true, Size = UDim2.new(1, 0, 0, size + 8) }, parent)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	return o
end
local function button(parent, text, fn, props)
	local o = round(new("TextButton", { Text = text, TextSize = 14, Font = Enum.Font.GothamBold, TextColor3 = C.ink, BackgroundColor3 = C.up, BorderSizePixel = 0, Size = UDim2.new(1, 0, 0, 36), AutoButtonColor = true }, parent), 8)
	for k, v in pairs(props or {}) do
		o[k] = v
	end
	o.Activated:Connect(fn)
	return o
end
label(top, "Chess hub", 18, { Font = Enum.Font.GothamBlack, Position = UDim2.fromOffset(14, 6), Size = UDim2.fromOffset(110, 26) })
local body = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1) }, win)
local bar = round(new("Frame", { BackgroundColor3 = Color3.fromRGB(23, 9, 12), BorderSizePixel = 0, ClipsDescendants = true }, body), 3)
local fill = new("Frame", { BackgroundColor3 = C.lt, BorderSizePixel = 0 }, bar)
local board = new("Frame", { BorderSizePixel = 0, BackgroundColor3 = C.dk }, body)
local over = new("Frame", { BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 5 }, board)
local choose = new("Frame", { BackgroundColor3 = Color3.fromRGB(23, 9, 12), BackgroundTransparency = 0.25, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 8, Visible = false, Active = true }, board)
local side = new("Frame", { BackgroundColor3 = C.win, BorderSizePixel = 0 }, body)
round(side, 10)

local SHAPES = {
	{ { 50, 34, 30, 30, 0, 0.5 }, { 50, 50, 36, 8, 0, 0.5 }, { 50, 64, 22, 30, 0, 0.3 }, { 50, 82, 54, 13, 0, 0.4 } },
	{ { 57, 58, 32, 48, 8, 0.35 }, { 42, 38, 50, 24, -28, 0.4 }, { 60, 30, 28, 32, 10, 0.4 }, { 60, 14, 9, 18, 14, 0.4 }, { 50, 83, 60, 13, 0, 0.4 } },
	{ { 50, 13, 13, 13, 0, 0.5 }, { 50, 37, 34, 42, 0, 0.5 }, { 50, 59, 42, 9, 0, 0.5 }, { 50, 69, 22, 20, 0, 0.2 }, { 50, 83, 60, 13, 0, 0.4 } },
	{ { 28, 21, 14, 18, 0, 0.1 }, { 50, 21, 14, 18, 0, 0.1 }, { 72, 21, 14, 18, 0, 0.1 }, { 50, 32, 58, 13, 0, 0.1 }, { 50, 55, 38, 40, 0, 0.1 }, { 50, 82, 62, 15, 0, 0.2 } },
	{ { 14, 27, 13, 13, 0, 0.5 }, { 32, 18, 13, 13, 0, 0.5 }, { 50, 14, 13, 13, 0, 0.5 }, { 68, 18, 13, 13, 0, 0.5 }, { 86, 27, 13, 13, 0, 0.5 }, { 23, 46, 10, 36, -25, 0.2 }, { 38, 40, 10, 42, -12, 0.2 }, { 50, 38, 10, 44, 0, 0.2 }, { 62, 40, 10, 42, 12, 0.2 }, { 77, 46, 10, 36, 25, 0.2 }, { 50, 64, 50, 22, 0, 0.3 }, { 50, 83, 62, 13, 0, 0.4 } },
	{ { 50, 17, 9, 28, 0, 0.1 }, { 50, 14, 24, 9, 0, 0.1 }, { 34, 46, 36, 34, 0, 0.5 }, { 66, 46, 36, 34, 0, 0.5 }, { 50, 60, 46, 26, 0, 0.2 }, { 50, 83, 62, 13, 0, 0.4 } },
}
local function piece(parent, p)
	local old = parent:FindFirstChild("Piece")
	if old then
		old:Destroy()
	end
	if p == 0 then
		return
	end
	local f = new("Frame", { Name = "Piece", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), ZIndex = 2 }, parent)
	local body2, edge = p > 0 and Color3.fromRGB(255, 255, 255) or Color3.fromRGB(38, 32, 36), p > 0 and Color3.fromRGB(30, 22, 25) or Color3.fromRGB(240, 226, 216)
	for pass = 1, 2 do
		local g = pass == 1 and (p > 0 and 6 or 4) or 0
		for _, z in ipairs(SHAPES[math.abs(p)]) do
			local o = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(z[1] / 100, z[2] / 100), Size = UDim2.fromScale((z[3] + g) / 100, (z[4] + g) / 100), Rotation = z[5], BackgroundColor3 = pass == 1 and edge or body2, BorderSizePixel = 0, ZIndex = pass + 1 }, f)
			new("UICorner", { CornerRadius = UDim.new(z[6], 0) }, o)
		end
	end
	if math.abs(p) == 2 then
		local o = new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.3), Size = UDim2.fromScale(0.07, 0.07), BackgroundColor3 = edge, BorderSizePixel = 0, ZIndex = 4 }, f)
		new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, o)
	end
end

local draw, sync, tap
local cells = {}
for i = 0, 63 do
	local x, y = i % 8, math.floor(i / 8)
	local b = new("TextButton", { Text = "", AutoButtonColor = false, BorderSizePixel = 0, Position = UDim2.fromScale(x / 8, y / 8), Size = UDim2.fromScale(1 / 8, 1 / 8) }, board)
	local mark = new("Frame", { Name = "Mark", BackgroundTransparency = 1, BorderSizePixel = 0, Size = UDim2.fromScale(1, 1), ZIndex = 1 }, b)
	local dot = new("Frame", { Name = "Dot", BackgroundColor3 = C.arrow, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Visible = false, ZIndex = 4 }, b)
	new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, dot)
	local text = label(b, "", 10, { Size = UDim2.new(1, -4, 1, -2), Position = UDim2.fromOffset(2, 1), Font = Enum.Font.GothamBold, ZIndex = 1, TextWrapped = false, TextYAlignment = y == 7 and Enum.TextYAlignment.Bottom or Enum.TextYAlignment.Top, TextXAlignment = y == 7 and Enum.TextXAlignment.Right or Enum.TextXAlignment.Left })
	cells[i] = { b = b, mark = mark, dot = dot, text = text, x = x, y = y }
	b.Activated:Connect(function()
		tap(cells[i].q)
	end)
end

local tabs, pages = {}, {}
local zoom = new("UIScale", { Scale = 1 }, win)
local lists = {}
local function canvas()
	for page, list in pairs(lists) do
		page.CanvasSize = UDim2.fromOffset(0, math.ceil(list.AbsoluteContentSize.Y / zoom.Scale) + 12)
	end
end
local strip = new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36) }, side)
for i, name in ipairs({ "Play", "Helper", "Review" }) do
	tabs[name] = button(strip, name, function()
		G.tab = name
		draw()
	end, { Size = UDim2.new(1 / 3, -4, 0, 32), Position = UDim2.new((i - 1) / 3, 2, 0, 3) })
	local page = new("ScrollingFrame", { BackgroundTransparency = 1, BorderSizePixel = 0, Position = UDim2.fromOffset(8, 42), Size = UDim2.new(1, -16, 1, -48), CanvasSize = UDim2.new(), ScrollBarThickness = 3, Visible = false }, side)
	lists[page] = new("UIListLayout", { Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, page)
	lists[page]:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(canvas)
	pages[name] = page
end
local state
local order = 0
local function put(o)
	order = order + 1
	o.LayoutOrder = order
	return o
end
local function flow(page)
	return put(label(page, "", 14, { AutomaticSize = Enum.AutomaticSize.Y, Size = UDim2.new(1, 0, 0, 20) }))
end
local function fresh(color)
	G.gen = G.gen + 1
	G.moves, G.sans, G.fens, G.ply, G.past, G.busy, G.sel, G.hint, G.note = {}, {}, { START }, 0, false, false, nil, nil, nil
	G.side, G.flip, G.over = color, color == -1, nil
	sync()
end
local says = flow(pages.Play)
local rival = put(button(pages.Play, "", function()
	G.free = not G.free
	G.level = G.free and #LEVELS or 4
	if G.past then
		draw()
	else
		sync()
	end
end))
local level = put(button(pages.Play, "", function()
	G.level = G.level % #LEVELS + 1
	draw()
end))
put(button(pages.Play, "Switch sides", function()
	G.side = -G.side
	G.flip = G.side == -1
	if G.past then
		draw()
	else
		sync()
	end
end))
put(button(pages.Play, "New game: I start", function()
	fresh(1)
end, { BackgroundColor3 = C.acc, TextColor3 = C.dark }))
local second = put(button(pages.Play, "New game: Stockfish starts", function()
	fresh(-1)
end))
put(button(pages.Play, "Take back", function()
	if G.past or #G.moves == 0 then
		return
	end
	local n = #G.moves
	repeat
		n = n - 1
	until n <= 0 or Chess.read(G.fens[n + 1]).turn == (G.free and -G.side or G.side)
	n = math.max(n, 0)
	while #G.moves > n do
		table.remove(G.moves)
		table.remove(G.sans)
		table.remove(G.fens)
	end
	G.ply, G.over, G.sel = n, nil, nil
	sync()
end))
local SIZES = { { "tiny", 0.72, 0.5 }, { "small", 0.72, 0.64 }, { "medium", 0.72, 0.82 }, { "large", 0.94, 1 } }
local fit, relayout = 2, nil
local sizer
sizer = put(button(pages.Play, "Hub size: small", function()
	fit = fit % #SIZES + 1
	sizer.Text = "Hub size: " .. SIZES[fit][1]
	relayout()
end))
put(button(pages.Play, "Flip the board", function()
	G.flip = not G.flip
	draw()
end))
put(button(pages.Helper, "Hint", function()
	G.hint = here()
	sync()
end, { BackgroundColor3 = C.acc, TextColor3 = C.dark }))
state = flow(pages.Play)
state.TextSize, state.TextColor3 = 12, C.dim
local toggles = {}
for _, t in ipairs({ { "arrows", "Best-move arrows" }, { "bar", "Show who is winning" }, { "coach", "Tell me my mistakes" } }) do
	toggles[t[1]] = { put(button(pages.Helper, t[2], function()
		G[t[1]] = not G[t[1]]
		sync()
	end)), t[2] }
end
local told = flow(pages.Helper)
local found = flow(pages.Review)
local go = put(button(pages.Review, "Review my last game", function() end, { BackgroundColor3 = C.acc, TextColor3 = C.dark }))
local walk = put(new("Frame", { BackgroundTransparency = 1, Size = UDim2.new(1, 0, 0, 36) }, pages.Review))
for i, t in ipairs({ { "First", -999 }, { "Back", -1 }, { "Next", 1 }, { "Last", 999 } }) do
	button(walk, t[1], function()
		if G.past or G.over then
			G.ply = math.clamp(G.ply + t[2], 0, #G.moves)
			draw()
		end
	end, { Size = UDim2.new(0.25, -4, 1, 0), Position = UDim2.new((i - 1) / 4, 2, 0, 0), TextSize = 13 })
end
local paste = put(round(new("TextBox", { BackgroundColor3 = C.up, TextColor3 = C.ink, PlaceholderText = "Or paste a finished game (PGN)", PlaceholderColor3 = C.dim, Text = "", TextSize = 13, Font = Enum.Font.Gotham, ClearTextOnFocus = false, TextWrapped = true, MultiLine = true, TextXAlignment = Enum.TextXAlignment.Left, TextYAlignment = Enum.TextYAlignment.Top, Size = UDim2.new(1, 0, 0, 60), BorderSizePixel = 0 }, pages.Review), 8))
local function load(text)
	local result = string.match(text, "%[Result%s+\"([^\"]+)\"%]") or string.match(text, "(%S+)%s*$")
	if result ~= "1-0" and result ~= "0-1" and result ~= "1/2-1/2" then
		return "I can only load finished games. The PGN must end with 1-0, 0-1 or 1/2-1/2."
	end
	if string.find(text, "%[FEN") then
		return "I can only load games from the normal starting position."
	end
	text = string.gsub(string.gsub(string.gsub(text, "%b[]", " "), "%b{}", " "), ";[^\n]*", " ")
	for _ = 1, 9 do
		text = string.gsub(text, "%([^()]*%)", " ")
	end
	text = string.gsub(string.gsub(text, "%d+%.+", " "), "%$%d+", " ")
	local s, list = Chess.read(START), {}
	for word in string.gmatch(text, "%S+") do
		if not (word == "1-0" or word == "0-1" or word == "1/2-1/2" or word == "*") then
			local want = string.gsub(string.gsub(word, "[+#!?]", ""), "0", "O")
			local hit
			for _, m in ipairs(Chess.legal(s)) do
				if string.gsub(Chess.san(s, m), "[+#]", "") == want then
					hit = m
				end
			end
			if not hit then
				return "I could not read the move " .. string.sub(word, 1, 12) .. "."
			end
			list[#list + 1] = hit
			Chess.make(s, hit)
		end
	end
	if #list == 0 then
		return "There are no moves in that."
	end
	G.gen = G.gen + 1
	G.moves, G.sans, G.fens, G.past, G.busy, G.sel, G.hint, G.over, G.flip = {}, {}, { START }, true, false, nil, nil, nil, false
	for _, m in ipairs(list) do
		push(m)
	end
	G.done = nil
	return nil
end
put(button(pages.Review, "Load pasted game", function()
	G.note = load(paste.Text) or "Game loaded. Press Review."
	draw()
end))
local log = flow(pages.Review)

local box
box = function(color)
	choose.Visible = false
	for _, o in ipairs(choose:GetChildren()) do
		o:Destroy()
	end
	if not color then
		return
	end
	choose.Visible = true
	for i, p in ipairs({ 5, 4, 3, 2 }) do
		local b = round(new("TextButton", { Text = "", BackgroundColor3 = C.dk, BorderSizePixel = 0, Position = UDim2.fromScale(0.08 + (i - 1) * 0.22, 0.41), Size = UDim2.fromScale(0.18, 0.18), ZIndex = 9 }, choose), 8)
		piece(b, p * color)
		b.Activated:Connect(function()
			local w = G.want
			box()
			if w then
				w(p)
			end
		end)
	end
end
local function human()
	return G.free and -G.side or G.side
end
local function mine()
	return not G.past and not G.over and not G.busy and G.ply == #G.moves
end
local function myturn()
	return mine() and Chess.read(here()).turn == G.side
end
local function play(m)
	push(m)
	G.sel = nil
	sync()
end
tap = function(q)
	if not mine() then
		return
	end
	local s = Chess.read(here())
	if G.sel and G.sel ~= q then
		local hits = {}
		for _, m in ipairs(Chess.legal(s)) do
			if m[1] == G.sel and m[2] == q then
				hits[#hits + 1] = m
			end
		end
		if #hits > 1 then
			local gen = G.gen
			G.want = function(p)
				for _, m in ipairs(hits) do
					if m[3] == p and gen == G.gen then
						return play(m)
					end
				end
			end
			return box(s.turn)
		elseif hits[1] then
			return play(hits[1])
		end
	end
	G.sel = s[q] ~= 7 and s[q] * s.turn > 0 and G.sel ~= q and q or nil
	draw()
end
local function arrow(uci, n)
	local function spot(q)
		local x, y = q % 10 - 1, 9 - math.floor(q / 10)
		if G.flip then
			x, y = 7 - x, 7 - y
		end
		return (x + 0.5) / 8, (y + 0.5) / 8
	end
	local x1, y1 = spot(Chess.square(uci))
	local x2, y2 = spot(Chess.square(string.sub(uci, 3, 4)))
	local dx, dy = x2 - x1, y2 - y1
	local len = math.sqrt(dx * dx + dy * dy)
	local turn = math.deg(math.atan2(dy, dx))
	local thick, clear = n == 1 and 0.022 or 0.012, n == 1 and 0.1 or 0.35
	local function line(x, y, long, angle)
		new("Frame", { AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(x, y), Size = UDim2.fromScale(long, thick), Rotation = angle, BackgroundColor3 = C.arrow, BackgroundTransparency = clear, BorderSizePixel = 0, ZIndex = 6 }, over)
	end
	line(x1 + dx / 2, y1 + dy / 2, len, turn)
	for k = -1, 1, 2 do
		local a = math.rad(turn + 180 + k * 40)
		line(x2 + math.cos(a) * 0.028, y2 + math.sin(a) * 0.028, 0.066, turn + k * 40)
	end
end
local KIND = { "an inaccuracy", "a mistake", "a blunder" }
draw = function()
	local fen = here()
	local s = Chess.read(fen)
	local v = value(G.ply + 1)
	local goes = {}
	if G.sel then
		for _, m in ipairs(Chess.legal(s)) do
			if m[1] == G.sel then
				goes[m[2]] = true
			end
		end
	end
	local last = G.moves[G.ply]
	local hot = Chess.check(s, s.turn) and s.at[s.turn]
	for _, c in pairs(cells) do
		local x, y = c.x + 1, c.y
		if G.flip then
			x, y = 9 - x, 7 - y
		end
		local q = (9 - y) * 10 + x
		c.q = q
		local dark = (x + y) % 2 == 0
		c.b.BackgroundColor3 = dark and C.dk or C.lt
		c.text.TextColor3 = dark and C.lt or C.dk
		c.text.Text = c.y == 7 and string.sub("abcdefgh", x, x) or c.x == 0 and tostring(8 - y) or ""
		local lit = q == G.sel or last and (last[1] == q or last[2] == q)
		c.mark.BackgroundColor3 = q == hot and Color3.fromRGB(255, 40, 40) or C.acc
		c.mark.BackgroundTransparency = q == hot and 0.25 or lit and (q == G.sel and 0.3 or 0.6) or 1
		c.dot.Visible = goes[q] or false
		c.dot.Size = s[q] ~= 0 and UDim2.fromScale(0.45, 0.45) or UDim2.fromScale(0.28, 0.28)
		c.dot.BackgroundTransparency = s[q] ~= 0 and 0.45 or 0.2
		if c.p ~= s[q] then
			c.p = s[q]
			piece(c.b, s[q])
		end
	end
	local best = v and v.best
	over:ClearAllChildren()
	if best and (myturn() and (G.arrows or G.hint == fen) or G.past and G.done) then
		for i, u in ipairs(myturn() and G.arrows and Fish.more[fen] or {}) do
			arrow(u, i + 1)
		end
		arrow(best, 1)
	elseif G.free and last and mine() then
		arrow(Chess.uci(last), 1)
	end
	bar.Visible = G.bar
	local w = v and chance(v.cp) / 100 or 0.5
	fill.Size = UDim2.fromScale(1, w)
	fill.Position = UDim2.fromScale(0, G.flip and 0 or 1 - w)
	local text = G.over or G.past and "Looking at a finished game." or G.busy and "Stockfish is thinking..." or not G.free and "Your move." or (#G.moves > 0 and "Play " .. G.sans[#G.sans] .. " in your game.\n" or "") .. (#G.moves > 0 and "Then" or "Friend starts:") .. " tap in your friend's move here."
	if G.level <= 3 and G.busy then
		text = "The bot is thinking..."
	end
	if hot and not G.over then
		text = text .. " Check!"
	end
	local help = ""
	if v and v.best and (mine() or G.past) then
		local a, who = math.abs(v.cp), v.cp > 0 and "White" or "Black"
		if G.bar then
			help = a > 9000 and who .. " can force checkmate." or a < 40 and "The game is level." or a < 120 and who .. " is slightly better." or a < 300 and who .. " is better." or who .. " is winning."
		end
		if myturn() and (G.arrows or G.hint == fen) then
			help = help .. "\nBest move: " .. Chess.san(s, Chess.find(s, v.best))
		end
	elseif mine() and G.hint == fen then
		help = "Thinking..."
	end
	if G.coach and not G.past and not G.free then
		for i = #G.moves, math.max(1, #G.moves - 1), -1 do
			local j = judge(i)
			if j and j.side == G.side and j.kind > 0 then
				help = help .. "\n" .. G.sans[i] .. " was " .. KIND[j.kind] .. ". " .. j.better .. " was better."
				break
			end
		end
	end
	says.Text = text .. (help ~= "" and "\n" .. help or "")
	told.Text = help
	rival.Text = G.free and "Mode: Stockfish plays for me" or "Mode: I play Stockfish"
	second.Text = G.free and "New game: my friend starts" or "New game: Stockfish starts"
	level.Text = "Strength: " .. LEVELS[G.level][1]
	state.Text = Fish.online == nil and "" or Fish.online and "Stockfish online" or "Stockfish not reachable, using a weaker backup"
	for k, t in pairs(toggles) do
		t[1].Text = t[2] .. (G[k] and ": on" or ": off")
		t[1].BackgroundColor3 = G[k] and C.arrow or C.up
	end
	for name, b in pairs(tabs) do
		b.BackgroundColor3 = name == G.tab and C.acc or C.win
		b.TextColor3 = name == G.tab and C.dark or C.dim
		pages[name].Visible = name == G.tab
	end
	local done = G.over or G.past
	go.Text = G.past and "Review this game" or "Review my last game"
	found.Text = G.note or done and "Ready to review." or "Finish a game, then review it here."
	local lines = {}
	for i, san in ipairs(G.sans) do
		local j = G.done and G.done[i]
		if i % 2 == 1 then
			lines[#lines + 1] = (i + 1) / 2 .. ". "
		end
		lines[#lines] = lines[#lines] .. (i == G.ply and "[" .. san .. "]" or san) .. (j and ({ "", "?!", "?", "??" })[j.kind + 1] or "") .. " "
	end
	log.Text = table.concat(lines, "  ")
end
sync = function()
	G.gen = G.gen + 1
	local gen = G.gen
	G.sel, G.note = nil, nil
	box()
	if not G.past then
		G.over, G.done = ending(), nil
	end
	G.busy = not G.past and not G.over and Chess.read(here()).turn ~= human()
	draw()
	if G.over or G.past then
		return
	end
	task.spawn(function()
		local fen = here()
		local helped = G.arrows or G.bar or G.coach or G.hint == fen
		if helped then
			Fish.ask(fen, 15)
			if gen ~= G.gen then
				return
			end
			draw()
		end
		if not G.busy then
			if G.arrows and myturn() then
				Fish.others(fen, function()
					return gen == G.gen
				end)
				if gen == G.gen then
					draw()
				end
			end
			return
		end
		local l = LEVELS[G.level]
		local t0 = os.clock()
		local r = l.fish and Fish.ask(fen, l.fish) or Mini.think(fen, 2, l.deep, l.noise)
		if not l.fish and os.clock() - t0 < 0.4 then
			task.wait(0.4)
		end
		if gen ~= G.gen then
			return
		end
		push(Chess.find(Chess.read(fen), r.best))
		sync()
	end)
end
local function review()
	if not (G.over or G.past) or G.reading or #G.moves == 0 then
		return
	end
	G.reading = true
	local gen = G.gen
	for i = 1, #G.fens do
		G.note = "Checking " .. i .. " of " .. #G.fens .. "..."
		found.Text = G.note
		if not ending(i) then
			Fish.ask(G.fens[i], 12)
			task.wait(0.35)
		end
		if gen ~= G.gen then
			G.reading = false
			return
		end
	end
	G.reading, G.done, G.past = false, {}, true
	local out = {}
	for i = 1, #G.moves do
		G.done[i] = judge(i) or false
	end
	for _, side2 in ipairs({ 1, -1 }) do
		local n, sum, k = 0, 0, { 0, 0, 0 }
		for i = 1, #G.moves do
			local j = G.done[i]
			if j and j.side == side2 then
				n, sum = n + 1, sum + math.clamp(103.1668 * math.exp(-0.04354 * j.drop) - 3.1669, 0, 100)
				if j.kind > 0 then
					k[j.kind] = k[j.kind] + 1
				end
			end
		end
		out[#out + 1] = string.format("%s: %d%% accuracy, %d blunders, %d mistakes", side2 == 1 and "White" or "Black", n > 0 and math.floor(sum / n + 0.5) or 0, k[3], k[2])
	end
	G.note = table.concat(out, "\n")
	draw()
end
go.Activated:Connect(function()
	task.spawn(review)
end)

local closed = false
local function layout()
	local v = gui.AbsoluteSize
	if v.X < 100 or v.Y < 100 then
		v = Vector2.new(800, 380)
	end
	local touch = Input.TouchEnabled
	local size
	local z = SIZES[fit][2]
	if v.Y > v.X then
		size = math.floor(math.min(v.X * math.min(z + 0.06, 0.96) - 34, v.Y * 0.55, 620 * z))
		win.Size = UDim2.fromOffset(size + 34, math.floor(math.min(size + 60 + 270 * z, v.Y * 0.88)))
		top.Position, top.Size = UDim2.new(), UDim2.new(1, 0, 0, 38)
		board.Position = UDim2.fromOffset(24, 40)
		side.Position, side.Size = UDim2.fromOffset(8, size + 48), UDim2.new(1, -16, 1, -size - 56)
	else
		size = math.floor(math.min(v.Y * (touch and z or z * 0.85) - 16, v.X * 0.6, (touch and 620 or 520) * z))
		local wide = math.floor(math.clamp(v.X * 0.9 - size - 42, 200, (touch and 340 or 280) * math.max(z, 0.74)))
		win.Size = UDim2.fromOffset(size + wide + 42, size + 16)
		top.Position, top.Size = UDim2.fromOffset(size + 32, 2), UDim2.fromOffset(wide + 8, 38)
		board.Position = UDim2.fromOffset(24, 8)
		side.Position, side.Size = UDim2.fromOffset(size + 34, 42), UDim2.fromOffset(wide, size - 34)
	end
	zoom.Scale = SIZES[fit][3]
	canvas()
	board.Size = UDim2.fromOffset(size, size)
	bar.Position, bar.Size = board.Position - UDim2.fromOffset(16, 0), UDim2.fromOffset(10, size)
end
relayout = layout
local cut
local links = {}
local ball = new("TextButton", { Text = "\240\159\144\159", TextSize = 23, Font = Enum.Font.GothamBold, TextColor3 = C.ink, BackgroundColor3 = C.arrow, BorderSizePixel = 0, AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.new(0, 60, 0.4, 0), Size = UDim2.fromOffset(42, 42), Visible = false }, gui)
new("UICorner", { CornerRadius = UDim.new(0.5, 0) }, ball)
new("UIStroke", { Color = C.ink, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, ball)
local moved = false
local function show(open)
	win.Visible, ball.Visible = open, not open
end
button(top, "-", function()
	show(false)
end, { Size = UDim2.fromOffset(34, 28), Position = UDim2.new(1, -78, 0, 5) })
ball.Activated:Connect(function()
	if not moved then
		show(true)
	end
end)
button(top, "X", function()
	cut()
end, { Size = UDim2.fromOffset(34, 28), Position = UDim2.new(1, -40, 0, 5) })
cut = function()
	if closed then
		return
	end
	closed = true
	G.gen = G.gen + 1
	for _, l in ipairs(links) do
		l:Disconnect()
	end
	gui:Destroy()
end
links[4] = gui.AncestryChanged:Connect(function(_, parent)
	if parent == nil and not closed then
		closed = true
		G.gen = G.gen + 1
		for i = 1, 3 do
			links[i]:Disconnect()
		end
		if (again or 0) < 5 then
			task.delay(1, build, (again or 0) + 1)
		end
	end
end)
local hold
for _, o in ipairs({ top, ball }) do
	o.InputBegan:Connect(function(i)
		if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
			moved = false
			hold = { i.Position, o == top and win.Position or ball.Position, i, o == top and win or ball }
		end
	end)
end
links[1] = Input.InputChanged:Connect(function(i)
	if hold and (i.UserInputType == Enum.UserInputType.MouseMovement or i == hold[3]) then
		local d, p = i.Position - hold[1], hold[2]
		moved = moved or math.abs(d.X) + math.abs(d.Y) > 10
		if moved then
			hold[4].Position = UDim2.new(p.X.Scale, p.X.Offset + d.X, p.Y.Scale, p.Y.Offset + d.Y)
		end
	end
end)
links[2] = Input.InputEnded:Connect(function(i)
	if hold and (i == hold[3] or i.UserInputType == Enum.UserInputType.MouseButton1) then
		hold = nil
	end
end)
links[3] = gui:GetPropertyChangedSignal("AbsoluteSize"):Connect(layout)
layout()
sync()
if not again then
	tell("Chess hub is open.")
end
end, function(e)
	warn("Chess hub: " .. tostring(e))
	tell("Error: " .. string.sub(tostring(e), 1, 180))
end)
end
build()
