##Public
###Data
**ObjectLayer.map** (_default: nil_)    
The [[map]] that the layer belongs to.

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

**ObjectLayer.visible** (_default: true_)     
If false then the layer will not be drawn

**ObjectLayer.class** (_default: "ObjectLayer"_)  
The class name

###Functions
**ObjectLayer.newObject** (_name, type, x, y, width, height, gid, prop_)  
Creates a new object and adds it to the layer. See [Object.new](Object)
 
**ObjectLayer.draw** ()  
Draws the object layer.

**ObjectLayer.toCustomLayer** ()

***
###See Also
[[Object]]  
[[Map]]  
[[Home]]  