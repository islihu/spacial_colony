if mach=false
{
      audio_play_sound(sfx_hit,4,0)
    mach=true
    global.energia-=other.dano
    alarm[2]=5
alarm[1]=60
effect_create_depth(depth,ef_ring,x,y,1,c_white)
}