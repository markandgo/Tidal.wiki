##Public
###Data
**Map.name** (_default: ""_)    
The name of the map.

**Map.width**  (_default: 0_)  
The width of the map in tiles.

**Map.height**  (_default: 0_)  
The height of the map in tiles.

**Map.tileWidth**  (_default: 0_)  
The uniform width of tiles in pixels

**Map.tileHeight** (_default: 0_)  
The uniform height of tiles in pixels.

**Map.orientation** (_default: "orthogonal"_)  
The orientation of the map. Can either be "orthogonal" or "isometric".

**Map.properties** (_default: {}_)  
The properties of the map set in Tiled.

**Map.useSpriteBatch** (_default: false_) 
If true then all tile layers will be rendered with sprite batches.
 
**Map.tileLayers** (_default: {}_)  
The [TileLayers](TileLayer) in the map indexed by name.

**Map.objectLayers** (_default: {}_)  
The [ObjectLayers](ObjectLayer) in the map index by name.

**Map.tilesets** (_default: {}_)  
The [TileSets](TileSet) in the map indexed by filename.

**Map.tiles** (_default: {}_)  
The [Tiles](Tile) in the map indexed by id.

**Map.drawList** (_default: {}_)  
A list of things the map draws when Map.draw() is called. By default this is just the object and tile layers. 

**Map.drawRange** (_default: {}_)  
The draw range of the map in pixels. Structured as {X, Y, Width, Height}. Use this to limit

**Map.drawObjects** (_default: {}_)  

###Functions
**Map:new** (_name, width, height, tileWidth, tileHeight, orientation, properties_)  
**Map:updateTiles** ()  
**Map:newTileSet** (_img, name, tilew, tileh, width, height, firstgid, space, marg, tprop_)  
**Map:newTileLayer** (_name, opacity, prop, draw_)  
**Map:newObjectLayer** (_name, color, opacity, prop, draw_)  
**Map:forceRedraw** ()  
Normally sprite batches are only redrawn when the viewable tiles change. You can call this to force redraw them.

**Map:draw** ()  
**Map:drawPosition** (_item_)  
**Map:fromIso** (_x, y_)
**Map:toIso** (_x, y_)
**Map:setDrawRange** (_x, y, w, h_)  
**Map:getDrawRange** ()  
**Map:autoDrawRange** (_tx, ty, scale, pad_)  

##Private
###Data
**Map._widestTile** (_default: 0_)  
The width of the widest tile on the map.

**Map._highestTile** (_default: 0_)  
The height of the tallest tile on the map

**Map._tileRange** (_default: {}_)  
A table holding the tile range which is the range of displayed tiles. Similar to map.drawRange except that is for displayed pixels.

**Map._previousTileRange** (_default: {}_)  
The tile range from the last call to Map._updateTileRange. This is used to see if there has been a change in the tile range. If there's a change then sprite batches must be drawn.

**Map._specialRedraw** (_default: true_)  
If true when the tile layers are drawn then they will redraw sprite batches.

**Map._forceSpecialRedraw** (_default: false_)  
If true then then special redraw will be force for the next Map.updateTileRange call.

**Map._previousUseSpriteBatch** (_default: false_)  
The previous Map.useSpriteBatch value. If this changed then sprite batches will be redrawn.

###Functions
**Map._updateTileRange** ()  

***
###See Also
[[Loader]]  
[[Tile]]  
[[TileSet]]    
[[TileLayer]]  
[[ObjectLayer]]  
[[Home]]  