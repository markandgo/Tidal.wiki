##Public
###Data
**Map.name** (_default: ""_)    
**Map.width**  (_default: 0_)  
**Map.height**  (_default: 0_)  
**Map.tileWidth**  (_default: 0_)  
**Map.tileHeight** (_default: 0_)  
**Map.orientation** (_default: "orthogonal"_)  
**Map.properties** (_default: {}_)  
**Map.useSpriteBatch** (_default: false_)  
**Map.tileLayers** (_default: {}_)  
**Map.objectLayers** (_default: {}_)  
**Map.tilesets** (_default: {}_)  
**Map.tiles** (_default: {}_)  
**Map.drawList** (_default: {}_)  
**Map.drawRange** (_default: {}_)  
**Map.drawObjects** (_default: {}_)  

###Functions
**Map:new** (_name, width, height, tileWidth, tileHeight, orientation, properties_)  
**Map:updateTiles** ()  
**Map:newTileSet** (_img, name, tilew, tileh, width, height, firstgid, space, marg, tprop_)  
**Map:newTileLayer** (_name, opacity, prop, draw_)  
**Map:newObjectLayer** (_name, color, opacity, prop, draw_)  
**Map:forceRedraw** ()  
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
**Map._highestTile** (_default: 0_)  
**Map._tileRange** (_default: {}_)  
**Map._previousTileRange** (_default: {}_)  
**Map._specialRedraw** (_default: true_)  
**Map._forceSpecialRedraw** (_default: false_)  
**Map._previousUseSpriteBatch** (_default: false_)  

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