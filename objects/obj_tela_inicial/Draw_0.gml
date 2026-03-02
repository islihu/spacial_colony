draw_self()
var xx = room_width/2-15
var yy= room_height-tempo
var yyst= room_height*.7


draw_set_colour(c_black)
draw_set_font(fonte)
draw_set_halign(fa_center)
draw_text(xx,yy+1,"SPACE COLONY")
draw_text(xx-1,yy-1,"SPACE COLONY")
draw_text(xx-2,yy-1,"SPACE COLONY")
draw_text(xx-2,yy-2,"SPACE COLONY")
draw_text(xx-3,yy-2,"SPACE COLONY")

draw_set_colour(c_yellow)
draw_set_font(fonte)
draw_set_halign(fa_center)
draw_text(xx,yy,"SPACE COLONY")

draw_set_colour(c_white)
draw_set_font(fonte2)
draw_set_halign(fa_center)
draw_text(xx-15,yyst,"ENTER PARA COMEÇAR")

draw_set_colour(c_white)
draw_set_font(-1)