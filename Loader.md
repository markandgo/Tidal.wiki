

##Public
###Variables
**path** (_""_)  
The path to tmx files from the root of your LOVE game. This is prefixed before the filename when you try and load a map. Handy if you have all your map files in one place but don't want to type the full path all the time.
  
**fixPO2** (_false_)  
If set to true then tileset images are padded to the power of two to prevent PO2 syndrome on certain hardware. If tilesets appear white then set this to true. NOTE: this is automatically handled in love 8.0.0.

**filterMin** (_"nearest"_)  
The min filter to apply to tileset images when they are loaded. Can be set to _"nearest"_ or _"linear"_.

**filterMax** (_"nearest"_)  
The max filter to apply to tileset images when they are loaded.  Can be set to _"nearest"_ or _"linear"_.

##Private