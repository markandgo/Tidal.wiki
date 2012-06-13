The grid is a 2d data structure. It makes accessing data and iterating over it is much easier than a standard 2d array. This is used as a structure for [TileLayer's](TileLayer) tileData.

## Public
### Data
**Grid.cells** (_default: {}_)  
The cells of the grid. This is just a standard 2d array that stores all of the data.

**Grid.cells.mt** (_default: {__mode = ""}_)  
The cells' metatable. This is used to weaken the cells.

###Functions
**Grid:weaken()** ()   
This weakens the grid so that data can be freed if there are no other references that exist. You shouldn't ever need to use this.

**Grid:unweaken()** ()   
Unweakens the grid.

**Grid:get()** (_x, y_)   
Gets data from a single cell. Returns nil if the cell does not exist.

**Grid:set()** (_x, y, value_)   
Sets the value of a single cell.

**Grid:setArea()** (_startX, startY, endX, endY, value_)    
Sets the value to a rectangle area of cells.

**Grid:iterate()** ()    
Iterates over all existing values of the grid. Order is not guaranteed.

**Grid:rectangle()** (_startX, startY, endX, endY, includeNil_)    
Iterates over a rectangle shape of cells. Order is left-to-right, top-to-bottom. If includeNil is not true then empty cells are ignored.

**Grid:line()** (_startX, startY, endX, endY, noDiag, includeNil_)     
Iterate over a line shape of cells. Set noDiag to true to keep from traversing diagonally. If includeNil is not true then empty cells are ignored.

**Grid:circle()** (_cx, cy, r, includeNil_)    
Iterate over a circle shape of cells. If includeNil is not true then empty cells are ignored.

**Grid:clean()** ()    
Cleans the grid of empty cells.

**Grid:__call()** (_x, y_)    
Calling the grid like a function will make it act like Grid:get().

***
### See Also
[[TileLayer]] 
[[Home]]