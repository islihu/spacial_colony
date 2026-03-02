if instance_exists(obj_player) 
{ path = path_add();
mp_potential_path(path, obj_player.x, obj_player.y, vel, 1, 0);
if distance_to_object(obj_player)>10

{ path_start(path, vel, 0, 0);}
    else{path_end()}
}
else{vel=0}
if hp<=0{instance_destroy()}

if mach=true{vel=0}
else {vel=4}


if distance_to_object(obj_player)<10 and atacando=false
{
    atacando=true
    alarm[2]=30
    var _dano =instance_create_depth(x,y,depth,obj_dano_ini)
    _dano.image_angle=point_direction(x,y,obj_player.x,obj_player.y)
    _dano.dano=dano
}