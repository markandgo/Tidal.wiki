A Tile object contains all the necessary data to draw a single tile. 

------------------------------------------------------------------------

## Public
### Data
**Tile.id**  
The local id of the tile.

**Tile.tileset**  
The [[TileSet]] that the tile belongs to.

**Tile.quad**  
The [quad](http://love2d.org/wiki/Quad) of the tile. The field is empty 
if `tile.image` exists.

**Tile.image**  
The [Image](http://love2d.org/wiki/Image) of the tile. The field is 
empty if `tile.quad` exists.

**Tile.properties**  
The properties of the tile set in Tiled.

**Tile.terrain**  
A table indexed from 1 to 4 containing references to terrains in 
`tileset.terraintypes`. The table is `nil` if no terrains are imported.

**Tile.objects**  
A table containing [objects](Object) created in Tiled collision editor. 
The table is `nil` if no objects are imported.

------------------------------------------------------------------------
### Animation Data

**Tile.t** (`default: 0`)  
The time spent on the current frame. 

**Tile.animated** (`default: false`)  
Boolean that says whether the tile is animated or not.

**Tile.current_frame**  
The current frame of the animation. Note that the first frame is `1`.

**Tile.frame_ids**  
A table containing the ids of tiles for each frame. 

**Tile.frame_durations**  
A table containing the durations of each frame.

------------------------------------------------------------------------

### Functions
**Tile**(`tileset, id, quadOrImage, args`)  
Return a new [[Tile]] object. `args` is an optional table for optional 
arguments. The default values are below:

````lua
args = {
	properties = {},
	terrain    = nil,
	objects    = nil,
}
````

**Tile:getWidth**()  
Get the width of the tile in pixels. 

**Tile:getHeight**()  
Get the height of the tile in pixels. 

**Tile:update**(`dt`)  
Update the tile animation.

**Tile:draw**(`x, y, r, sx, sy, ox, oy, kx, ky`)  
Draw the tile. The parameters are similar to those in `love.graphics.draw`.