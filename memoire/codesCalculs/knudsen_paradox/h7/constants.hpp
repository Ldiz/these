#ifndef CONST_H
#define CONST_H

#include <cmath>

#define PRECISION 20

// Number of beams
static const int Nb = 49;

// Number of beams in a given direction
static const int NbDir = 21;

static const int Up[NbDir] = {
  32, 16,  6,  2,  5, 13, 29,
  40, 22, 15, 10, 14, 21, 37,
  46, 39, 31, 26, 30, 38, 45
};

static const int Down[NbDir] = {
  33, 17,  7,  4,  8, 20, 36,
  41, 23, 18, 12, 19, 24, 44,
  47, 42, 34, 28, 35, 43, 48
};
// Some constants
static const double c0 = 1./3.750439717725743;
static const double c02 = c0*c0;
static const double k = 1./c02;
static const double kon2 = k/2.;
static const double k2 = k*k;
static const double k2on2 = k2/2.;
static const double k3 = k*k*k;
static const double k3on6 = k3/6.;

// Velocities
static const double a = c0 * 1.154405394739968;
static const double b = c0 * 2.36675941073454;

static const double c[Nb][2] =
  { {0,0},                          // e{0}
    {a,0},{0,a},{-a,0},{0,-a},      // e{1,2,3,4}
    {a,a},{-a,a},{-a,-a},{a,-a},    // e{5,6,7,8}
    {b,0},{0,b},{-b,0},{0,-b},      // e{9,10,11,12}
    {b,a},{a,b},{-a,b},{-b,a},      // e{13,14,15,16}
    {-b,-a},{-a,-b},{a,-b},{b,-a},  // e{17,18,19,20}
    {b,b},{-b,b},{-b,-b},{b,-b},    // e{21,22,23,24}
    {1,0},{0,1},{-1,0},{0,-1},      // e{25,26,27,28}
    {1,a},{a,1},{-a,1},{-1,a},      // e{29,30,31,32}
    {-1,-a},{-a,-1},{a,-1},{1,-a},  // e{33,34,35,36}
    {1,b},{b,1},{-b,1},{-1,b},      // e{37,38,39,40}
    {-1,-b},{-b,-1},{b,-1},{1,-b},  // e{41,42,43,44}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{45,46,47,48}
  };

// Weights
static const double w0 = 0.4571428571428571;
static const double wa = 0.2401231786050127;
static const double wb = 0.030757123967586;
static const double w1 = 5.482688559722e-4;
static const double w[Nb] =
  {
    w0*w0,                       // w{0} 
    w0*wa, w0*wa, w0*wa, w0*wa,  // w{1,2,3,4} 
    wa*wa, wa*wa, wa*wa, wa*wa,  // w{5,6,7,8} 
    w0*wb, w0*wb, w0*wb, w0*wb,  // w{9,10,11,12} 
    wa*wb, wa*wb, wa*wb, wa*wb,  // w{13,14,15,16}
    wa*wb, wa*wb, wa*wb, wa*wb,  // w{17,18,19,20}
    wb*wb, wb*wb, wb*wb, wb*wb,  // w{21,22,23,24}
    w0*w1, w0*w1, w0*w1, w0*w1,  // w{25,26,27,28}
    wa*w1, wa*w1, wa*w1, wa*w1,  // w{29,30,31,32}
    wa*w1, wa*w1, wa*w1, wa*w1,  // w{33,34,35,36}
    wb*w1, wb*w1, wb*w1, wb*w1,  // w{37,38,39,40}
    wb*w1, wb*w1, wb*w1, wb*w1,  // w{41,42,43,44}
    w1*w1, w1*w1, w1*w1, w1*w1   // e{45,46,47,48}
  };

static const int cTr[Nb][2] =
  { {0,0},                          // e{0}
    {1,0},{0,1},{-1,0},{0,-1},      // e{1,2,3,4}
    {1,1},{-1,1},{-1,-1},{1,-1},    // e{5,6,7,8}
    {1,0},{0,1},{-1,0},{0,-1},      // e{9,10,11,12}
    {1,1},{1,1},{-1,1},{-1,1},      // e{13,14,15,16}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{17,18,19,20}
    {1,1},{-1,1},{-1,-1},{1,-1},    // e{21,22,23,24}
    {1,0},{0,1},{-1,0},{0,-1},      // e{25,26,27,28}
    {1,1},{1,1},{-1,1},{-1,1},      // e{29,30,31,32}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{33,34,35,36}
    {1,1},{1,1},{-1,1},{-1,1},      // e{37,38,39,40}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{41,42,43,44}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{45,46,47,48}
  };

#endif
