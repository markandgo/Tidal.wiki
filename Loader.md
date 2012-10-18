The Loader module loads a Tiled map (.tmx) with Loader.load() and returns a [[Map]] object. You do not need to create an instance of it with new(). It does have some settings you might want to change but otherwise using it is very straightforward. 

Example:
`````lua
local Loader = require "AdvTiledLoader.Loader"
Loader.path = "maps\"
local map = ATL.Loader.load("MyTiledMap.tmx")
`````

## Public
### Data
**Loader.path** (_default: ""_)  
The path to tmx files from the root of your LOVE game. This is prefixed before the filename when you try and load a map. Handy if you have all your map files in one place but don't want to type the full path all the time.
  
**Loader.filterMin** (_default: "nearest"_)  
The min [filter](http://love2d.org/wiki/%28Image%29:setFilter) to apply to tileset images when they are loaded. Can be set to _"nearest"_ or _"linear"_.

**Loader.filterMag** (_default: "nearest"_)  
The magnify [filter](http://love2d.org/wiki/%28Image%29:setFilter) to apply to tileset images when they are loaded.  Can be set to _"nearest"_ or _"linear"_.

**Loader.useSpriteBatch** (_default: "true"_)  
This value is copied to map.useSpriteBatch when a new [[Map]] is loaded. If false then sprite batches will not be used to draw the map.

**Loader.drawObjects** (_default: "true"_)  
This value is copied to map.drawObjects when a new [[Map]] is loaded. If false then [[ObjectLayers]] will not be drawn.

**Loader.saveDirectory** (_default: "Saved Maps"_)  
The save directory for maps. See [[Saving]] for more details.

###Functions
**Loader.load**(_filename_)   
Loads a tiled [[map]] from _filename_ and returns it. The _filename_ is prefixed with _Loader.path_.

**Loader.save**(_map, filename_)
Saves a loaded tiled map. See [[Saving]] for more details.

##Private
###Functions
**Loader._newImage**(_info_)   
Creates and returns a new image from a file or [ImageData](http://love2d.org/wiki/ImageData).

**Loader._checkXML**(_t_)   
Checks to see if the passed table is in a recognized XML format.

**Loader._checkName**(_t, str_)   
This is used to eliminate naming conflicts. If _str_ is found in the table _t_ then _str_ is renamed until there is no longer a conflict and then returned.

**Loader._expandProperties**(_t_)  
Processes properties that are set in Tiled and puts them into a table. It automatically converts values into numbers when possible.

**Loader._expandMap**(_name, t_)  
Processes and returns a [[Map]] from an XML table.

**Loader._expandTileSet**(_t, map_)  
Processes and returns a [[TileSet]] from an XML table.

**Loader._expandTileLayer**(_t, map_)  
Processes and returns a [[TileLayer]] from an XML table.

**Loader._expandTileLayerData**(_t_)  
Processes and returns the tileData of a [[TileLayer]] from an XML table.

**Loader._expandObjectLayer**(_t_)  
Processes and returns an [[Objectlayer]] from an XML table.

**Loader._compactMap**(_map_)  
Compacts a [[Map]] into an XML table for saving.

**Loader._compactTileSet**(_map_)  
Compacts a [[TileSet]] into an XML table for saving.

**Loader._compactTileLayer**(_map_)  
Compacts a [[TileLayer]] into an XML table for saving.

**Loader._compactObjectLayer**(_map_)  
Compacts an [[ObjectLayer]] into an XML table for saving.

**Loader._compactObject**(_map_)  
Compacts an [[Object]] into an XML table for saving.

**Loader._compactProperties**(_map_)  
Compacts a properties into an XML table for saving.

***
### See Also
[[Map]]  
[[Home]]