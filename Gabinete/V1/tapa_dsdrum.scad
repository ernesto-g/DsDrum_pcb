$fn=30;
z_tapa = 0;
m_err = 0.2;
h = 40;
logo = "Logo_v3.png";

translate([2.5+m_err,2.5,z_tapa]) 
difference(){
    cube([80-5-m_err*2,55-5-m_err,2.5]); 
    translate([(75-m_err*2)/2,50-3,0])
    cylinder(h=h/4,r=1.25);
    
    translate([9,20,1.25]) 
    linear_extrude(1.25)
    #text("DS DRUM", font="kevin eleven");
    
    //translate([31.5,32,3]) 
    //scale([0.02,0.02,0.02])
    //surface(file=logo, invert=true);
    
}


// trabitas tapa
for(i =[0:2]){
    translate([18.75 + i*18.75,0,z_tapa]) 
    cube([5,2.5,1.25]);
}

// patas tapa
for(i =[0:1]){
    translate([15,13 + i*28,z_tapa+2.5]) 
    difference(){
        sphere(d=10);
        translate([-5,-5,-10]) 
        cube(10);
    }

    translate([65,13 + i*28,z_tapa+2.5]) 
    difference(){
        sphere(d=10);
        translate([-5,-5,-10]) 
        cube(10);
    }
}

