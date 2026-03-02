if place_meeting(x,y,obj_player)
{
    if keyboard_check_pressed(ord("E"))
    {instance_destroy(obj_player)
    retorno=true
    alarm[0]=120
    audio_play_sound(sfx_escudo,4,0)
        
     }
    tocou=1
}
else{tocou=0}
if retorno=true
{
 hspeed=7

}