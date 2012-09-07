The Tile class holds the data necessary to draw a single tile. 

## Public
### Data
**Tile.id**   (_default: nil_)  
The [[gid]] of the tile.

**Tile.tileset**   (_default: nil_)  
The [[TileSet]] that the tile belongs to.

**Tile.quad**   (_default: nil_)  
The [quad](http://love2d.org/wiki/Quad) of the tile. Used with the [[TileSet]] to cut out the tile graphic.

**Tile.width**   (_default: 0_)  
The width of the tile in pixels

**Tile.height**   (_default: 0_)  
The height of the tile in pixels.

**Tile.properties**   (_default: {}_)  
The properties of the tile set in Tiled.

**Tile.class** (_default: "Tile"_)  
The class name

### Functions
**Tile.draw** (_x, y, rotation, scaleX, scaleY, offsetX, offsetY_)  
Draws the tile.

***
###See Also
[[TileSet]]  
[[Home]]
