The Tile class holds the data necessary to draw a single tile. 

## Public
### Data
**Tile.id**   (`default: nil`)  
The [[gid]] of the tile.

**Tile.tileset**   (`default: nil`)  
The [[TileSet]] that the tile belongs to.

**Tile.quad**   (`default: nil`)  
The [quad](http://love2d.org/wiki/Quad) of the tile. Used with the [[TileSet]] to cut out the tile graphic.

**Tile.width**   (`default: 0`)  
The width of the tile in pixels

**Tile.height**   (`default: 0`)  
The height of the tile in pixels.

**Tile.properties**   (`default: {}`)  
The properties of the tile set in Tiled.

**Tile.class** (`default: "Tile"`)  
The class name

### Functions
**Tile.draw** (`x, y, rotation, scaleX, scaleY, offsetX, offsetY`)  
Draws the tile.

***
###See Also
[[TileSet]]  
[[Home]]
