A TileLayer is a collection of tiles to be drawn. It is an extension of the [[Grid]] class and has all of the same functions. It uses the grid functions to store and operate on the tiles it contains. See [[Basic Operations]] for more information.

##Public
###Data
**TileLayer.name** (`default: nil`)    
The name of the TileLayer. TileLayers are indexed by their name in the [[Map]].

**TileLayer.map** (`default: nil`)    
The [[Map]] that the TileLayer belongs to.

**TileLayer.opacity** (`default: 1`)    
The opacity of the layer. 1 = 100%. This is blended into the current alpha.

**TileLayer.properties** (`default: {}`)    
The properties of the layer set in Tiled.

**TileLayer.visible** (`default: true`)     
If false then the layer will not be drawn.

**TileLayer.useSpritebatch** (`default: nil`)    
If true then the layer is rendered with sprite batches. If false then the layer will not use sprite batches. If nil then map.useSpriteBatch will be used. Note that using sprite batches will break the draw order when using multiple tilesets on the same layer. Using Map.drawAfterTile is also not possible. Sprite batches support is also not available on some hardware. This can be set with the [ATL property](ATL Proprties) atl`drawObjects.

**TileLayer.parallaxX** (`default: 1`)     
The speed at which the layer moves horizontally. 1 = 100%. This can be set with the [ATL property](ATL Proprties) atl`parallaxX.

**TileLayer.parallaxY** (`default: 1`)     
The speed at which the layer moves vertically. 1 = 100%. This can be set with the [ATL property](ATL Proprties) atl`parallaxY.

**TileLayer.offsetX** (`default: true`)     
The horizontal offset of the layer. This can be set with the [ATL property](ATL Proprties) atl`offsetX.

**TileLayer.offsetY** (`default: true`)     
If false then the layer will not be drawn. This can be set with the [ATL property](ATL Proprties) atl`offsetY.

**TileLayer.class** (`default: "TileLayer"`)  
The class name

###Functions  
**TileLayer:new** (`map, name, opacity, prop`)  
Draws the TileLayer.

**TileLayer:newAfterTileFunction** (`funct, ...`)  
Calls the function immediately after a tile has been drawn. The layer, the tile position in the layer, and then drawing location of the tile
will be passed as arguments to the function as well as any extra arguments to this function. In otherwords, the function call will 
be:  `````lua funct(layer, tilePositionX, tilePositionY, tileDrawX, tileDrawY, ...) `````

**TileLayer:clearAfterTileFunction** ()  
Clears the after tile function and arguments

**TileLayer:draw**()  
Draws the TileLayer.

##Private
###Data
**TileLayer.`redraw** (`default: true`)  
If this is true then the sprite batches need to be redrawn.

**TileLayer.`tileRange** (`default: {0,0,0,0}`)  
Keeps track of the range of viewable tiles. 

**TileLayer.`previosuTileRange** (`default: {0,0,0,0}`)  
The tile range in last draw callback. This is compared to the current tile range. If there are any changes then sprite batches must be redrawn.

**TileLayer.`batches** (`default: {}`)  
Stores sprite batches for each [[TileSet]].

**TileLayer.`flippedTiles** (`default: [[Grid]]`)  
Stores the flipped tile locations.

**TileLayer.`afterTileFunctions** (`default: [[Grid]]`)  
Stores functions passed by TileLayer.drawAfterTile.

**TileLayer.`previousUseSpriteBatch** (`default: false`)  
The previous value of TileLayer.useSpriteBatch. This is used to detect any changes to the value. If there are any changes then sprite batches are redrawn.

###Functions
**TileLayer.`populate** (`t`)  
Creates the tileData from a table containing each tile id in sequential order from left-to-right, top-to-bottom.

***
###See Also
[[Tile]]  
[[TileSet]]  
[[Map]]  
[[Home]]