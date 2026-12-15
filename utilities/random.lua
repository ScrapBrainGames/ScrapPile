--- Random functions
local random = {}

-- Spin the randomizer
math.randomseed(os.time())

---Choose a single item from a list, passed in as args.
---@param ... any	Any number of args of any type
---@return any x	A single item from the args, chosen at random
random.choose = function(...)
	local vars = { ... }
	if #vars > 0 then return vars[math.random(#vars)] end
end

---Random number in range [a,b)
---@param a number
---@param b number
---@return number x A number greater than or equal to `a` and less than `b`
random.range = function(a, b)
	return a + math.random() * (b - a)
end

---Random boolean
---@param p number?	The probability of returning `true`, or default to 0.5
---@return boolean
random.coin = function(p)
	p = p or 0.5
	return (math.random() < p)
end

---Random sign (1 or -1)
---@param p number?	The probability of returning positive 1, or default to 0.5
---@return number sign 1 or -1
random.sign = function(p)
	p = p or 0.5
	return (math.random() < p) and 1 or -1
end

---Random 2D vector (vector3 with z = 0)
---@param scale? number
---@return vector3 v A vector3 with x and y in (-scale, scale)
random.vector2 = function(scale)
	scale = scale or 1
	return vmath.vector3(
		scale * math.random() * random.sign(),
		scale * math.random() * random.sign(),
		0
	)
end

return random
