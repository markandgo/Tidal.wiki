Objects in ATL are not true objects in that they cannot be extended or subclassed. In fact, they are not meant to function in a game at all. Rather they are just data placeholders that you must dissect and place into your own class system. Again, these `objects` are not intended to be used in an actual game. They are just data.

##Public
###Data
**Object.layer** (`default: nil`)    
The [[ObjectLayer]] that the object belongs to.

**Object.name**  (`default: ""`)   
The name of the object.

**Object.type**  (`default: ""`)   
The type of the object.

**Object.x**  (`default: 0`)   
The X coordinant on the [[Map]].

**Object.y**  (`default: 0`)   
The Y coordinant on the [[Map]].

**Object.width**  (`default: 0`)   
The width of the object in unit tiles.

**Object.height**  (`default: 0`)     
The height of the object in unit tiles.
  
**Object.gid**  (`default: nil`)     
The [[Tile]] ID associated with the object. If the object has an assigned tile then when the object is drawn it will appear as that tile.

**Object.visible** (`default: true`)     
If false then the object will not be drawn.
  
**Object.properties**  (`default: {}`)   
The properties set in Tiled.

**Object.polygon**  (`default: nil`)   
A list of polygon vertices with alternating x and y values. Only defined if the object is a polygon object.

**Object.polyline**  (`default: nil`)   
A list of polyline vertices with alternating x and y values. Only defined if the object is a polyline object.

**Object.drawInfo**  (`default: drawInfo`)   
This is a table that stores the drawing information of the object. This is different depending on the type of object being drawn. All of this is done automatically. Here are the different values it can have:

*  x - The x drawing location.
*  y - The y drawing location.
*  left - The leftmost point on the object
*  right - The rightmost point on the object
*  top - The highest point on the object
*  bottom - the lowest point on the object.
*  order - The order in which to draw the object. Usually objects are ordered by it's lowest point.
*  [1-n] - Numerical indexes can contain other drawing information like vertexes for polygon objects.

**Object.class** (`default: "Object"`)  
The class name  


###Functions
**Object:new** (`layer, name, type, x, y, width, height, gid, prop`)    
Creates and returns a blank object. You shouldn't ever have to do this yourself but the option is there.

**Object:updateDrawInfo** ()    
Updates the object's drawInfo table. This should be called if an object moves or changes sizes.

**Object:draw** (`x, y, r, g, b, a`)    
Draws the object.

***
###See Also
[[ObjectLayer]]  
[[Home]]  