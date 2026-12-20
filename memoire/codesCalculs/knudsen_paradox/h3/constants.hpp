#ifndef CONST_H
#define CONST_H

#include <cmath>

#define PRECISION 20

// Number of beams
static const int Nb = 9;

// Number of beams in a given direction
static const int NbDir = 3;

static const int Up[NbDir]   = {6,2,5};
static const int Down[NbDir] = {7,4,8};

/* References velocity and temperature                 */
/*******************************************************/
static const double c0 = 1. / sqrt(3.);
static const double c02 = c0 * c0;
static const double k = 1./c02;
static const double kon2 = k/2.;
static const double k2 = k*k;
static const double k2on2 = k2/2.;
static const double k3 = k*k*k;
static const double k3on6 = k3/6.;

/* Velocities                                          */
/*******************************************************/
static const double c[Nb][2] = {
  {0.,0.},                               // $ e_0 $
  {1.,0.}, {0.,1.}, {-1.,0.}, {0.,-1.},  // $ e_{1,2,3,4} $
  {1.,1.}, {-1.,1.}, {-1.,-1.}, {1.,-1.} // $ e_{5,6,7,8} $
};

/* Weights                                             */
/*******************************************************/
static const double w[Nb] = { 
  4./9.,                         // $ w_0 $
  1./9., 1./9., 1./9., 1./9.,    // $ w_{1,2,3,4} $
  1./36., 1./36., 1./36., 1./36. // $ w_{5,6,7,8} $
};

static const int cTr[Nb][2] =
  {
    {0,0},                         // $ e_0 $
    {1,0}, {0,1}, {-1,0}, {0,-1},  // $ e_{1,2,3,4} $
    {1,1}, {-1,1}, {-1,-1}, {1,-1} // $ e_{5,6,7,8} $
  };

#endif
