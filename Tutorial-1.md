For this tutorial it is assumed the user has a basic understanding of how the LOVE framework operates.

To get Advanced Tiled Loader up and running you first need to download the latest version from github as well as install LOVE and Tiled. 

First just create a folder with nothing in it and called it Tutortial1.

ATL comes with a set of examples that's used to show how to set it up with a basic LOVE game. That's what most of the files in the root folder is. You might want to take a good look at these later but right now let's just take the core files out and load our own map. The core files are located in the folder called AdvTiledLoader. Copy this founder to your Tutorial1 folder. It should now be the only thing inside.

Now we're going to need a map to load.

'local ATL = require("AdvTiledLoader") local map = ATL.Loader.load("myMap.tmx") function love.draw() map:draw() end