var right=keyboard_check(ord("D"));
var left=keyboard_check(ord("A"));
var atirar= keyboard_check_pressed(ord("W"))
var _escudo= keyboard_check_pressed(ord("S"))
velh=(right-left)*vel


move_and_collide(velh,0,obj_bloco)

if atirar and global.municao>=1
{audio_play_sound(sfx_wpn_laser_nave,4,0)
    instance_create_depth(x,y,depth,obj_tiro_nave)
global.municao--
}
if _escudo and !instance_exists(escudo) and global.escudo!=0
{
    audio_play_sound(sfx_escudo,4,0)
    instance_create_depth(x,y,depth-1,escudo)
    global.escudo--
}

if global.energia<=0
{audio_play_sound(sfx_wpn_laser_nave,4,0)
    instance_create_depth(x,y,depth-1,obj_expl)
    instance_create_depth(x,y-1000000,depth-1,obj_player_morto)
      audio_play_sound(sfx_expld,4,0)
    
instance_destroy()
}

