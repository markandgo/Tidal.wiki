##Public
###Data
**ObjectLayer.map** (_default: nil_)    
The [[map]] that this ObjectLayer belongs to.

**ObjectLayer.name** (_default: "Unnamed ObjectLayer"_)  
The name of the object layer. ObjectLayers are indexed by this in the map.

**ObjectLayer.color** (_default: {255,255,255}_)  
The color theme of the ObjectLayer.

**ObjectLayer.opacity** (_default: 1_)  
The opacity of the layer. 1 = 100%. This is multiplied into the drawing alpha

**ObjectLayer.objects** (_default: {}_)   
The objects that belong to this layer indexed by type. 

**ObjectLayer.properties** (_default: {}_)  
The properties set by Tiled.

###Functions
**ObjectLayer.newObject** (_name, type, x, y, width, height, gid, prop_) 
Creates a new object and adds it to the layer. See Object.new in [[Object]].
 
**ObjectLayer.draw** ()
Draws the object layer.

***
###See Also
[[Object]]  
[[Map]]  
[[Home]]  