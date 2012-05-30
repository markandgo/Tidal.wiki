For this tutorial it is assumed the user has a basic understanding of how LOVE operates and how to structure LOVE game files.

To get Advanced Tiled Loader (ATL) up and running you first need to download the latest version from github as well as install LOVE and Tiled. 

###Goal
To create a bare-bones love game, load a Tiled map, and then display it.

###Step1
First just create a folder with nothing in it and called it "Tutorial1".

###Step2
Advanced Tiled Loader comes with a set of examples that's used to show how to set it up. You might want to take a good look at these examples later but right now let's disregard them and just take the core ATL files out and load our own map. The core files are located in the folder called AdvTiledLoader. Copy this folder to your freshly created Tutorial1 folder.

###Step2
Now we're going to need a map to load. You can find example maps in the "maps" folder in the Advanced Tiled Loader release files or in the "example" folder in your Tiled distribution. Go ahead and create another folder called "maps" in your Tutorial1 folder and copy one of the example maps (like desert.tmx) and its tileset image to this folder. Rename the map to "tut1map.tmx". Be sure not to rename the tileset image or the map won't know where to find it.

###Step3
Now we have all of our required files in our Tutorial1 folder except one. Create an empty file and name it main.lua. Open the main.lua file in a text editor and enter this code:

```lua
    -- Get Advanced Tiled Loader
    local ATL = require("AdvTiledLoader") 

    --  Set maps/ as the base directory for map loading
    ATL.Loader.path = 'maps/'

    -- Use the loader to load the map
    local map = ATL.Loader.load("tut1map.tmx") 

    -- Draw the map
    function love.draw() map:draw() end
```
Save the file.

###Step4
Drag and drop the Tutorial1 folder onto the love executable.

###Finished
If you did everything correctly then you should see the map drawn inside LOVE!

[[Tutorial2]]