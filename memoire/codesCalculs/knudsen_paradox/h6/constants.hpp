#ifndef CONST_H
#define CONST_H

#define PRECISION 20

// Number of beams
static const int Nb = 36;

// Number of beams in a given direction
static const int NbDir = 18;

static const int Up[NbDir] = {19,7,1,0,4,16,
                              27,13,6,5,12,24,
                              33,26,18,17,25,32
                              };

static const int Down[NbDir] = {20,8,2,3,11,23,
                                28,14,9,10,15,31,
                                34,29,21,22,30,35
                                };

// Some constants
static const double c0 = 1./3.324257433552119;
static const double c02 = c0*c0;
static const double k = 1./c02;
static const double kon2 = k/2.;
static const double k2 = k*k;
static const double k2on2 = k2/2.;
static const double k3 = k*k*k;
static const double k3on6 = k3/6.;

// Velocities
static const double a = 0.61670659019259/3.324257433552119;
static const double b = 1.88917587775371/3.324257433552119;
static const double c[Nb][2] =
  {
    {a,a},{-a,a},{-a,-a},{a,-a},    // e{0,1,2,3}
    {b,a},{a,b},{-a,b},{-b,a},      // e{4,5,6,7}
    {-b,-a},{-a,-b},{a,-b},{b,-a},  // e{8,9,10,11}
    {b,b},{-b,b},{-b,-b},{b,-b},    // e{12,13,14,15}
    {1,a},{a,1},{-a,1},{-1,a},      // e{16,17,18,19}
    {-1,-a},{-a,-1},{a,-1},{1,-a},  // e{20,21,22,23}
    {1,b},{b,1},{-b,1},{-1,b},      // e{24,25,26,27}
    {-1,-b},{-b,-1},{b,-1},{1,-b},  // e{28,29,30,31}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{32,33,34,35}
  };

// Weights
static const double wa = 0.40882846955603;
static const double wb = 0.088615746041915;
static const double w1 = 0.0025557844020562;
static const double w[Nb] =
  {
    wa*wa, wa*wa, wa*wa, wa*wa,  // w{0,1,2,3}
    wa*wb, wa*wb, wa*wb, wa*wb,  // w{4,5,6,7}
    wa*wb, wa*wb, wa*wb, wa*wb,  // w{8,9,10,11}
    wb*wb, wb*wb, wb*wb, wb*wb,  // w{12,13,14,15}
    wa*w1, wa*w1, wa*w1, wa*w1,  // w{16,17,18,19}
    wa*w1, wa*w1, wa*w1, wa*w1,  // w{20,21,22,23}
    wb*w1, wb*w1, wb*w1, wb*w1,  // w{24,25,26,27}
    wb*w1, wb*w1, wb*w1, wb*w1,  // w{28,29,30,31}
    w1*w1, w1*w1, w1*w1, w1*w1,  // w{32,33,34,35}
  };

static const int cTr[Nb][2] =
  {
    {1,1},{-1,1},{-1,-1},{1,-1},    // e{0,1,2,3}
    {1,1},{1,1},{-1,1},{-1,1},      // e{4,5,6,7}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{8,9,10,11}
    {1,1},{-1,1},{-1,-1},{1,-1},    // e{12,13,14,15}
    {1,1},{1,1},{-1,1},{-1,1},      // e{16,17,18,19}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{20,21,22,23}
    {1,1},{1,1},{-1,1},{-1,1},      // e{24,25,26,27}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{28,29,30,31}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{32,33,34,35}
  };

#endif
