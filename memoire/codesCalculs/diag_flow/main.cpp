/**
 * @file   main.cpp
 * @author Léonard de Izarra <leonardizarra@gmail.com>
 * @date   Wed Jan 12 21:08:31 2011
 */

#include "maBLB.hpp"
#include "geometry.hpp"
#include "quad.hpp"

const size_t TD=2, TN=25;
size_t Lx, Ly;

void Create_velocity_space () { 
  std::ofstream o; 
  o.precision(PRECISION);
  o.open("vspace.txt", std::ofstream::app);
  typedef Quad2D<5> A;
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

void Create_geometry () { 
  system("./png2txt geom40x40.png >| geom.txt");
  Geom G("geom.txt"); 
  G.creat_boundary(); 
  G.save("in_geom.txt");
  G.save_with_coord("coord_geom.txt");
  G.infos();
} //~ Geometry ()

void Init (Lattice<TD,TN> & Lattice, double Kn, double Ma) {
  Lx = Lattice.size(0);
  Ly = Lattice.size(1);
  double L = ((double)Ly - 2)/std::sqrt(2.);

  double c0 = std::sqrt(Lattice.theta0(0,0,0)); 
  double uMax = Ma * c0;
  double nu0 = (Kn * L * c0 / sqrt(2.5));

  for (size_t iX = 0; iX != Lattice.size(0); ++iX) {
    for (size_t iY = 0; iY != Lattice.size(1); ++iY) { 
      Lattice.set_omega0(iX, iY, 0, 1./(nu0 / (c0*c0) + 1./2.)); 
      Lattice.set_Fext(iX, iY, 0, 0, (8. * uMax * nu0 / (L*L))/std::sqrt(2.)); 
      Lattice.set_Fext(iX, iY, 0, 1, (8. * uMax * nu0 / (L*L))/std::sqrt(2.));

      Lattice.set_rho(iX, iY, 0, 1.);
      Lattice.set_rho0(iX, iY, 0, 1.);       
      for (size_t axis = 0; axis != Lattice.dimension(); ++axis) {
        Lattice.set_u(iX, iY, 0, axis, 0.);           
      } //~ for axis
      Lattice.set_theta(iX, iY, 0, Lattice.theta0(0,0,0));
    } //~ for iY
  } //~ for iX
 
  for (size_t iX = 0; iX != Lattice.size(0); ++iX) {
    for (size_t iY = 0; iY != Lattice.size(1); ++iY) { 
      Lattice.set_f2feq(iX, iY, 0);
    } //~ for iY
  } //~ for iX

} //~ Init ()


void Save (Lattice<TD,TN> & Lattice){

  std::ofstream o; 
  o.precision(PRECISION);
  o.open("sim.res", std::ofstream::app);

  for (size_t iX = 0; iX != Lattice.size(0); ++iX) {
    for (size_t iY = 0; iY != Lattice.size(1); ++iY) { 
      Lattice.compute_macros(iX, iY, 0);
      o << std::setprecision(12) << Lattice.rho(iX, iY, 0) << " "; 
      double u_sq = 0;
      for (size_t axis = 0; axis < Lattice.dimension(); ++axis) {
        o << std::setprecision(12) << Lattice.u(iX, iY, 0, axis) << " "; 
        u_sq += std::pow(Lattice.u(iX, iY, 0, axis),2);
      } //~ for axis
      o << std::setprecision(12) << std::sqrt(u_sq) << " ";
      o << std::setprecision(12) << (Lattice.theta(iX, iY, 0))/Lattice.theta0(0,0,0) << "\n";  
    } //~ for iY
    o <<  "\n";
  }//~ for iX
  o <<  "\n\n";
  o.close();
    
  o.open("u_vec.res", std::ofstream::app);
  for (size_t iX = 0; iX != Lattice.size(0); ++iX) {
    for (size_t iY = 0; iY != Lattice.size(1); ++iY) { 
      if ( (iX % 1 == 0) && (iY % 1 == 0)) {
        o << iX << " " << iY << " "; 
        for (size_t axis = 0; axis < Lattice.dimension(); ++axis)
          o << std::setprecision(12) << Lattice.u(iX, iY, 0, axis) << " "; 
        o << std::endl;
      } //~ if
    } //~ for iY
  }//~ for iX
  o << "\n\n";
  o.close();

} //~ Save ()

int main(int argc, char *argv[]) {  
  system("rm -f *.res sim.log vspace.txt *geom.txt");

  // Logs file.
  std::ofstream log; 
  log.precision(PRECISION);
  log.open("sim.log", std::ofstream::app); 
  log << "Simulation informations :\n";
  log << "Differential heated rotating annulus.\n";
  log << "Dimentions : 2D + 2D\n";
  log << "Geometry file : ./in_geom.txt\n";
  log << "Velocity space : H3\n";
  log << "Velocity file : ./vspace.txt\n";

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
  // The Knudsen number.
  double Kn = .1; 
  log << "Kn = " << Kn << "\n";
  // The Mach number (Ma = uMax/c0).

  double Ma = .1;  
  log << "Ma = " << Ma  << "\n"; 
  log << "uMax = " << Ma*std::sqrt(L.theta0(0,0,0)) << "\n";

  // Then Init...
  Init(L,Kn,Ma);
  log << "Sizes = (" << L.size(0) << ", " << L.size(1) << ")\n";
  log << "nu (kinematic viscosity) = " << L.theta0(0,0,0)*(L.omega(0,0,0)+1./2.) << "\n";
  log << "rho0 = " << L.rho0(0,0,0) << "\n";
  log << "c0 = " << std::sqrt(L.theta0(0,0,0)) << "\n";
  log << "tau0 = " << Kn*(Ly)/(sqrt(2.5)*std::sqrt(L.theta0(0,0,0)))+.5 << "\n";
  log << "Fext[] = (" << L.Fext(0,Ly/2,0,0) << ", " << L.Fext(0,Ly/2,0,1) << ")\n";

  // Main loop over time ...
  bool conv = false; double last = 1., present, epsilon = 1e-10;      
  std::cout << "Simulation is started ... \n";
  size_t time = 0, save_step = 100;
  log << "Convergence criterium = " << epsilon << "\n"; 
  log << "Results writing step = " << save_step << "\n";
  log.close();

  Save(L);  std::cout << "Index " << 0 << " is out ...\n";

  while ( 1 ) { 
    L.propagate_and_collide(); 
    if ( time % save_step == 0 ) { 
      Save(L); 
      std::cout << "Index " << time/save_step + 1 << " is out ...\n";
    } time++;

    // Convergence test.
    present = 0.;
    for (size_t iY = 0; iY != Ly; ++iY) {
      L.compute_macros(L.size(0)/2.,iY,L.size(2));
      present += std::abs(L.u(L.size(0)/2.,iY,L.size(2),0));
    } //~ for iY

    std::cout << "espilon = " << std::abs(present - last) << "\n";

    if ( std::abs(present - last) < epsilon ) {
      Save(L); 
      conv = true;
    } //~ if (conv)
    last = present;
    //~ Convergence test.
  
  } //~ while ( !conv )

  log.open("sim.log", std::ofstream::app); 
  log << "Number of iterations = " << time << "\n";
  log.close();

  // The End.
  std::cout << "\nThe Simulation is done.\n";
  return 0;
}
