--- Random functions
local random = {}

-- Spin the randomizer
math.randomseed(os.time())

---Choose from a set
---@param ... any
---@return any
random.choose = function(...)
	local vars = { ... }
	if #vars > 0 then return vars[math.random(#vars)] end
end

random.range = function(a, b)
	return a + math.random() * (b - a)
end

random.coin = function(p)
	p = p or 0.5
	return (math.random() < p)
end

return random
