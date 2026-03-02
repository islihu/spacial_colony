if place_meeting(x,y,obj_player) and timer<=0
{  audio_play_sound(sfx_coleta,4,0)
    global.dinheiro+=40
    instance_destroy()
}
vel=lerp(vel,max_vel,0.01);
velh=lengthdir_x(vel,mov_dir)
velv=lengthdir_y(vel,mov_dir)


timer--
if timer<=0{timer=0}
if timer>0
{
move_and_collide(velh,velv,obj_bloco)
} 

if instance_exists(obj_player) and distance_to_object(obj_player)<40
{
 
move_towards_point(obj_player.x,obj_player.y-32,2)
}
else
{
    speed=0
}