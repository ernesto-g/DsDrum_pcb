$fn=30;
h = 40;

difference(){
    cube([80,55,h]);

    translate([2.5,2.5,0])
        cube([80-5,55-5,h]);    
    
    // resto los agujeros
    translate([3,3,0])
    cylinder(h=h/4,r=1.25);    
    translate([77,3,0])
    cylinder(h=h/4,r=1.25);      
    translate([3,52,0])
    cylinder(h=h/4,r=1.25);    
    translate([77,52,0])
    cylinder(h=h/4,r=1.25);  

    // resto agujeros para trabita de tapa
    for(i =[0:2]){
        translate([18.55 + i*18.75,0,h-2.55]) 
        cube([5.4,2.5,1.4]);
}
};

// Columnas menos agujeros
for(i =[0:1]){
    difference(){
        translate([3+(i*74),3,0])
        cylinder(h=h/4,r=3);

        translate([3+(i*74),3,0])
        cylinder(h=h/4,r=1.25);
    };
};

for(i =[0:1]){
    difference(){
        translate([3+(i*74),52,0])
        cylinder(h=h/4,r=3);

        translate([3+(i*74),52,0])
        cylinder(h=h/4,r=1.25);
    };
};

// soporte de bateria
translate([2.5,20,3.5])
cube([45,2.5,32]);

difference(){
    translate([2.5,0,3.5])
    cube([45,20,2.5]);

    translate([3,3,0])
    cylinder(h=h/4,r=1.25);
}
// tapa transversal de bateria par que no se salga
translate([60,2.5,3.5])
#cube([2.5,20,32]);

// agujero para tapa
translate([35,55-2.5-6,h-2.5-10])
difference(){
    cube([10,6,h/4]);
    translate([5,3,0]) 
    cylinder(h=h/4,r=1.25);
}




// TAPA ****************************************
/*
z_tapa = 37.5;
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
