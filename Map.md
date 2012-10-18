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
If true then all tile layers will be rendered with sprite batches. Can be set with the map property [atl_useSpriteBatch](ATL Properties).

**Map.visible** (_default: true_)     
If false then the map will not be drawn.

**Map.drawObjects** (_default: true_)  
If this is true then [ObjectLayers](ObjectLayers) will be drawn. The default value can be set from
Loader.drawObjects or the map property [atl_drawObjects](ATL Properties).

**Map.viewX** (_default: 0_)     
The x coordinant for the top-left of the viewable area. Can be set with the map property [atl_viewX](ATL Properties).

**Map.viewY** (_default: 0_)     
The x coordinant for the top-left of the viewable area. Can be set with the map property [atl_viewY](ATL Properties).

**Map.viewW** (_default: love.graphics.getWidth()_)     
The width of the viewable area. Can be set with the map property [atl_viewW](ATL Properties).

**Map.viewH** (_default: love.graphics.getHeight()_)     
The height of the viewable area. Can be set with the map property [atl_viewH](ATL Properties).

**Map.viewScaling** (_default: 1_)     
The scaling of the view. 1 = 100% size. Can be set with the map property [atl_viewScaling](ATL Properties).

**Map.viewPadding** (_default: true_)     
The padding around the view area. Use this if for some reason you can see parts of the map not being drawn. Can be set with the map property [atl_viewPadding](ATL Properties).

**Map.offsetX** (_default: true_)     
The horizontal offset for the map. Can be set with the map property [atl_offsetX](ATL Properties).

**Map.offsetY** (_default: true_)     
The vertical offset for the map. Can be set with the map property [atl_offsetY](ATL Properties).
 
**Map.layers** (_default: {}_)  
The [TileLayers](TileLayer), [ObjectLayers](ObjectLayer), and [CustomLayers](CustomLayer) in the map indexed by name.

**Map.tilesets** (_default: {}_)  
The [TileSets](TileSet) in the map indexed by filename.

**Map.tiles** (_default: {}_)  
The [Tiles](Tile) in the map indexed by id.

**Map.layerOrder** (_default: {}_)  
A list of the layers in the map in the order they are drawn.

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

**Map:layerPosition** (_layer_)  
Returns the position of the _layer_ inside the Map.drawList. Returns nil if it can't be found.

**Map:swapLayers** (_layer1, layer2_)  
Swaps the position of two layers inside Map.layerPosition

**Map:removeLayer** (_layer_)  
Removes a layer completely from the map.

**Map:fromIso** (_x, y_)
Turns an isometric location into a world location. The unit length for isometric tiles is always the map's tileHeight. This is both for width and height.

**Map:toIso** (_x, y_)
Turns a world location into an isometric location.

**Map:setDrawRange** (_x, y, w, h_)  
Sets the draw range.

**Map:autoDrawRange** (_tx, ty, scale, pad_)  
Automatically sets the draw range given the _scale_ and translation (_tx, ty_) of the view.

**Map:getDrawRange** ()  
Returns the draw range.

**Map:__call** (_layerName_)
Calling the map like a function with a layer name as a parameter will return that layer.

##Private
###Data
**Map._widestTile** (_default: 0_)  
The width of the widest tile on the map.

**Map._highestTile** (_default: 0_)  
The height of the tallest tile on the map

**Map._forceRedraw** (_default: false_)  
If true then then special redraw will be force for the next Map.updateTileRange call.

**Map._previousUseSpriteBatch** (_default: false_)  
The previous Map.useSpriteBatch value. If this changed then sprite batches will be redrawn.

**Map._tileClipboard** (_default: false_)  
The value that stored for tile copying and pasting.

**Map._directory** (_default: nil_)
The directory to start from to load resources when loading the map. Mainly used for saving and written to atl_directory.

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