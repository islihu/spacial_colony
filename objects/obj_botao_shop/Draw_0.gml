///draw
draw_self();


draw_set_valign(1)
draw_set_halign(1)
draw_set_font(font)
draw_text(x,y-sprite_height,textos)
draw_text(x,y+16,valor)
draw_text(x,y-6,"R$")

if select=1{
draw_set_valign(1)
draw_set_halign(1)
draw_set_font(font)
draw_text(x,y-sprite_height,textos)
draw_text(x,y-sprite_height-32,"'E' para comprar")
draw_text(x,y+16,valor)
draw_text(x,y-6,"R$")
}


draw_set_valign(-1)
draw_set_halign(-1)
draw_set_font(-1)
