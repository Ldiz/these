#ifndef BOUNDARIES_H
#define BOUNDARIES_H

#include "bulk.hpp"

typedef struct{
  Node_Dynamics* BCDynamics;
  double    uNormW, uTanW, thetaW;
} BoundData;

/* Kinetics Boundary conditions                                  */
/*****************************************************************/

void kinUp(double* f, void* selfData);
void kinDown(double* f, void* selfData);

#endif

