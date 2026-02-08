$fn=30;
h = 24;
r_tor = 2.7/2; // diametro para tornillo: 2.7
/*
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
*/


//translate([0,0,-19])
//#cube([10,10,9]);

// FRENTE
h_frente = 9.5;
diametro_pulsador=6;
module frente()
{
    difference(){
        //cube([80,55,h_frente]);
        rotate([0,90,0])
        color("#008000")
        roundedcube(h_frente,55,80,2);
        
        translate([1,1,-h_frente+1])
        cube([80-2,55-2,h_frente]);
        
        // AGUJERO POTE
        translate([19.75,11.4,-h_frente-1])
        cylinder(h_frente,r=3.7);
        //_____________
        
        // Agujeros pulsadores
        
        for(i =[0:3]){
            translate([36 + i*12,9.5,-h_frente-1]) 
            cylinder(h_frente,r=(diametro_pulsador/2));
        }               
        for(i =[0:3]){
            translate([36 + i*12,26.5,-h_frente-1]) 
            cylinder(h_frente,r=(diametro_pulsador/2));
        }     
        
        //______________________
        
        // Agujero led
        translate([74,39.25,-h_frente-1]) 
        cylinder(h_frente,r=1.7);
        //______________
        
        //ranura plugs sync
        translate([47-1,50,-h_frente+3]) 
        cube([28-0.5,10,h_frente]);        
        translate([27.25,50,-h_frente+3]) 
        cube([13.5,10,h_frente]);
        //__________________
        
        // ranura llave
        translate([18.5-3.3-0.3,50-0.30-1.55,-h_frente]) 
        cube([9+0.6,4.3,6]);                
        //__________________
        
        //textos titulo
       
        rotate([0,180,0])
        translate([-30,35,h_frente-0.4])
        scale([0.6,0.6,0.6])        
        linear_extrude(2)
        #text("DS", font="kevin eleven");

        rotate([0,180,0])
        translate([-23,28,h_frente-0.4])
        scale([0.6,0.6,0.6])        
        linear_extrude(2)
        #text("DRUM", font="kevin eleven");
       
        //________
        
    // textos numeros 1-4
   
    rotate([0,180,0])
    translate([-73.2,31,h_frente - 0.4]) // lo hundo 0.4
    linear_extrude(2)
    import("iconos_numeros.svg"); 
   
    /*
    rotate([0,180,0])
    translate([-74,31,h_frente-0.4])
    scale([0.6,0.6,0.6])        
    linear_extrude(2)
    #text("1", font="kevin eleven");

    rotate([0,180,0])
    translate([-62.25,31,h_frente-0.4])
    scale([0.6,0.6,0.6])        
    linear_extrude(2)
    #text("2", font="kevin eleven");

    rotate([0,180,0])
    translate([-50.25,31,h_frente-0.4])
    scale([0.6,0.6,0.6])        
    linear_extrude(2)
    #text("3", font="kevin eleven");

    rotate([0,180,0])
    translate([-38.9,31,h_frente-0.4])
    scale([0.6,0.6,0.6])        
    linear_extrude(2)
    #text("4", font="kevin eleven");
    */
    //____________     

   
    // iconos abajo
    rotate([0,180,0])
    translate([-75.4,15,h_frente - 0.4]) // lo hundo 0.4
    linear_extrude(2)
    import("iconos_abajo.svg"); 
    //____________
    
    // iconos arriba
    rotate([0,180,0])
    translate([-35.9,48,h_frente - 0.4]) // lo hundo 0.4
    linear_extrude(2)
    import("auris.svg"); 
    
    rotate([0,180,0])
    translate([-53.75-3.25,48,h_frente - 0.4]) // lo hundo 0.4
    linear_extrude(2)
    import("sync_in.svg"); 
    
    rotate([0,180,0])
    translate([-67.25-3.25,48,h_frente - 0.4]) // lo hundo 0.4
    linear_extrude(2)
    import("sync_out.svg"); 
    //____________    
  

        // ESQUINAS****************************
        // abajo derecha
        translate([2.1,2.1,-h_frente-1])
        cylinder(h_frente,r=3.8);    
        
        // abajo izq
        translate([2.1 + 75.9,2.1,-h_frente-1])
        cylinder(h_frente,r=3.8); 
     
        // arriba derecha
        translate([2.1,2.1+51,-h_frente-1])
        cylinder(h_frente,r=3.8);   
        
        // arriba izq
        translate([2.1+ 75.9,2.1+51,-h_frente-1])
        cylinder(h_frente,r=3.8);         
        //************************************
    } // FIN DIFFERENCE


    
    
    // agujeros pulsadores
    for(i =[0:3]){
        translate([36 + i*12,9.5,-h_frente+1]) 
        difference(){
            cylinder(2.5,r=(diametro_pulsador/2)+2);
            translate([-((diametro_pulsador/2)+2),-2,0])
            cube([(diametro_pulsador)+4,4,5]);
            cylinder(h_frente,r=(diametro_pulsador/2));
        }        
    }

    for(i =[0:3]){
        translate([36 + i*12,26.5,-h_frente+1]) 
        difference(){
            cylinder(2.5,r=(diametro_pulsador/2)+2);
            translate([-((diametro_pulsador/2)+2),-2,0])
            cube([(diametro_pulsador)+4,4,5]);
            cylinder(h_frente,r=(diametro_pulsador/2));
        }        
    }

    // ESQUINAS****************************
    // abajo derecha
    difference(){
        translate([3,3,-1])
        cylinder(1,r=3);    
        translate([3,3,-1])
        #cylinder(2,r=(3/2));
    }
    // abajo izq
    difference(){
        translate([3+ 74,3,-1])
        cylinder(1,r=3);    
        translate([3+ 74,3,-1])
        cylinder(2,r=(3/2));
    }  
  
    // arriba derecha
    difference(){
        translate([3,3+49,-1])
        cylinder(1,r=3);    
        translate([3,3+49,-1])
        cylinder(2,r=(3/2));
    }   
   
    // arriba izq
    difference(){
        translate([3+ 74,3+49,-1])
        cylinder(1,r=3);    
        translate([3+ 74,3+49,-1])
        cylinder(2,r=(3/2));
    }  
    //************************************   
   
    translate([3.2,3.2,-8.5])
    paredCurva();
    
    translate([80-3.2,3.2,-8.5])
    rotate([0,0,90])
    paredCurva();    

    translate([3.2,55-3.2,-8.5])
    rotate([0,0,-90])
    paredCurva();
    
    translate([80-3.2,55-3.2,-8.5])
    rotate([0,0,-180])
    paredCurva();    
    
}

module boton(){
    //base
    cylinder(1,r=(diametro_pulsador/2)+2);
    //rectangulo
    translate([ -((diametro_pulsador/2)+2),-2+0.1,0])
    cube([((diametro_pulsador/2)+2)*2,4-0.2,2.5]);
    //boton
    cylinder(5.5,r= (diametro_pulsador/2)-0.20);
}

module llaveAlargue()
{
    ancho=4.0;
    difference(){
        union(){
            //largo
            cube([ancho,4.5,8]);
            //base
            translate([-0.5,-2.75,0])
            cube([ancho+1,10,1]);
        }    
        //agujero
        translate([(ancho/2) - (2.1/2),(4.5/2) - (2.1/2),0])
        cube([2.1,2.1,3.3]);
        
        // ranuras
        for(i =[0:6]){
            translate([-0.15+1*i,-1,7.5])
            cube([0.3,10,1]);    
        }
    }
}
module tornillo()
{
    difference(){
        color("#FF0000")
        cylinder(h=15,r=5.3/2,center=true);
        cylinder(h=1.7,r=2.7/2,center=true);
    }
}
module paredCurva()
{
    difference(){        
        cylinder(h_frente-1,r=3.8);
        translate([-1,-1,-0.5])
        cylinder(h_frente+1,r=3.7);
        rotate([0,0,135])
        translate([-4.5,0,-0.5])
        cube([10,1,h_frente+1]);
    }    
}

// Frente
translate([0,0,-10])
frente();

//translate([2.9,2.9,-11.9])
//tornillo();

//Boton
//rotate([180,0,0])
//translate([36,-9.5,14.95])
//boton();

//llave
//rotate([180,0,90])
//translate([48.25,19.0,14.0])
//llaveAlargue();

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


module roundedcube(xx, yy, height, radius) {

    difference(){

        cube([xx,yy,height]);

        /*
        difference(){
            translate([-.5,-.5,-.2])
            cube([radius+.5,radius+.5,height+.5]);

            translate([radius,radius,height/2])
            cylinder(height,radius,radius,true);
        }
        */
        translate([xx,0,0])
        rotate(90)
        difference(){
            translate([-.5,-.5,-.2])
            cube([radius+.5,radius+.5,height+.5]);

            translate([radius,radius,height/2])
            cylinder(height,radius,radius,true);
        }

        translate([xx,yy,0])
        rotate(180)
        difference(){
            translate([-.5,-.5,-.2])
            cube([radius+.5,radius+.5,height+.5]);

            translate([radius,radius,height/2])
            cylinder(height,radius,radius,true);
        }

        /*
        translate([0,yy,0])
        rotate(270)
        difference(){
            translate([-.5,-.5,-.2])
            cube([radius+.5,radius+.5,height+.5]);

            translate([radius,radius,height/2])
            cylinder(height,radius,radius,true);
        }*/
    }
}


