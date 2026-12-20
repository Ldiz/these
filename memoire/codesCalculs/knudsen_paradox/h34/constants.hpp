#ifndef CONST_H
#define CONST_H

#include <cmath>

#define PRECISION 20

// Number of beams
static const int Nb = 25;

// Number of beams in a given direction
static const int NbDir = 11;

static const int Up[NbDir] = {16,10,9,13,6,2,5,22,15,14,21};
static const int Down[NbDir] = {17,11,12,20,7,4,8,23,18,19,24};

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
static const double a = c0 * sqrt(3);
static const double b = c0 * (sqrt(3.-sqrt(6.)));

static const double c[Nb][2] = {
  // H3
  {0,0},                          // e{0}
  {a,0},{0,a},{-a,0},{0,-a},      // e{1,2,3,4}
  {a,a},{-a,a},{-a,-a},{a,-a},    // e{5,6,7,8}
  // H4
  {b,b},{-b,b},{-b,-b},{b,-b},    // e{9,10,11,12}
  {1,b},{b,1},{-b,1},{-1,b},      // e{13,14,15,16}
  {-1,-b},{-b,-1},{b,-1},{1,-b},  // e{17,18,19,20}
  {1,1},{-1,1},{-1,-1},{1,-1}     // e{21,22,23,24}
};

// Weights
static const double w1 = 1./(2.*(240.-96.*sqrt(6.)));
static const double w2 = 1./(2.*48.);
static const double w3 = 1./(2.*(240.+96.*sqrt(6.)));

static const double w[Nb] = {
  // H3
  4./18.,                         // w_0 
  1./18., 1./18., 1./18., 1./18., // w_{1,2,3,4} 
  1./72., 1./72., 1./72., 1./72.,  // w_{5,6,7,8}
  // H4
  w1, w1, w1, w1,                 // w{9,10,11,12} 
  w2, w2, w2, w2,                 // w{13,14,15,16}
  w2, w2, w2, w2,                 // w{17,18,19,20}
  w3, w3, w3, w3                  // w{21,22,23,24}
};

static const int cTr[Nb][2] = {
  {0,0},                          // e{0}
  {1,0},{0,1},{-1,0},{0,-1},      // e{1,2,3,4}
  {1,1},{-1,1},{-1,-1},{1,-1},    // e{5,6,7,8}
  {1,1},{-1,1},{-1,-1},{1,-1},      // e{9,10,11,12}
  {1,1},{1,1},{-1,1},{-1,1},      // e{13,14,15,16}
  {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{17,18,19,20}
  {1,1},{-1,1},{-1,-1},{1,-1}     // e{21,22,23,24}
};

#endif
