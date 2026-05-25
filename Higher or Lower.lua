--[[
		File: Higher or Lower.lua
		Created By: Henry King
		Date Created: 5/19/2026
		Updated: 5/25/2026
		Version: 1.1
]]--
print("Welcome to Higher or Lower!")

local seed = os.time() + os.clock() * 1000000
print("Seed: "..seed)
math.randomseed(seed)

local lives = 10
local randomNumber = math.random(1, 50)

while lives > 0 do
	if lives == 1 then
		print("You have "..lives.." life left. Guess the number!")
	else
		print("You have "..lives.." lives left. Guess the number!")
	end
	
	lives = lives - 1
	
	local guess = tonumber(io.read())

	if guess == randomNumber then
		print("Correct! You win! Yay! :D")
		break
	elseif lives <= 0 then
		print("You died. Oops. :(")
		break
	elseif guess < randomNumber then
		print("Higher!")
	elseif guess > randomNumber then
		print("Lower!")
	end
end

io.read()
