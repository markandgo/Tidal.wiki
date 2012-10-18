A TileLayer is a collection of tiles to be drawn. It is an extension of the [[Grid]] class and has all of the same functions. It uses the grid functions to store and operate on the tiles it contains. See [[Basic Operations]] for more information.

##Public
###Data
**TileLayer.name** (_default: nil_)    
The name of the TileLayer. TileLayers are indexed by their name in the [[Map]].

**TileLayer.map** (_default: nil_)    
The [[Map]] that the TileLayer belongs to.

**TileLayer.opacity** (_default: 1_)    
The opacity of the layer. 1 = 100%. This is blended into the current alpha.

**TileLayer.properties** (_default: {}_)    
The properties of the layer set in Tiled.

**TileLayer.visible** (_default: true_)     
If false then the layer will not be drawn.

**TileLayer.useSpritebatch** (_default: nil_)    
If true then the layer is rendered with sprite batches. If false then the layer will not use sprite batches. If nil then map.useSpriteBatch will be used. Note that using sprite batches will break the draw order when using multiple tilesets on the same layer. Using Map.drawAfterTile is also not possible. Sprite batches support is also not available on some hardware. This can be set with the [ATL property](ATL Proprties) atl_drawObjects.

**TileLayer.parallaxX** (_default: 1_)     
The speed at which the layer moves horizontally. 1 = 100%. This can be set with the [ATL property](ATL Proprties) atl_parallaxX.

**TileLayer.parallaxY** (_default: 1_)     
The speed at which the layer moves vertically. 1 = 100%. This can be set with the [ATL property](ATL Proprties) atl_parallaxY.

**TileLayer.offsetX** (_default: true_)     
The horizontal offset of the layer. This can be set with the [ATL property](ATL Proprties) atl_offsetX.

**TileLayer.offsetY** (_default: true_)     
If false then the layer will not be drawn. This can be set with the [ATL property](ATL Proprties) atl_offsetY.

**TileLayer.class** (_default: "TileLayer"_)  
The class name

###Functions  
**TileLayer:new** (_map, name, opacity, prop_)  
Draws the TileLayer.

**TileLayer:clearAfterTile** ()  
Clears the functions that happen after a tile has been drawn.

**TileLayer:drawAfterTile** (_h, w, funct_)  
Calls the function immediately after a tile has been drawn. Two parameters are passed to it, which is the drawing x and y location of the tile.

**TileLayer:draw**()  
Draws the TileLayer.

##Private
###Data
**TileLayer._redraw** (_default: true_)  
If this is true then the sprite batches need to be redrawn.

**TileLayer._tileRange** (_default: {0,0,0,0}_)  
Keeps track of the range of viewable tiles. 

**TileLayer._previosuTileRange** (_default: {0,0,0,0}_)  
The tile range in last draw callback. This is compared to the current tile range. If there are any changes then sprite batches must be redrawn.

**TileLayer._batches** (_default: {}_)  
Stores sprite batches for each [[TileSet]].

**TileLayer._flippedTiles** (_default: [[Grid]]_)  
Stores the flipped tile locations.

**TileLayer._afterTileFunctions** (_default: [[Grid]]_)  
Stores functions passed by TileLayer.drawAfterTile.

**TileLayer._previousUseSpriteBatch** (_default: false_)  
The previous value of TileLayer.useSpriteBatch. This is used to detect any changes to the value. If there are any changes then sprite batches are redrawn.

###Functions
**TileLayer._populate** (_t_)  
Creates the tileData from a table containing each tile id in sequential order from left-to-right, top-to-bottom.

***
###See Also
[[Tile]]  
[[TileSet]]  
[[Map]]  
[[Home]]