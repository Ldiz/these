#ifndef BULK_H
#define BULK_H

#include "constants.hpp"

typedef struct {
  void  (*dynFunction) (double* f, void* selfData);
  void* selfData;
} Node_Dynamics;

typedef struct{
  Node_Dynamics* ForcesDynamics;
  double         Fx, Fy;
} ForcesData;

typedef struct {
  double    f[Nb];
  Node_Dynamics* dynamics;
} Node;

void constructNode(Node* node);
void initEq(Node* node, double rho, double ux, double uy, double theta);

typedef struct {
  int lx, ly;               // lx*ly lattice
  Node*  memoryChunk;       // contiguous raw memory
  Node*  tmpMemoryChunk;    // contiguous raw tmp memory
  Node** lattice;           // lattice, points to raw memory
  Node** tmpLattice;        // tmp lasttice, points to raw memory
} Simulation;

void constructSim(Simulation* sim, int lx, int ly);
void destructSim(Simulation* sim);
void setNodeDynamics(Simulation* sim, int iX, int iY,
                     Node_Dynamics* dyn);

void collide(Simulation* sim);
void propagate(Simulation* sim);
void makePeriodic(Simulation* sim);

void save(Simulation* sim, double, double);

/* some free helper functions                                    */
/*****************************************************************/
// compute density and velocity from the f's 
void computeMacros(double* f, double* rho,
                   double* ux, double* uy, double* theta);

// compute local equilibrium from rho, u and theta
double computeEq(int iF, double rho,
                 double ux, double uy, double theta);

// bgk collision term
void bgk(double* f, void* selfData);


#endif
