#include <cmath>
#include <cstdlib>
#include "bound.hpp"
#include "bulk.hpp"
#include "constants.hpp"

using namespace std;

void kinUp(double* f, void* selfData)
{
  double rho, ux, uy, theta;
  computeMacros(f, &rho, &ux, &uy, &theta);

  BoundData* data = (BoundData*) selfData;
  double uxW = data->uTanW;
  double uyW = data->uNormW;
  double thetaW = c02 + data->thetaW;
  
  
  
  double sum1 = 0;
  for (int iF = 0; iF < NbDir; ++iF)
    {
      sum1 += abs(c[Up[iF]][1])*computeEq(Up[iF],1,uxW,uyW,thetaW);
    }
  
  double sum2 = 0;
  for (int iF = 0; iF < NbDir; ++iF)
    {
      sum2 += abs(c[Up[iF]][1])*f[Up[iF]];
    }

  double fact = sum2/sum1;
  
  for (int iF = 0; iF < NbDir; ++iF)
    {
      f[Down[iF]] = fact*computeEq(Down[iF],1,uxW,uyW,thetaW);
    }
}

void kinDown(double* f, void* selfData)
{
  double rho, ux, uy, theta;
  computeMacros(f, &rho, &ux, &uy, &theta);

  BoundData* data = (BoundData*) selfData;
  double uxW = data->uTanW;
  double uyW = data->uNormW;
  double thetaW = c02 + data->thetaW;
  
  double sum1 = 0;
  for (int iF = 0; iF < NbDir; ++iF)
    {
      sum1 += abs(c[Down[iF]][1])*computeEq(Down[iF],1,uxW,uyW,thetaW);
    }
  
  double sum2 = 0;
  for (int iF = 0; iF < NbDir; ++iF)
    {
      sum2 += abs(c[Down[iF]][1])*f[Down[iF]];
    }

  double fact = sum2/sum1;
  
  for (int iF = 0; iF < NbDir; ++iF)
    {
      f[Up[iF]] = fact*computeEq(Up[iF],1,uxW,uyW,thetaW);
    }  
}

