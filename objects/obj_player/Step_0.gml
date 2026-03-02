var right=keyboard_check(ord("D"));
var left=keyboard_check(ord("A"));
var up=keyboard_check(ord("W"));
var down=keyboard_check(ord("S"));
 var atirar=mouse_check_button_pressed(mb_left)
 var espada=mouse_check_button_pressed(mb_right)

 face= point_direction(x,y,mouse_x,mouse_y)
if (up || down or left || right) 
{
    mov_dir=point_direction(0,0,(right-left),(down-up));
    vel=lerp(vel,max_vel,0.1);
        
}
    else{vel=0}

velh=lengthdir_x(vel,mov_dir)
velv=lengthdir_y(vel,mov_dir)

//movimentaçao
if atacando=false and atirando=false
{
move_and_collide(velh,velv,obj_bloco)
}
//face
if up{face=90}
else if left{face=180}
else if down{face=270}
else if right{face=0}



if atirar and !atirando and global.municao>=1
{
    atirando=true
    vel=0;
     audio_play_sound(sfx_wpn_laser_player,4,0)
    image_index=0
    var _tiro = instance_create_depth(x,y-sprite_height/2,depth,obj_tiro)
    alarm[3]=10
   global.municao--
    _tiro.direction=point_direction(x,y,mouse_x,mouse_y)
    _tiro.image_angle=point_direction(x,y,mouse_x,mouse_y)-90


}

if espada and !atacando
{
      audio_play_sound(sfx_wpn_espada,4,0)
    var _espada = instance_create_depth(x,y-sprite_height/2,depth-1,sword)
    atacando=true
    _espada.image_angle=face
    _espada.dano=dano
        vel=0 
    image_index=0
    
}
if !instance_exists(sword){atacando=false}


if global.energia<=0{
    instance_create_depth(x,y,depth,obj_player_morto)
    instance_destroy()}
tempo_mseg--
if tempo_mseg<=0
{  
    tempo_mseg=60
    tempo_seg--
}
if tempo_seg<=0
{
    tempo_seg=60
    tempo_min--
   energia--
}

///troca de sprite
//trocando pro andando
if velh!=0 or velv!=0
{
    

   if face=0
   {
       sprite_index=sprite_lado
       image_xscale=1
   }
   if face=90
   {
       sprite_index=sprite_cima
   }
   if face=180
   {
       sprite_index=sprite_lado
       image_xscale=-1
   }
   if face=270
   {
       sprite_index=sprite_baixo
   }

}
else // trocando pro parado
{
   if face>0 and face<89
   {
       sprite_index=sprite_parado
  
     image_xscale=1
   
    }
   if face>=90 and face<179
   {
       sprite_index=sprite_parado2
      
    image_xscale=1
    }
   if face>=180 and face<269
   {
       sprite_index=sprite_parado3
     
    image_xscale=1
    }
   if face>=270
   {
       sprite_index=sprite_parado4
    
    image_xscale=1
    }

}
//trocando pro atacaque
if atacando=true 
{
    if face>0    and face<89     {sprite_index=sprite_ataca_lado}
    if face>=90    and face<179  {sprite_index=sprite_ataca_cima}
    if face>=180    and face<269 {sprite_index=sprite_ataca_lado; image_xscale=-1;}
    if face>=270 {sprite_index=sprite_ataca_baixo}
    if image_index>=2{image_index=3}
    
}
 if atirando=true 
{
    if face>0    and face<89     {  sprite_index=sprite_atirando}
    if face>=90    and face<179   {sprite_index=sprite_atirando1}
    if face>=180    and face<269  {sprite_index=sprite_atirando2;}
    if face>=270     {sprite_index=sprite_atirando3}
    if image_index>=2{image_index=3}
   

 
}
 