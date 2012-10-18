### Setting up and drawing a map

For this tutorial it is assumed the user has a basic understanding of how LOVE operates and how to structure LOVE game files.

To get Advanced Tiled Loader (ATL) up and running you first need to download the latest version from github as well as install LOVE and Tiled. 

__Goal__  
To create a bare-bones love game, load a Tiled map, and then display it.

__Step 1__    
First we need a map to load. Download the (Tutorial 1 Start Files)[files/Tutorial_Map.zip]. Extract the files into a folder named Tutorial1.

__Step 2__    
Now we will need the core ATL files. If you haven't already, download the [release files](https://github.com/Kadoba/Advanced-Tiled-Loader) from github. Create a folder inside your freshly created Tutorial1 folder and name it AdvTiledLoader. Copy the library files into this folder.

__Step 3__    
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

__Step 4__    
Drag and drop the Tutorial1 folder onto the love executable.

__Finished__    
If you did everything correctly then you should see the map drawn inside LOVE!

[Next: Tutorial 2 - Basic Operations](Tutorial-2)     
[[Home]] 