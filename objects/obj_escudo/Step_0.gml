
if image_alpha<=0.7
{
    image_alpha+=.01
    
}
else{image_alpha=.7}

image_xscale+=.1
if image_xscale>=1
{
    image_xscale=1.5
    image_yscale=image_xscale
    
}

if instance_exists(obj_nave)
{
    x=obj_nave.x-15
    y=obj_nave.y-5
    
}
else{instance_destroy()}