#ifndef CONST_H
#define CONST_H

#define PRECISION 20

// Number of beams
static const int Nb = 64;

// Number of beams in a given direction
static const int NbDir = 32;

static const int Up[NbDir] = {
  39, 19,  7,  1,  0,  4, 16, 36,
  47, 27, 13,  6,  5, 12, 24, 44,
  55, 33, 26, 18, 17, 25, 32, 52, 
  61, 54, 46, 38, 37, 45, 53, 60
};

static const int Down[NbDir] = {
  40, 20,  8,  2,  3, 11, 23, 43, 
  48, 28, 14,  9, 10, 15, 31, 51, 
  56, 34, 29, 21, 22, 30, 35, 59, 
  62, 57, 49, 41, 42, 50, 58, 63
};

// Some constants
static const double c0 = 1./4.144547186125894;
static const double c02   = c0*c0;
static const double k     = 1./c02;
static const double kon2  = k/2.;
static const double k2    = k*k;
static const double k2on2 = k2/2.;
static const double k3    = k*k*k;
static const double k3on6 = k3/6.;

// Velocities
static const double a = c0 * 0.539079811351380;
static const double b = c0 * 1.636519042435108;
static const double d = c0 * 2.802485861287542;

static const double c[Nb][2] =
  {
    {a,a},{-a,a},{-a,-a},{a,-a},    // e{0,1,2,3}
    {b,a},{a,b},{-a,b},{-b,a},      // e{4,5,6,7}
    {-b,-a},{-a,-b},{a,-b},{b,-a},  // e{8,9,10,11}
    {b,b},{-b,b},{-b,-b},{b,-b},    // e{12,13,14,15}
    {d,a},{a,d},{-a,d},{-d,a},      // e{16,17,18,19}
    {-d,-a},{-a,-d},{a,-d},{d,-a},  // e{20,21,22,23}
    {d,b},{b,d},{-b,d},{-d,b},      // e{24,25,26,27}
    {-d,-b},{-b,-d},{b,-d},{d,-b},  // e{28,29,30,31}
    {d,d},{-d,d},{-d,-d},{d,-d},    // e{32,33,34,35}
    {1,a},{a,1},{-a,1},{-1,a},      // e{36,37,38,39}
    {-1,-a},{-a,-1},{a,-1},{1,-a},  // e{40,41,42,43}
    {1,b},{b,1},{-b,1},{-1,b},      // e{44,45,46,47}
    {-1,-b},{-b,-1},{b,-1},{1,-b},  // e{48,49,50,51}
    {1,d},{d,1},{-d,1},{-1,d},      // e{52,53,54,55}
    {-1,-d},{-d,-1},{d,-1},{1,-d},  // e{56,57,58,59}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{60,61,62,63}    
  };

// Weights
static const double wa = 0.3730122576790800000;
static const double wb = 0.1172399076617600000;
static const double wd = 0.0096352201207883000;
static const double w1 = 1.1261453837536853e-4;

static const double w[Nb] =
  {
    wa*wa, wa*wa, wa*wa, wa*wa,  // w{0,1,2,3}
    wa*wb, wa*wb, wa*wb, wa*wb,  // w{4,5,6,7}
    wa*wb, wa*wb, wa*wb, wa*wb,  // w{8,9,10,11}
    wb*wb, wb*wb, wb*wb, wb*wb,  // w{12,13,14,15}
    wa*wd, wa*wd, wa*wd, wa*wd,  // w{16,17,18,19}
    wa*wd, wa*wd, wa*wd, wa*wd,  // w{20,21,22,23}
    wb*wd, wb*wd, wb*wd, wb*wd,  // w{24,25,26,27}
    wb*wd, wb*wd, wb*wd, wb*wd,  // w{28,29,30,31}
    wd*wd, wd*wd, wd*wd, wd*wd,  // w{32,33,34,35}
    wa*w1, wa*w1, wa*w1, wa*w1,  // w{36,37,38,39}
    wa*w1, wa*w1, wa*w1, wa*w1,  // w{40,41,42,43}
    wb*w1, wb*w1, wb*w1, wb*w1,  // w{44,45,46,47}
    wb*w1, wb*w1, wb*w1, wb*w1,  // w{48,49,50,51}
    wd*w1, wd*w1, wd*w1, wd*w1,  // w{52,53,54,55}
    wd*w1, wd*w1, wd*w1, wd*w1,  // w{56,57,58,59}
    w1*w1, w1*w1, w1*w1, w1*w1   // w{60,61,62,63}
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
    {1,1},{-1,1},{-1,-1},{1,-1},    // e{32,33,34,35}
    {1,1},{1,1},{-1,1},{-1,1},      // e{36,37,38,39}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{40,41,42,43}
    {1,1},{1,1},{-1,1},{-1,1},      // e{44,45,46,47}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{48,49,50,51}
    {1,1},{1,1},{-1,1},{-1,1},      // e{52,53,54,55}
    {-1,-1},{-1,-1},{1,-1},{1,-1},  // e{56,57,58,59}
    {1,1},{-1,1},{-1,-1},{1,-1}     // e{60,61,62,63}
  };
#endif
