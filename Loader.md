The Loader module loads a Tiled map (.tmx) with Loader.load() and 
returns a [[Map]] object. You do not need to create an instance of it 
with new(). It does have some settings you might want to change but 
otherwise using it is very straightforward. 

Example:
`````lua
local Loader= require "Tidal.Loader"
local map   = Loader.load("map.tmx")
`````

## Public
### Data
**Loader.filterMin** (`default: "nearest"`)  
The min [filter](http://love2d.org/wiki/%28Image%29:setFilter) to apply 
to tileset images when they are loaded. Can be set to `"nearest"` or 
`"linear"`.

**Loader.filterMag** (`default: "nearest"`)  
The magnify [filter](http://love2d.org/wiki/%28Image%29:setFilter) to 
apply to tileset images when they are loaded.  Can be set to `"nearest"` 
or `"linear"`.

###Functions
**Loader.load** (`tmx_file`)  
Import a tmx file and return a [Map](Map) object.