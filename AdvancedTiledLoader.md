Advanced Tiled Loader imports native [Tiled](http://www.mapeditor.org/) maps into the [LÖVE](http://love2d.org/) game framework and draws them. It's meant to be generic and flexible so you may have to put in a little work to get it to do exactly what you want.

    local ATL = require("AdvTiledLoader")
    local map = ATL.Loader.load("myMap.tmx")
    function love.draw() map:draw() end

First, you might want to do some tutorials.

[[Tutorial 1]] - Setting up and drawing a map  
[[Tutorial 2]] - Customizing Advanced Tiled Loader  
[[Tutorial 3]] - Manipulating the draw list  
[[Tutorial 4]] - Using objects  

  
You also might want to check out the class documentation.

[[Loader]]  
[[Map]]  
[[Object]]  
[[ObjectLayer]]  
[[Tile]]  
[[TileLayer]]  
[[TileSet]]
  
[[Other]]  
