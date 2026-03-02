var tamw=sprite_width
var tamh=sprite_height


alarm[0]=120
var local_xx=random_range(x+1,x+tamw)
var local_yy=random_range(y+1,y+tamh)




var chance=random_range(1,99)

if chance<=10+(global.level*3)
{
var cria_foe=instance_create_depth(local_xx,local_yy,depth,obj_inimigo)
    
    
}

