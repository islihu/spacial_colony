var tamw=sprite_width
var tamh=sprite_height


alarm[0]=120
var local_xx=random_range(x+1,x+tamw)
var local_yy=random_range(y+1,y+tamh)


var chance=random_range(1,99)

if chance<=80
{
instance_create_depth(local_xx,local_yy,depth,recurso)
}