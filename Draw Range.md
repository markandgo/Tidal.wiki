The draw range of the map is a rectangle shape that represents the viewing area of the screen. Tiles that are outside of this range are not drawn. Using the draw range can dramatically increase the performance of map rendering.  

The draw range is contained in the Map.drawRange table. The first[1] index is the x starting location, the second[2] index is the y starting location, the third[3] index is the width of the range and the fourth[4] index is the height of the range. You may set these manually or with the function Map.setDrawRange() and Map.autoDrawRange(). Map.autoDrawRange() will automatically set the draw range to the correct size given the [translation](https://love2d.org/wiki/love.graphics.translate), [scale](https://love2d.org/wiki/love.graphics.scale) and padding.
   
[[images/DrawRange1.png]]   
[[images/DrawRange2.png]]

###See Also
[[Map]]  