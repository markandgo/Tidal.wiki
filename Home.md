Tidal imports [Tiled](http://www.mapeditor.org/) maps to draw in 
[LÖVE](http://love2d.org/). 

The library consists of several modules:

[[Loader]]  
[[Map]]  
[[Object]]  
[[ObjectLayer]]  
[[ImageLayer]]    
[[TileLayer]]  
[[Tile]]  
[[TileSet]]   
[[Grid]]

To load all modules, simply require the library folder:

````lua
Tidal = require 'Tidal'
map   = Tidal.Loader.load('map.tmx')
````