For this tutorial it is assumed the user has a basic understanding of how LOVE operates and how to structure LOVE game files.

To get Advanced Tiled Loader (ATL) up and running you first need to download the latest version from github as well as install LOVE and Tiled. 

###Goal
To create a bare-bones love game, load a Tiled map, and then display it.

###Step1
First just create a folder with nothing in it and called it "Tutorial1".

###Step2
Now we will need the core ATL files. If you haven't already, download the release files from github. In the release locate the colder called AdvTiledLoader. Copy this folder to your freshly created Tutorial1 folder.

###Step2
Now we're going to need a map to load. Create a new folder called "maps" inside the Tutorial1 folder. Then navigate to the release files and open up the maps folder. Copy the files "desert.tmx" (map file) and "tmw_desert_spacing.png" (tileset image) to the maps folder we just created in Tutorial1.

###Step3
Now we have all of our required files in our Tutorial1 folder except one. Create an empty file at the root and name it main.lua. Open the main.lua file in a text editor and enter this code:

```lua
    -- Get Advanced Tiled Loader
    local ATL = require("AdvTiledLoader") 

    --  Set maps/ as the base directory for map loading
    ATL.Loader.path = 'maps/'

    -- Use the loader to load the map
    local map = ATL.Loader.load("desert.tmx") 

    -- Draw the map
    function love.draw() map:draw() end
```
Save the file.

###Step4
Drag and drop the Tutorial1 folder onto the love executable.

###Finished
If you did everything correctly then you should see the map drawn inside LOVE!

[[Tutorial2]]