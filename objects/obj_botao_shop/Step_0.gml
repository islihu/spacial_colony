///step
//mudar o tamanho
image_xscale=lerp(image_xscale,xscale,.1)
image_yscale=lerp(image_yscale,yscale,.1)


if place_meeting(x,y,obj_player) 
{
    
    if keyboard_check_pressed(ord("E")) and global.dinheiro>=valor
    {  audio_play_sound(sfx_compra,4,0)
        global.dinheiro-=valor
    acao()
//alarm[0]=30
//var audio_id=audio_play_sound(snd_life_up_2,5,false)
//audio_sound_gain(audio_id,global.sx_vol,0)
global.selecionado=1

//liberraçao de mouse


    }
image_xscale=xscale*1.2
image_blend=c_blue;
select=1
}
else
{
    image_blend=c_white
select=0
}
//if instance_exists(obj_select)
//{
	//if select=1
	//{
//obj_select.x=x;
//obj_select.y=y;
	
	//}
	//else{image_blend=c_white}
//}
