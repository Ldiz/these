#include <iostream> 
#include <fstream>
#include <cstdlib>
#include <cmath>
#include "bulk.hpp"
#include "bound.hpp"
#include "constants.hpp"
#include <ctime>

using namespace std;

/*_________________ Globals Variables _________________*/
int lx, ly;
int maxT, tSave;
double uMax, Re, Kn, nu, omega, Fx, Fy;

/* Fluid                                               */
/*******************************************************/
Node_Dynamics  bgkDynamics = {&bgk, (void*)&omega};
ForcesData     gravity     = {&bgkDynamics, 0., 0.};
Node_Dynamics  fluidGrav   = {&bgk, (void*)&gravity};

/* Kinetic boundary                                    */
/*******************************************************/
BoundData     BoundUp   = {&bgkDynamics, 0., 0., 0.};
Node_Dynamics UpB        = {&kinUp, (void*)&BoundUp};

BoundData     BoundDown = {&bgkDynamics, 0., 0.0, 0.};
Node_Dynamics DownB = {&kinDown, (void*)&BoundDown};

/* The main object containing the simulation           */
/*******************************************************/
Simulation sim;

/*______________ End - Globals Variables ______________*/
void setConstants(double Kn)
{
  ifstream f; f.open("input");
  if (f.is_open())
    {
      f >> lx >> ly >> uMax;
      f.close();
    }

  nu    = Kn * ly * c0 / sqrt(2.5);
  omega = 1. / ( nu / c02 + 1./2. );
  //cout << omega << endl;
  gravity.Fx = 8. * uMax * nu / (ly * ly);
  gravity.Fy = 0.;
}

// Specify the geometry of the simulation
void iniGeometry(bool init)
{
 
    for(int iX=0; iX < lx; ++iX) {
      for(int iY=0; iY < ly; ++iY) {
        initEq(&sim.lattice[iX][iY], 1., 0., 0., 0.);
        setNodeDynamics(&sim, iX, iY, &fluidGrav);      
      }
    }
  
    for (int iX=0; iX < lx; ++iX) {
      setNodeDynamics(&sim, iX, 0 , &DownB);
      setNodeDynamics(&sim, iX, ly-1, &UpB);
    }
   
}

int main(int argc, char *argv[])
{
  bool _init_ = false;   

  for (Kn = .005; Kn <= 10; Kn *= 2) {
    //if (Kn >= .01) {
      
      setConstants(Kn);  
      //if (!_init_) 
      constructSim(&sim, lx, ly);  
      iniGeometry(_init_); _init_ = true;

      int conv = 0;
      double last = 10.;
      double pres;
      double ux, uy, uNorm, rho, theta;
      
      clock_t init_time = clock();
      /* Main loop over time */ 
      size_t time = 0, save_step = 1000;
      while ( conv != 1 )
        {
          propagate(&sim);
          collide(&sim);
          //save(&sim);
          // ----- Conv
          pres = 0.;
          for (int iY=0; iY < ly; ++iY)
            {
              computeMacros(sim.lattice[lx/2][iY].f, &rho, &ux, &uy, &theta);
              pres += abs(ux);
            }  
          if ( time % save_step == 0 ) {  
            std::cout << "espilon = " << std::abs(pres - last) << "\n";
          } time++;

          if ( abs(pres - last) < 5e-9)
            {
              save(&sim, uMax, c02);
              conv = 1;
            }
          last = pres;
          // -----
        }

      std::ofstream results; 
      results.precision(PRECISION);
      results.open("results.res", std::ofstream::app); 
      double debit = 0;
      for (int iY=1; iY < ly-1; ++iY)
        {
          computeMacros(sim.lattice[lx/2][iY].f, &rho, &ux, &uy, &theta);
          debit += rho*ux;
        }
      double ux2;
      computeMacros(sim.lattice[lx/2][1].f, &rho, &ux, &uy, &theta);
      computeMacros(sim.lattice[lx/2][2].f, &rho, &ux2, &uy, &theta);

      results << Kn << " " << c0 * debit / ( 6 * uMax * nu ) 
              << " " << std::max(0., (2*ux - ux2)/(uMax*c0))
              << " " << (clock()-init_time)/(double)CLOCKS_PER_SEC 
              << " " << time
              << "\n";
    }
  // }

  destructSim(&sim);
  return(0);
}

