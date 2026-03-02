tempo_rest-=1
if tempo_rest<=0{tempo_rest=0}

if tempo_rest=0 and chegou=false
{
    chegou=true
    alarm[0]=120
instance_create_depth(room_width/2,-100,depth,obj_planeta_grande_t)
}