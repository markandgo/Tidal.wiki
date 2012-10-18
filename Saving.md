You may save a loaded [[Map]] through the use of [Loader.save()](Loader). Maps are saved under the 
current [identity](https://love2d.org/wiki/love.filesystem.setIdentity) in the folder designated by 
Loader.saveDirectory ("Saved Maps" by default). For example, Saving a map as "MyMap.tmx" on a Windows 
system with Loader.saveDirectory set as "Saved Maps" and an identity of "My Game" would result in 
the file being saved at "%appdata%/LOVE/My Game/Saved Maps/MyMap.tmx"

#####Loading a saved map
When loading a map, the loader will check the game files first. If a map is not found in the game 
files the loader then looks for the map in the save directory. Therefore you must save maps using a 
different name than the original.

####Resources
Saving a map does not save it's resources along with it. External tilesets and tileset images will 
remain inside the game folder along with the original map file. The original map location is stored 
in the saved map as an [ATL Propery](ATL Properties) called "atl_directory". The saved map will load 
resources using this location.

####Encoding
Maps can only be saved with the "csv" encoding and no compression.

####Custom Layers
[CustomLayers](CustomLayer) can also be saved. They must contain a function named ":encode()" that 
returns a string representation of the layer. When the map is loaded again the string is written to
CustomLayer.data.

####Example
```lua
-- Get the module
local ATL = require("AdvTiledLoader")

-- Load a map
local map = ATL.Loader.load("MyMap")

-- Create a custom layer
local layer = map:newCustomLayer("Custom")

function layer:encode()
    return "Serialized Layer"
end

-- Save the map
ATL.Loader.save("MySavedMap")

-- Reload the map
local savedMap = ATL.Loader.load("MySavedMap")

-- Prints "Serialized Layer
print(savedMap("Custom").data)
```