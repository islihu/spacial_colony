var tamw=sprite_width
var tamh=sprite_height
var local_xx=random_range(x+1,x+tamw)
var local_yy=random_range(y+1,y+tamh)

var cria_foe=instance_create_depth(local_xx,local_yy,depth,obj_inimigo)
    
   cria_foe.hp=100000
   cria_foe.dano=100000

alarm[0]=120