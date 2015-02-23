A TileLayer is a layer containing tiles to be drawn. A TileLayer is an 
extension of the [[Grid]] class and has all of the same functions. 

------------------------------------------------------------------------

##Public
###Data
**TileLayer.name** (`default: "Unnamed Layer"`)    
The name of the TileLayer. 

**TileLayer.map** (`Map`)  
The [[Map]] that the TileLayer belongs to.

**TileLayer.opacity** (`default: 1`)    
The opacity of the layer. 1 = 100%. This is blended into the current 
alpha.

**TileLayer.properties** (`default: {}`)    
The properties of the layer set in Tiled.

**TileLayer.visible** (`default: true`)     
If falsy then the layer will not be drawn.

**TileLayer.ox** (`default: 0`)     
The horizontal offset of the layer. Note that the draw range is affected 
by the offset.

**TileLayer.oy** (`default: 0`)     
The vertical offset of the layer. Note that the draw range is affected 
by the offset.

**TileLayer.cells**
A 2D array containing references to tiles. To access a tile, one would 
do `tilelayer.cells[tx][ty]`.

------------------------------------------------------------------------

###Functions  
**TileLayer:new** (`map, args`)  
Return a new [[TileLayer]] object. `args` is an optional table 
for optional arguments. The default values are below: 

````lua
args = {
	name      = 'Unnamed Layer',
	opacity   = 1,
	visible   = true,
	properties= {},
	ox        = 0,
	oy        = 0,
}
````

**TileLayer:clear** ()  
Clear all tiles from the layer.

**TileLayer:setTile** (`tx, ty, tile, flipbits`)   
Set the [tile](Tile) to be drawn at tile coordinates `tx, ty`. `flipbits` 
is an optional number argument for tile flipping. Bit 0 is the diagonal 
flag. Bit 1 is the vertical flag. Bit 2 is the horizontal flag.

**TileLayer:flipTile** (`tx, ty, flipX, flipY`)  
Flip a tile from its current orientation. Pass `true` to flip. Pass `false` 
or `nil` to leave as is.

**TileLayer:rotateTile** (`tx, ty, amount`)  
Rotate a tile by a certain `amount`. The amount must be an integer and 
greater than or equal to `0`. Each amount is equal to 90 degrees.

**TileLayer:resetTileOrientation** (`tx, ty`)  
Reset the orientation (flip and rotation) of a tile.

**TileLayer:isoRectangle** (`vx, vy, vx2, vy2`)  
Return an iterator that iterates through all isometric tiles within the 
viewing range:

````lua
for tx,ty,tile in TileLayer:isoRectangle(0,0, 800,600) do
	-- do stuff
end
````

**TileLayer:draw**(`x, y`)  
Draw the [[TileLayer]].

**tilelayer** (`tx, ty`)  
This is a shortcut for **TileLayer:get**.