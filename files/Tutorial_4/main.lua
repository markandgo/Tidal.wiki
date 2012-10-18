
----------------------------------------------------------------------------------------------------
-- TUTORIAL 1
----------------------------------------------------------------------------------------------------

-- Get Advanced Tiled Loader
local ATL = require("AdvTiledLoader") 

--  Set maps/ as the base directory for map loading
ATL.Loader.path = 'maps/'

-- Use the loader to load the map
local map = ATL.Loader.load("desert.tmx") 

-- Draw the map
function love.draw() map:draw() end

----------------------------------------------------------------------------------------------------
-- TUTORIAL 2
----------------------------------------------------------------------------------------------------

-- Define the translation
local tx, ty = 0, 0

-- Move the camera
function love.update(dt)
	if love.keyboard.isDown("up") then ty = ty + 250*dt end
	if love.keyboard.isDown("down") then ty = ty - 250*dt end
	if love.keyboard.isDown("left") then tx = tx + 250*dt end
	if love.keyboard.isDown("right") then tx = tx - 250*dt end
end

-- Redefine love.draw to include the camera features
function love.draw()
	
	-- Apply the translation
	love.graphics.translate( math.floor(tx), math.floor(ty) )
	
	-- Set the draw range. Setting this will significantly increase drawing performance.
	map:autoDrawRange( math.floor(tx), math.floor(ty), 1, pad)
	
	-- Draw the map
	map:draw()
	
end
  
-- Save the tiles
local greenBush = map("Ground")(0,12)
local brownBush = map("Ground")(1,13)

-- Swap the tiles
map("Ground"):set(0,12, brownBush)
map("Ground"):set(1,13, greenBush)

-- Go through each tile and store the ones that have names
local tiles = {}
for id, tile in pairs(map.tiles) do
	if tile.properties.name then
		tiles[tile.properties.name] = tile
	end
end

-- Go through each tile and swap the brown and green bushes
for x, y, tile in map("Ground"):iterate() do
	if tile.properties.name == "Green Bush" then
		map("Ground"):set(x, y, tiles["Brown Bush"])
	elseif tile.properties.name == "Brown Bush" then
		map("Ground"):set(x, y, tiles["Green Bush"])
	end
end

----------------------------------------------------------------------------------------------------
-- TUTORIAL 3
----------------------------------------------------------------------------------------------------

-- Shortcut to the layer
local layer = map("Objects")

-- Create an object conversion function that will convert the player object into a custom one.
local function convertPlayer(playerOld)
	local player = {x = playerOld.x, y = playerOld.y}
	player.name = "player"
	player.image = love.graphics.newImage("guy.png") 
	player.height = player.image:getHeight()
	player.quad = love.graphics.newQuad(0,0,32,64,256,64)
	function player:draw() 
		love.graphics.drawq(self.image, self.quad, self.x, self.y - self.height + 20) 
	end
 	return player
end

-- Convert the object layer into a custom layer. Pass the conversion function.
layer:toCustomLayer(convertPlayer)

-- Custom layer draw function
function layer:draw()
	for k,obj in pairs(self.objects) do
		obj:draw()
	end
end

-- Find the player object
local player
for i  = 1, #layer.objects do
	if layer.objects[i].name == "player" then
		player = layer.objects[i]
	end
end

-- Custom keypressed function. Move the player
function layer:keypressed(k)
	if k == "w" then player.y = player.y - map.tileHeight end
	if k == "a" then player.x =  player.x - map.tileWidth end
	if k == "d" then player.x = player.x + map.tileWidth end
	if k == "s" then player.y = player.y + map.tileHeight end
end

-- Forward the keypressed event
function love.keypressed(...)
	map:callback("keypressed", ...)
end

----------------------------------------------------------------------------------------------------
-- TUTORIAL 4
----------------------------------------------------------------------------------------------------

-- Define the direction the player is facing
player.facing = "down"
player.quads = {
	down = 		love.graphics.newQuad(0,0,32,64,256,64),
	left = 	love.graphics.newQuad(64,0,32,64,256,64),
	up = 		love.graphics.newQuad(128,0,32,64,256,64),
	right = 		love.graphics.newQuad(192,0,32,64,256,64),
}

-- Create a grid
local blocked = ATL.Grid:new()

-- Mark the blocked tiles
for x, y, tile in map("Ground"):iterate() do
	if tile.properties.obstacle then
		blocked:set(x, y, true)
	end
end

-- Convert the player coordiants to be measured in tiles instead of pixels.
player.x = math.floor(player.x / map.tileWidth)
player.y = math.floor(player.y / map.tileHeight)

-- Redefine the player draw function to account for direction and new coordinants.
function player:draw()
	love.graphics.drawq(self.image, self.quads[self.facing], self.x * map.tileWidth, 
						self.y * map.tileHeight - self.height + 20) 
end

-- Define a movement function for the player that checks for blocked tiles
function player:move(x,y)
	if not blocked(player.x + x, player.y + y) then
		self.x = self.x + x
		self.y = self.y + y
		if x > 0 then self.facing = "left" end
		if x < 0 then self.facing = "right" end
		if y < 0 then self.facing = "up" end
		if y > 0 then self.facing = "down" end
	end
end

-- Redefine the keypressed callback to use our movement function and change the direction
-- the player is facing
function layer:keypressed(k)
	if k == "w" then player:move(0,-1) self.facing = "up" end
	if k == "a" then player:move(-1,0) self.facing = "left" end
	if k == "d" then player:move(1,0) self.facing = "right" end
	if k == "s" then player:move(0,1) self.facing = "down" end
end


