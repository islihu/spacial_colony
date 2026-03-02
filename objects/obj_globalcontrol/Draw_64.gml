
//hud
///municao
var xx =400
var yy=20
draw_set_colour(c_black)
draw_rectangle(xx,yy,xx+70,yy+70,true)
draw_set_colour(c_teal)
draw_rectangle(xx,yy,xx+70,yy+70,false)

draw_sprite(spr_arma,0,xx,yy)
draw_set_colour(c_white)
draw_set_font(Font1)
draw_text(xx,yy+33,global.municao)
/// espada
var xx =550
var yy=20
draw_set_colour(c_black)
draw_rectangle(xx,yy,xx+70,yy+70,true)
draw_set_colour(c_teal)
draw_rectangle(xx,yy,xx+70,yy+70,false)

draw_sprite_ext(spr_espada,0,xx,yy,1,.5,0,c_white,1)
draw_set_colour(c_white)
draw_set_font(Font1)
draw_text(xx,yy+33,global.espada)
/// escudo
var xx =700
var yy=20
draw_set_colour(c_black)
draw_rectangle(xx,yy,xx+70,yy+70,true)
draw_set_colour(c_teal)
draw_rectangle(xx,yy,xx+70,yy+70,false)

draw_sprite_ext(spr_escudo_1,0,xx,yy,1,.7,0,c_white,1)
draw_set_colour(c_white)
draw_set_font(Font1)
draw_text(xx,yy+33,global.escudo)

/// dinheiro
var xx =850
var yy=20
draw_set_colour(c_black)
draw_rectangle(xx,yy,xx+70,yy+70,true)
draw_set_colour(c_teal)
draw_rectangle(xx,yy,xx+70,yy+70,false)

draw_sprite_ext(spr_moeda,0,xx+12,yy,.6,.6,0,c_white,1)
draw_set_colour(c_white)
draw_set_font(Font1)
draw_text(xx+32,yy+33,global.dinheiro)
draw_text(xx,yy+33,"R$: ")

var pc;
pc = (global.energia / global.max_energia) * 100;
draw_healthbar(100, 100, 150, 720, pc, c_red, c_green, c_lime, 3, true, true)
draw_set_colour(c_white)
draw_set_font(Font1)
draw_text(100,720,global.energia)
