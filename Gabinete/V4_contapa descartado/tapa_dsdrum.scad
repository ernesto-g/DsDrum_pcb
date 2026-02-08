$fn=30;
z_tapa = 0;
m_err = 0.2;
h = 40;
r_tor = 3.0/2; // diametro para tornillo (que pase de largo): 3.0

translate([2.5+m_err,2.5,z_tapa]) 
difference(){
    cube([80-5-m_err*2,55-5-m_err,2.5]); 
    translate([(75-m_err*2)/2,50-3,0])
    cylinder(h=h/4,r=r_tor);
    
    translate([9,20,1.25]) 
    linear_extrude(1.25)
    #text("DS DRUM", font="kevin eleven");       
    
    // muesca para agararrlo (parte hundida)
    translate([(75-m_err*2)/2,50-12,7]) 
    sphere(d=13);    
}

// muesca para agararrlo (tapa)
translate([(75-m_err*2)/2-2,50-9,1.7]) 
cube([10,5,0.8]);



// trabitas tapa
for(i =[0:2]){
    translate([18.75 + i*18.75,0,z_tapa]) 
    cube([5,2.5,1.25]);
}


// patas tapa
for(i =[0:1]){
    translate([10,9 + i*37,z_tapa + 0.5]) 
    Patita();

    translate([70,9 + i*37,z_tapa + 0.5]) 
    Patita();
}

// Pata esferica
module Patita()
{
    difference(){
        sphere(d=10);
        translate([-5,-5,-10]) 
        cube(10);
    }    
}


