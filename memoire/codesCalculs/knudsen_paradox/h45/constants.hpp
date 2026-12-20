#ifndef CONST_H
#define CONST_H

#include <cmath>

#define PRECISION 20

// Number of beams
static const int Nb = 41;

// Number of beams in a given direction
static const int NbDir = 18;

static const int Up[NbDir] = {
  32,26,25,29,
  16,6,2,5,13,
  38,31,30,37,
  22,15,10,14,21
};

static const int Down[NbDir] = {
  33,27,28,36,
  17,7,4,8,20,
  39,34,35,40,
  23,18,12,19,24
};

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
// H5
static const double a = c0 * sqrt(5 - sqrt(10.));
// H4
static const double b = c0 * (sqrt(3.-sqrt(6.)));
static const double d = c0 * (sqrt(3.+sqrt(6.)));

static const double c[Nb][2] = {
  // H5
  {0,0},                          // e{0}
  {a,0},{0,a},{-a,0},{0,-a},      // e{1,2,3,4}
  {a,a},{-a,a},{-a,-a},{a,-a},    // e{5,6,7,8}
  {1,0},{0,1},{-1,0},{0,-1},      // e{9,10,11,12}
  {1,a},{a,1},{-a,1},{-1,a},      // e{13,14,15,16}
  {-1,-a},{-a,-1},{a,-1},{1,-a},  // e{17,18,19,20}
  {1,1},{-1,1},{-1,-1},{1,-1},    // e{21,22,23,24}
  // H4
  {b,b},{-b,b},{-b,-b},{b,-b},    // e{25,26,27,28}
  {d,b},{b,d},{-b,d},{-d,b},      // e{29,30,31,32}
  {-d,-b},{-b,-d},{b,-d},{d,-b},  // e{33,34,35,36}
  {d,d},{-d,d},{-d,-d},{d,-d}     // e{37,38,39,40}
};

// Weights
// H5
static const double w0 = 8./15.;
static const double w1 = 120/(5600 + 40*(4*sqrt(1000)));
static const double w2 = 120/(5600 - 40*(4*sqrt(1000)));

// H4
static const double w3 = 1./(240.-96.*sqrt(6.));
static const double w4 = 1./48.;
static const double w5 = 1./(240.+96.*sqrt(6.));

static const double w[Nb] = {
  // H5
  w0*w0/2.,                             // w{0} 
  w0*w2/2.,w0*w2/2.,w0*w2/2.,w0*w2/2.,  // w{1,2,3,4} 
  w2*w2/2.,w2*w2/2.,w2*w2/2.,w2*w2/2.,  // w{5,6,7,8} 
  w0*w1/2.,w0*w1/2.,w0*w1/2.,w0*w1/2.,  // w{9,10,11,12} 
  w1*w2/2.,w1*w2/2.,w1*w2/2.,w1*w2/2.,  // w{13,14,15,16}
  w1*w2/2.,w1*w2/2.,w1*w2/2.,w1*w2/2.,  // w{17,18,19,20}
  w1*w1/2.,w1*w1/2.,w1*w1/2.,w1*w1/2.,  // w{21,22,23,24}
  // H4
  w3/2., w3/2., w3/2., w3/2.,   // w{25,26,27,28}
  w4/2., w4/2., w4/2., w4/2.,   // w{29,30,31,32}
  w4/2., w4/2., w4/2., w4/2.,   // w{33,34,35,36}
  w5/2., w5/2., w5/2., w5/2.,   // w{37,38,39,40}
};

static const int cTr[Nb][2] = {
  // H5
  {0,0},                          // e{0}
  {1,0},{0,1},{-1,0},{0,-1},      // e{1,2,3,4}
  {1,1},{-1,1},{-1,-1},{1,-1},    // e{5,6,7,8}
  {1,0},{0,1},{-1,0},{0,-1},      // e{9,10,11,12}
  {1,1},{1,1},{-1,1},{-1,1},      // e{13,14,15,16}
  {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{17,18,19,20}
  {1,1},{-1,1},{-1,-1},{1,-1},    // e{21,22,23,24}
  // H4
  {1,1},{-1,1},{-1,-1},{1,-1},    // e{25,26,27,28}
  {1,1},{1,1},{-1,1},{-1,1},      // e{29,30,31,32}
  {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{33,34,35,36}
  {1,1},{-1,1},{-1,-1},{1,-1}     // e{37,38,39,40}
};

#endif
