/**
 * @file   globalDefs.hpp
 * @author Léonard Izarra <leonardizarra@gmail.com>
 * @date   Thu Dec  3 17:00:10 2009
 * 
 * @brief  Global definitions: types, macros, etc ....
 * 
 * 
 */
#ifndef GLOBAL_HPP
#define GLOBAL_HPP

#include <stdlib.h>

typedef double Tfloat;
typedef int Tint;
typedef size_t Tuint;

#ifdef DEBUG
// Assertions
#include <cassert>
#define ASSERT( CONDITION )  assert( CONDITION );

// Exception handling
#define THROW( MESSAGE )                                                \
  {                                                                     \
    std::cout << "Error: "   << MESSAGE                                 \
              << " in file " << __FILE__                                \
              << " at line " << __LINE__                                \
              << std::endl;                                             \
    exit(1);                                                            \
  }

#else
  #define ASSERT( CONDITION )
  #define THROW( MESSAGE )
#endif // DEBUG

 
// Macros
template<class T>
inline T SQR(const T a)
{
  return a*a;
}

template<class T>
inline const T &MAX(const T &a, const T &b)
{
  return b > a ? (b) : (a);
}

template<class T>
inline const T &MIN(const T &a, const T &b)
{
  return b < a ? (b) : (a);
}

template<class T>
inline T SIGN(const T a)
{
  if (!a)
    return 0;
  else
    return a < 0  ? (-1) : (1);
}

template<class T>
inline T ODD(const T a)
{
  return a%2 ? (1) : (0);
}

template<class T>
inline T EVEN(const T a)
{
  return a%2 ? (0) : (1);
}

template<class T>
inline void SWAP(T &a, T &b)
{
  T swap = a;
  a = b;
  b = swap;
}

#endif // GLOBAL_HPP
