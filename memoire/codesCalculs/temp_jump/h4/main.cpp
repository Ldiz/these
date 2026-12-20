/**
 * @file   main.cpp
 * @author Léonard de Izarra <leonardizarra@gmail.com>
 * @date   Wed Jan 12 21:08:31 2011
 */

#include "maBLB.hpp"
#include "geometry.hpp"
#include "quad.hpp"

const size_t TD=2;
const size_t Lx=4, Ly=50;


// const size_t TN=9;
// void Create_velocity_space () { 
//   std::ofstream o; 
//   o.precision(PRECISION);
//   o.open("vspace.txt", std::ofstream::app);
//   typedef Quad2D<3> A;
//   typedef A::Iterator Iter;
//   A Q;
//   Q.rescale(1./Q.c0(),1.);
//   o << Q.c0() << "\n";
//   for (Iter i=i.begin(); i!=i.end(); ++i) {
//       for (Iter j=j.begin(); j!=j.end(); ++j) {
//           o << Q.c(i,j,0) << " " 
//             << Q.c(i,j,1) << " " 
//             << Q.w(i,j)   << " ";
//       } //~ for j
//   } //~ for i
//   o.close();
// } //~ Creat_velocity_space ()

const size_t TN=16;
void Create_velocity_space () { 
  std::ofstream o; 
  o.precision(PRECISION);
  o.open("vspace.txt", std::ofstream::app);
  typedef Quad2D<4> A;
  typedef A::Iterator Iter;
  A Q;
  Q.rescale(1./Q.c0(),1.);
  o << Q.c0() << "\n";
  for (Iter i=i.begin(); i!=i.end(); ++i) {
      for (Iter j=j.begin(); j!=j.end(); ++j) {
          o << Q.c(i,j,0) << " " 
            << Q.c(i,j,1) << " " 
            << Q.w(i,j)   << " ";
      } //~ for j
  } //~ for i
  o.close();
} //~ Creat_velocity_space ()

// const size_t TN=41;
// void Create_velocity_space () { 
//   std::ofstream o; 
//   o.precision(PRECISION);
//   o.open("vspace.txt", std::ofstream::app);
//   typedef Quad2D<4> H4;
//   typedef Quad2D<5> H5;
//   typedef H4::Iterator IterH4;
//   typedef H5::Iterator IterH5;
//   H4 Q4; H5 Q5;
//   Q5.rescale(1./Q5.c0(),.5);
//   Q4.rescale(1./Q5.c0(),.5);
//   o << Q5.c0() << "\n";
//   double sumW = 0;
//   for (IterH4 i=i.begin(); i!=i.end(); ++i)
//     {
//       for (IterH4 j=j.begin(); j!=j.end(); ++j)
//         {
//           o << Q4.c(i,j,0) << " " 
//             << Q4.c(i,j,1) << " " 
//             << Q4.w(i,j)   << " ";
//         }
//     }
//   for (IterH5 i=i.begin(); i!=i.end(); ++i)
//     {
//       for (IterH5 j=j.begin(); j!=j.end(); ++j)
//         {
//           o << Q5.c(i,j,0) << " " 
//             << Q5.c(i,j,1) << " " 
//             << Q5.w(i,j)   << " ";
//         }
//     }

//   o.close();
// } //~ Creat_velocity_space ()


void Create_geometry () {
  Geom G(Lx,Ly,1); 

  for (size_t iX = 0; iX != Lx; ++iX) {
    for (size_t iY = 0; iY != Ly; ++iY) { 
      if ( iY == 0 || iY == Ly-1)  G.set_node_type(iX, iY, 0, Solid);
      else G.set_node_type(iX, iY, 0, Fluid);
    } //~ for iY
  } //~ for iX

  G.creat_boundary(); 
  G.save("in_geom.txt");
  G.save_with_coord("coord_geom.txt");
  G.infos();
} //~ Geometry ()

void Init (Lattice<TD,TN> & Lattice, double Kn, double Ma, double deltaT) {

  double theta0 = Lattice.theta0(0,0,0);
  double uMax = Ma * std::sqrt(theta0);
  double nu0 = Kn * (double)Ly * std::sqrt(theta0) / std::sqrt(2.5);

  for (size_t iX = 0; iX != Lattice.size(0); ++iX) {
    for (size_t iY = 0; iY != Lattice.size(1); ++iY) { 
      Lattice.set_omega0(iX, iY, 0, 1./(nu0/theta0 + .5));  
      Lattice.set_Fext(iX, iY, 0, 0, 0);
      Lattice.set_Fext(iX, iY, 0, 1, 0.);
      Lattice.set_rho(iX, iY, 0, 1.);
      Lattice.set_rho0(iX, iY, 0, 1.);

      for (size_t axis = 0; axis != Lattice.dimension(); ++axis) {
        Lattice.set_u(iX, iY, 0, axis, 0.);           
      } //~ for axis
        
      Lattice.set_theta(iX, iY, 0, Lattice.theta0(0,0,0)); 

      if (iY == 0) {
        //        Lattice.set_u(iX, iY, 0, 0, 0);  
        Lattice.set_theta(iX, iY, 0,  theta0*(1.+deltaT/2.));
      }
      if (iY == Ly-1) {
        //   Lattice.set_u(iX, iY, 0, 0, 0); 
        Lattice.set_theta(iX, iY, 0, theta0*(1.-deltaT/2.));
      }
 
      Lattice.set_f2feq(iX, iY, 0);
    } //~ for iY
  } //~ for iX

} //~ Init ()

void Save (Lattice<TD,TN> & Lattice, double Kn, double Ma){

  double theta0 = Lattice.theta0(0,0,0); 
  double uMax = Ma * std::sqrt(theta0);
  std::ofstream o; 
  o.precision(PRECISION);
    
  o.open("profils.res", std::ofstream::app); 
  o << "#Kn = " << Kn << "\n";
  for (size_t iY = 0; iY != Lattice.size(1); ++iY) { 
    o << Lattice.rho(Lx/2, iY, 0) << " ";  
    o << Lattice.u(Lx/2, iY, 0, 0)/uMax << " ";  
    o << Lattice.u(Lx/2, iY, 0, 1)/uMax << " "; 
    o << Lattice.theta(Lx/2, iY, 0)/theta0 << " "; 
    o << Lattice.rho(Lx/2, iY, 0)*Lattice.theta(Lx/2, iY, 0)/theta0 << " "; 
    o << std::endl;
  } //~ for iY
  o << "\n\n";
  o.close(); 
} //~ Save ()

int main(int argc, char *argv[]) {  
  std::ofstream results; 
  results.precision(PRECISION);

  system("rm -f *.res  vspace.txt *_geom.txt");

  // L : Lattice<Dimension, Total_number_of_beams> ...
  Lattice<TD,TN> L;

  // Init.
  std::cout << "Initialisation ... \n";
  
  std::cout << "Creat geometry ... \n";
  Create_geometry();

  std::cout << "Load geometry ... \n";
  L.load_geometry("in_geom.txt");

  std::cout << "Creat velocity space ... \n";
  Create_velocity_space();
  std::cout << "Load velocity space ... \n";
  L.load_velocity_space("vspace.txt");

  std::cout << "Initialisation ... \n";  

  // The Mach number (Ma = uMax/c0).
  double Ma = .05;  

  double deltaT = .1;

  // The Knudsen number.  
  double Q;
  for (double Kn = .005; Kn <= 10; Kn *= 2.) {  
  
    // Then Init...
    Init(L,Kn,Ma,deltaT);

    // Main loop over time ...
    bool conv = false; double last = 1., present, epsilon = 5e-10;      
    size_t time = 0, save_step = 10;
 
    clock_t init_time = clock();

    while ( !conv ) { 

      L.propagate_and_collide(); 

      // Convergence test.
      present = 0.;
      for (size_t iY = 0; iY != Ly; ++iY) {
        L.compute_macros(Lx/2.,iY,0);
        present += std::abs(L.theta(Lx/2,iY,0));
      } //~ for iY

      if ( time % save_step == 0 ) {  
        //Save(L,Kn,Ma); 
        std::cout << "espilon = " << std::abs(present - last) << "\n";
      } time++;

      if ( std::abs(present - last) < epsilon ) {
        Save(L,Kn,Ma);
        conv = true;
      } //~ if (conv)
      last = present;
      //~ Convergence test.
  
    } //~ while ( !conv )


  } //~ for Kn

  // The End.
  std::cout << "\nThe Simulation is done.\n";
  return 0;
}
