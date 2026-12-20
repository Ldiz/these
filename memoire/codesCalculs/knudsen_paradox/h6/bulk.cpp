#include <iostream>
#include <fstream>
#include <iomanip> 
#include <cstdlib>
#include <cmath>
#include "bulk.hpp"
#include "bound.hpp"
#include "constants.hpp"

using namespace std;

/* struct Node, methods                                          */
/*****************************************************************/

// initialize a node to default value
void constructNode(Node* node)
{
  for (int iF=0 ; iF < Nb ; ++iF)
    {
      node->f[iF] = 0.;
    }
  
  node->dynamics = 0;
}

// initialize a node to its local equilibrium term
void initEq(Node* node, double rho, double ux, double uy, double theta)
{
  for (int iF=0 ; iF < Nb ; ++iF)
    {
      node->f[iF] = computeEq(iF, rho, ux, uy, c02 + theta);
    }
}

/* struct Simulation, methods                                    */
/*****************************************************************/

// allocate memory for a full simulation ("constructor")
void constructSim(Simulation* sim, int lx, int ly)
{
  sim->lx = lx;
  sim->ly = ly;
  
  sim->memoryChunk       = (Node*) calloc(lx*ly, sizeof(Node));
  sim->tmpMemoryChunk    = (Node*) calloc(lx*ly, sizeof(Node));
  
  sim->lattice           = (Node**) calloc(lx, sizeof(Node*));
  sim->tmpLattice        = (Node**) calloc(lx, sizeof(Node*));
  
  for (int iX=0; iX < lx ; ++iX)
    {
      sim->lattice[iX] = sim->memoryChunk + iX*ly;
      sim->tmpLattice[iX] = sim->tmpMemoryChunk + iX*ly;
      
      for (int iY=0; iY < ly ; ++iY)
        {
          constructNode(&(sim->lattice[iX][iY]));
          constructNode(&(sim->tmpLattice[iX][iY]));
        }
    }
}

// free the memory for the simulation ("destructor")
void destructSim(Simulation* sim)
{
  free(sim->lattice);
  free(sim->memoryChunk);
  free(sim->tmpLattice);
  free(sim->tmpMemoryChunk);
}

// specify the dynamics for a given lattice site
void setNodeDynamics(Simulation* sim, int iX, int iY, Node_Dynamics *dyn)
{
  sim->lattice[iX][iY].dynamics = dyn;
  sim->tmpLattice[iX][iY].dynamics = dyn;
}

// apply collision step to a lattice node
inline static void collideNode(Node* node)
{
  node->dynamics->dynFunction(node->f,
                              node->dynamics->selfData);
}

// apply collision step to all lattice nodes
void collide(Simulation* sim)
{
  for (int iX=0; iX < sim->lx; ++iX)
    {
      for (int iY=0; iY < sim->ly; ++iY)
        {
          collideNode(&(sim->lattice[iX][iY]));
        }
    }
}
// ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
// Propagation step -- mimod


// Minmod Psi function
double psi(double r)
{
  if(r < 0.)
    return(0.);
  else
    if(r < 1.)
      return(r);
    else
      return(1.);
}

void propagate(Simulation* sim)
{
  int lx = sim->lx;
  int ly = sim->ly;
  int next, pre, pre2;
  
  Node** swapLattice;
  
  // -- X --
  for (int iX=0; iX < lx; ++iX)
    {
      for (int iY=0; iY < ly; ++iY)
        {
          for (int iF=0; iF < Nb; ++iF)
            {
              next  = (iX +   cTr[iF][0] + 2*lx)%lx;
              pre   = (iX -   cTr[iF][0] + 2*lx)%lx;
              pre2  = (iX - 2*cTr[iF][0] + 2*lx)%lx;
               
              double ra = (sim->lattice[iX][iY].f[iF] - sim->lattice[pre][iY].f[iF])
                /(sim->lattice[next][iY].f[iF] - sim->lattice[iX][iY].f[iF]);   // +1/2
              double rb = (sim->lattice[pre][iY].f[iF] - sim->lattice[pre2][iY].f[iF])
                /(sim->lattice[iX][iY].f[iF] - sim->lattice[pre][iY].f[iF]);    // -1/2
              
              sim->tmpLattice[iX][iY].f[iF] = sim->lattice[iX][iY].f[iF]
                - abs(c[iF][0])*(sim->lattice[iX][iY].f[iF] - sim->lattice[pre][iY].f[iF])
                - abs(c[iF][0])*(1-abs(c[iF][0]))/2.
                *(psi(ra)*(sim->lattice[next][iY].f[iF] - sim->lattice[iX][iY].f[iF])
                  - psi(rb)*(sim->lattice[iX][iY].f[iF] - sim->lattice[pre][iY].f[iF]));
            }          
        }
    }
  
  // Swap X
  swapLattice = sim->lattice;
  sim->lattice = sim->tmpLattice;
  sim->tmpLattice = swapLattice;
  
  // -- Y --
  for (int iX=0; iX < lx; ++iX)
    {
      for (int iY=0; iY < ly; ++iY)
        {
          for (int iF=0; iF < Nb; ++iF)
            {
              if (cTr[iF][1] > 0)
                {
                  next  = iY +   cTr[iF][1];
                  pre   = iY -   cTr[iF][1];
                  pre2  = iY - 2*cTr[iF][1];

                  if (iY == 1 || iY == ly-1)
                    {
                      sim->tmpLattice[iX][iY].f[iF] = (1-abs(c[iF][1]))*sim->lattice[iX][iY].f[iF]
                        + abs(c[iF][1])*(sim->lattice[iX][pre].f[iF]);
                    }
                  
                  if (iY >= 2 && iY <= ly-2)
                    {
                      double ra = (sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF])
                        /(sim->lattice[iX][next].f[iF] - sim->lattice[iX][iY].f[iF]);   // +1/2
                      double rb = (sim->lattice[iX][pre].f[iF] - sim->lattice[iX][pre2].f[iF])
                        /(sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF]);    // -1/2
                      
                      sim->tmpLattice[iX][iY].f[iF] = sim->lattice[iX][iY].f[iF]
                        - abs(c[iF][1])*(sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF])
                        - abs(c[iF][1])*(1-abs(c[iF][1]))/2.
                        *(psi(ra)*(sim->lattice[iX][next].f[iF] - sim->lattice[iX][iY].f[iF])
                          - psi(rb)*(sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF]));
                    }
                }
              
              if (cTr[iF][1] < 0)
                {
                  next  = iY +   cTr[iF][1];
                  pre   = iY -   cTr[iF][1];
                  pre2  = iY - 2*cTr[iF][1];
                  
                  if (iY == 0 || iY == ly-2)
                    {
                      sim->tmpLattice[iX][iY].f[iF] = (1-abs(c[iF][1]))*sim->lattice[iX][iY].f[iF]
                        + abs(c[iF][1])*(sim->lattice[iX][pre].f[iF]);
                    }
                  
                  if (iY >= 1 && iY <= ly-3)
                    {
                      double ra = (sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF])
                        /(sim->lattice[iX][next].f[iF] - sim->lattice[iX][iY].f[iF]);   // +1/2
                      double rb = (sim->lattice[iX][pre].f[iF] - sim->lattice[iX][pre2].f[iF])
                        /(sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF]);    // -1/2
                      
                      sim->tmpLattice[iX][iY].f[iF] = sim->lattice[iX][iY].f[iF]
                        - abs(c[iF][1])*(sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF])
                        - abs(c[iF][1])*(1-abs(c[iF][1]))/2.
                        *(psi(ra)*(sim->lattice[iX][next].f[iF] - sim->lattice[iX][iY].f[iF])
                          - psi(rb)*(sim->lattice[iX][iY].f[iF] - sim->lattice[iX][pre].f[iF]));
                    }
                }
            }
        }
    }
  
  // Swap Y
  swapLattice = sim->lattice;
  sim->lattice = sim->tmpLattice;
  sim->tmpLattice = swapLattice;
  
}


// save data to disk
void save(Simulation* sim, double umax, double theta0)
{
  int lx = sim->lx;
  int ly = sim->ly;
 
  ofstream o;
  
  o.precision(PRECISION);
   
  o.open("sim.res", ofstream::app);
  for (int iY=0; iY < ly; ++iY) {
    for (int iX=0; iX < lx; ++iX){ 
      double rho, ux, uy, theta;
      computeMacros(sim->lattice[iX][iY].f, &rho, &ux, &uy, &theta);
      o << iX <<" "<< iY <<" "<<
        rho << " "<< ux <<" "<< uy  <<" "<< theta << endl;
    }
    o << endl;
  }
  o << endl << endl;
  o.close();
 
  o.open("profils.res", ofstream::app);
  
  for (int iY=0; iY < ly; ++iY) {
    double rho, ux, uy, theta;
    computeMacros(sim->lattice[lx/2][iY].f, &rho, &ux, &uy, &theta); 
    double q = 0.;
    for (int iF=0; iF < Nb; ++iF) {
      q +=  (c[iF][0]*c[iF][0] + c[iF][1]*c[iF][1])
        *c[iF][1]*sim->lattice[lx/2][iY].f[iF];
    }

    o << rho << " "<< ux/umax <<" "<< uy/umax  
      <<" "<< theta/theta0 <<" "<< rho*theta/theta0 <<" "<< q << "\n";
  }
  
  o << "\n\n"; o.close();   
}

/* some free helper functions                                    */
/*****************************************************************/

void computeMacros(double* f, double* rho,
                   double* ux, double* uy, double* theta)
{
  double rhoTmp=0;
  double uxTmp=0;
  double uyTmp=0;
  double thetaTmp=0;
  
  for(int iF=0; iF<Nb; ++iF)
    {
      rhoTmp   += f[iF];
      uxTmp    += c[iF][0]*f[iF];
      uyTmp    += c[iF][1]*f[iF];
      thetaTmp += (c[iF][0]*c[iF][0] + c[iF][1]*c[iF][1])*f[iF];
    }
  
  *rho = rhoTmp;
  *ux  = uxTmp/(*rho);
  *uy  = uyTmp/(*rho);
  *theta = (thetaTmp/(*rho) -  (*ux)*(*ux) - (*uy)*(*uy))/2.;
}

// compute local equilibrium from rho and u
double computeEq(int iF, double rho,
                 double ux, double uy, double theta)
{
  double c2  = c[iF][0]*c[iF][0] + c[iF][1]*c[iF][1];
  double cu  = c[iF][0]*ux + c[iF][1]*uy;
  double cu2 = cu*cu;
  double cu3 = cu2*cu;
  double u2  = ux*ux + uy*uy;
    
  return  w[iF] * rho * (1. + k*cu + k2on2*cu2  - kon2*u2
                         + kon2*(theta - c02)*(k*c2-2));
  
}

// bgk collision term with external force
void bgk(double* f, void* selfData)
{
  ForcesData* data = (ForcesData*) selfData;
  double omega = *((double*)data->ForcesDynamics->selfData);
  double Fx = data->Fx;
  double Fy = data->Fy;
  double rho, ux, uy, theta;

  computeMacros(f, &rho, &ux, &uy, &theta);
  ux += Fx/(omega*rho);
  uy += Fy/(omega*rho);

  for(int iF=0; iF<Nb; ++iF)
    {
      f[iF] *= (1-omega);
      f[iF] += omega * computeEq(iF, rho, ux, uy, theta);
    }
}
