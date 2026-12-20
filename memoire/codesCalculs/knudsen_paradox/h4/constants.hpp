#ifndef CONST_H
#define CONST_H

#include <cmath>

#define PRECISION 20

// Number of beams
static const int Nb = 16;

// Number of beams in a given direction
static const int NbDir = 8;

static const int Up[NbDir] = {0,1,4,5,6,7,12,13};
static const int Down[NbDir] = {2,3,8,9,10,11,14,15};

// Some constants
static const double c0 = 1./sqrt(3.+sqrt(6.));
static const double c02 = c0*c0;
static const double k = 1./c02;
static const double kon2 = k/2.;
static const double k2 = k*k;
static const double k2on2 = k2/2.;
static const double k3 = k*k*k;
static const double k3on6 = k3/6.;

// Velocities
static const double a = (sqrt(3.-sqrt(6.)))/(sqrt(3.+sqrt(6.)));
static const double c[Nb][2] =
  {   
    {a,a}, {-a,a}, {-a,-a}, {a,-a},   // $ e_{0,1,2,3} $
    {1,a}, {a,1}, {-a,1}, {-1,a},     // $ e_{4,5,6,7} $
    {-1,-a}, {-a,-1}, {a,-1}, {1,-a}, // $ e_{8,9,10,11} $
    {1,1},{-1,1},{-1,-1},{1,-1}       // $ e_{12,13,14,15} $
  };

// Weights
static const double w1 = 1./(240.-96.*sqrt(6.));
static const double w2 = 1./48.;
static const double w3 = 1./(240.+96.*sqrt(6.));
static const double w[Nb] =
  { 
    w1, w1, w1, w1,    // $ w_{0,1,2,3} $
    w2, w2, w2, w2,    // $ w_{4,5,6,7} $
    w2, w2, w2, w2,    // $ w_{8,9,10,11} $
    w3, w3, w3, w3,    // $ w_{12,13,14,15} $
  };

static const int cTr[Nb][2] =
 {    
    {1,1},{-1,1},{-1,-1},{1,-1},      // $ e_{0,1,2,3} $
    {1,1}, {1,1}, {-1,1}, {-1,1},     // $ e_{4,5,6,7} $
    {-1,-1}, {-1,-1}, {1,-1}, {1,-1}, // $ e_{8,9,10,11} $
    {1,1}, {-1,1}, {-1,-1}, {1,-1}    // $ e_{12,13,14,15} $
 };

#endif
