$fn=30;
h = 24;
r_tor = 2.7/2; // diametro para tornillo: 2.7

difference(){
    #cube([80,55,h]);

    translate([2.5,2.5,0])
        cube([80-5,55-5,h]);    
    
    // resto los agujeros
    translate([3,3,0])
    cylinder(h=h/4,r=r_tor);    
    translate([77,3,0])
    cylinder(h=h/4,r=r_tor);      
    translate([3,52,0])
    cylinder(h=h/4,r=r_tor);    
    translate([77,52,0])
    cylinder(h=h/4,r=r_tor);  

    // resto agujeros para trabita de tapa
    for(i =[0:2]){
        translate([18.55 + i*18.75,0,h-2.55]) 
        cube([5.4,2.5,1.4]);
   }
   
   // resto agujero de plug de alimentacion
   translate([59,58,h-11]) 
   rotate([90,0,0])
   cylinder(h=h/4,r=4);

};



// Columnas menos agujeros
for(i =[0:1]){
    difference(){
        translate([3+(i*74),3,0])
        cylinder(h=h/4,r=3);

        translate([3+(i*74),3,0])
        cylinder(h=h/4,r=r_tor);
    };
};

for(i =[0:1]){
    difference(){
        translate([3+(i*74),52,0])
        cylinder(h=h/4,r=3);

        translate([3+(i*74),52,0])
        cylinder(h=h/4,r=r_tor);
    };
};

// soporte de bateria
translate([2.5,30,2.5])
cube([45,2.5,18.8]); // tenia 24

difference(){
    translate([2.5,0,2.5]) // gane 1mm
    cube([45,30,1.5]); // gane 1mm

    translate([3,3,0])
    cylinder(h=h/4,r=r_tor);
}
// tapa transversal de bateria par que no se salga
translate([58,2.5,2.5])
cube([2.5,28,18.8]);

// agujero para tornillo tapa
translate([35,55-2.5-6,h-2.5-6.0])
difference(){
    cube([10,6,h/4]);
    translate([5,3,0]) 
    cylinder(h=h/4,r=r_tor);
}




// TAPA ****************************************
/*
z_tapa = 21.55; // 29.55
m_err = 0.2;

translate([2.5+m_err,2.5,z_tapa]) 
difference(){
    cube([80-5-m_err*2,55-5-m_err,2.5]); 
    translate([(75-m_err*2)/2,50-3,0])
    cylinder(h=h/4,r=1.25);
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
*/
