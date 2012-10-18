##Public
###Data
**TileSet.image** (_default: nil_)    
The [Image](http://love2d.org/wiki/Image) of the TileSet.

**TileSet.imagePath** (_default: nil_)    
The relative path to the image of the tileset. This is mainly used for saving. If you change the 
image be sure to set this to the image location if you intend to save the map.

**TileSet.name** (_default: nil_)   
The name of the TileSet. TileSets are indexed by name in the [[Map]].

**TileSet.tileWidth** (_default: nil_)    
The width of tiles contained in the TileSet.

**TileSet.tileHeight** (_default: nil_)    
The height of the tiles contained in the TileSet.

**TileSet.width** (_default: nil_)    
The width of the TileSet [Image](http://love2d.org/wiki/Image) in pixels.

**TileSet.height** (_default: nil_)    
The height of the TileSet [Image](http://love2d.org/wiki/Image) in pixels.

**TileSet.firsgid** (_default: nil_)    
The starting [[gid]].

**TileSet.spacing** (_default: 0_)    
The spacing in pixels between each tile.

**TileSet.margin** (_default: 0_)    
The margin in pixels surrounding the entire tile set.

**TileSet.trans** (_default: nil_)
The transparency value for the tileset in HTML format (#FFFFFF). This is automatically applied when the map is loaded. Primarily used for saving.

**TileSet.offsetX** (_default: 0_)    
The X offset.

**TileSet.offsetY** (_default: 0_)    
The Y offset.

**TileSet.tileProperties** (_default: {}_)  
Properties of contained tiles indexed by the tile's gid. Copied to tiles when they are cut out of the tileset.

**TileSet.properties** (_default: {}_)  
The Tiled properties of the tileset.

**TileSet.class** (_default: "TileSet"_)  
The class name

###Functions
**TileSet.tilesWide**()  
Returns how many tiles wide the tileset would be given the current settings.

**TileSet.tilesHigh**()  
Returns how many tiles high the tileset would be given the current settings.

**TileSet.getTiles**()  
Produces tiles from the settings and returns them in a table indexed by their id. These are cut out left-to-right, top-to-bottom. This is used mainly internally.

***
###See Also
[[Tile]]  
[[TileLayer]]  
[[Map]]  
[[Home]]
