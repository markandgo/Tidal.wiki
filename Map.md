A map is returned after using the [[Loader]] to load a tmx file. Maps are made up of [Tiles](Tile), [TileLayers](TileLayer), [TileSets](TileSet), [Objects](Object), and [ObjectLayers](ObjectLayers).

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
 
**Map.layers** (_default: {}_)  
The [TileLayers](TileLayer), [ObjectLayers](ObjectLayer), and [CustomLayers](CustomLayer) in the map indexed by name.

**Map.tilesets** (_default: {}_)  
The [TileSets](TileSet) in the map indexed by filename.

**Map.tiles** (_default: {}_)  
The [Tiles](Tile) in the map indexed by id.

**Map.layerOrder** (_default: {}_)  
A list of the layers in the map in the order they are drawn.

**Map.drawRange** (_default: {}_)  
The draw range of the map in pixels. Structured as {X, Y, Width, Height}. Use this to limit the drawing of tile and object layers to what you see on the screen. Using drawRange is important for performance, especially on large maps.

**Map.drawObjects** (_default: true_)  
If this is true then [ObjectLayers](ObjectLayers) will be drawn.

**Map.class** (_default: "Map"_)  
The class name  

###Functions
**Map:new** (_name, width, height, tileWidth, tileHeight, orientation, properties_)  
Creates a new empty map and returns it. Most likely you'll want to [Load](Loader) a map instead.

**Map:updateTiles** ()  
This will cut the [Tiles](Tile) out of [TileSets](TileSets) and add them to Map. This needs to be called when a TileSet changes or is added. Unless you are manually adding TileSets then you shouldn't have to worry about this. Done automatically when a map is [loaded](Loader).

**Map:newTileSet** (_img, name, tilew, tileh, width, height, firstgid, space, marg, tprop_)  
Creates a new [[TileSet]] and adds it to the map.

**Map:newTileLayer** (_name, opacity, properties, position_)  
Creates a new [[TileLayer]] and adds it to the map.

**Map:newObjectLayer** (_name, color, opacity, properties, position_)  
Creates a new [[ObjectLayer]] and adds it to the map.

**Map:newCustomLayer** (_name, position, layer_)  
Creates a new [[CustomLayer]] and adds it to the map.

**Map:forceRedraw** ()  
Normally sprite batches are only redrawn when the viewable tiles change. You can call this to force them to redraw.

**Map:callback** (_name, ..._)  
Forwards a callback to all layers inside layerOrder. If a layer has a function with the same name as the callback then it will be triggered. The most common callback is draw but other callbacks can be used to give functionality to custom layers. 

**Map:draw** ()  
Draws the map. This is just a shortcut for Map:callback("draw").

**Map:drawPosition** (_item_)  
Returns the position of the _item_ inside the Map.drawList. Returns nil if it can't be found.

**Map:fromIso** (_x, y_)
Turns an isometric location into a world location. The unit length for isometric tiles is always the map's tileHeight. This is both for width and height.

**Map:toIso** (_x, y_)
Turns a world location into an isometric location.

**Map:setDrawRange** (_x, y, w, h_)  
Sets the draw range.

**Map:getDrawRange** ()  
Returns the draw range.

**Map:autoDrawRange** (_tx, ty, scale, pad_)  
Automatically sets the draw range given the _scale_ and translation (_tx, ty_) of the view.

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

**Map._redraw** (_default: true_)  
If true when the tile layers are drawn then they will redraw sprite batches.

**Map._forceRedraw** (_default: false_)  
If true then then special redraw will be force for the next Map.updateTileRange call.

**Map._previousUseSpriteBatch** (_default: false_)  
The previous Map.useSpriteBatch value. If this changed then sprite batches will be redrawn.

###Functions
**Map._updateTileRange** ()  
This updates the Map._tileRange, Map._previousTileRange, and Map._specialRedraw. It is called right before the map draws.

***
###See Also
[[Loader]]  
[[Tile]]  
[[TileSet]]    
[[TileLayer]]  
[[ObjectLayer]]  
[[Home]]  