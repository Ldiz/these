#ifndef CONST_H
#define CONST_H

#include <cmath>

#define PRECISION 20

// Number of beams
static const int Nb = 25;

// Number of beams in a given direction
static const int NbDir = 10;

static const int Up[NbDir] =  {16,6,2,5,13,15,14,22,10,21};
static const int Down[NbDir] = {17,7,4,8,20,18,19,23,12,24};

// Some constants
static const double c0 = 1./sqrt(5 + sqrt(10.));
static const double c02 = c0*c0;
static const double k = 1./c02;
static const double kon2 = k/2.;
static const double k2 = k*k;
static const double k2on2 = k2/2.;
static const double k3 = k*k*k;
static const double k3on6 = k3/6.;

// Velocities
static const double a = sqrt(5 - sqrt(10.)) / sqrt(5 + sqrt(10.));
static const double c[Nb][2] =
  {
    {0,0},                          // e{0}
    {a,0},{0,a},{-a,0},{0,-a},      // e{1,2,3,4}
    {a,a},{-a,a},{-a,-a},{a,-a},    // e{5,6,7,8}
    {1,0},{0,1},{-1,0},{0,-1},      // e{9,10,11,12}
    {1,a},{a,1},{-a,1},{-1,a},      // e{13,14,15,16}
    {-1,-a},{-a,-1},{a,-1},{1,-a},  // e{17,18,19,20}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{21,22,23,24}
  };


// Weights
static const double w0 = 8./15.;
static const double w1 = 120/(5600 + 40*(4*sqrt(1000)));
static const double w2 = 120/(5600 - 40*(4*sqrt(1000)));
static const double w[Nb] =
  {
    w0*w0,                       // w{0} 
    w0*w2, w0*w2, w0*w2, w0*w2,  // w{1,2,3,4} 
    w2*w2, w2*w2, w2*w2, w2*w2,  // w{5,6,7,8} 
    w0*w1, w0*w1, w0*w1, w0*w1,  // w{9,10,11,12} 
    w1*w2, w1*w2, w1*w2, w1*w2,  // w{13,14,15,16}
    w1*w2, w1*w2, w1*w2, w1*w2,  // w{17,18,19,20}
    w1*w1, w1*w1, w1*w1, w1*w1   // w{21,22,23,24}
  };

static const int cTr[Nb][2] =
  {
    {0,0},                          // e{0}
    {1,0},{0,1},{-1,0},{0,-1},      // e{1,2,3,4}
    {1,1},{-1,1},{-1,-1},{1,-1},    // e{5,6,7,8}
    {1,0},{0,1},{-1,0},{0,-1},      // e{9,10,11,12}
    {1,1},{1,1},{-1,1},{-1,1},      // e{13,14,15,16}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{17,18,19,20}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{21,22,23,24}
  };

#endif
