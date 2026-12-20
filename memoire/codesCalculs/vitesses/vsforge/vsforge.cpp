// Usage: $ vsforge > vspaceFile
#include "include/quad.hpp"
#include <iostream>
#include <iomanip>

using namespace std;

using std::cout;
using std::endl;

int main(int argc, char* argv[])
{
  cout.precision(std::numeric_limits<Tfloat>::digits);

 
  typedef Quad1D<7> HA;
  typedef HA::Iterator IterHA;
  HA QA;
  QA.rescale(1./QA.c0(),1.);

  // cout << 1./QA.c0() << "\n";
  // cout << "\n\n";

  for (IterHA i=i.begin(); i!=i.end(); ++i)
    cout << QA.c(i) << " " << QA.w(i) << "\n";

 
  // typedef Quad1D<5> HA;
  // typedef Quad1D<6> HB;
  // typedef HA::Iterator IterHA;
  // typedef HB::Iterator IterHB;
  // HA QA; HB QB;
  // QA.rescale(1./QB.c0(),.5);
  // QB.rescale(1./QB.c0(),.5);

  // cout << 1./QB.c0() << "\n";
  // cout << "\n\n";

  // for (IterHA i=i.begin(); i!=i.end(); ++i)
  //   cout << QA.c(i) << " " << QA.w(i) << "\n";

  // cout << "\n\n";

  // for (IterHB i=i.begin(); i!=i.end(); ++i)
  //   cout << QB.c(i) << " " << QB.w(i) << "\n";


  // ///  H6/7 -- 2D
  // typedef Quad2D<6> H6;
  // typedef Quad2D<7> H7;
  // typedef H6::Iterator IterH6;
  // typedef H7::Iterator IterH7;
  // H6 Q6; H7 Q7;
  // Q6.rescale(1./Q7.c0(),.5);
  // Q7.rescale(1./Q7.c0(),.5);

  //  cout << Q7.c0() << "\n";

  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //    for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << "{" << Q6.c(i,j,0) << "," << Q6.c(i,j,1) << "},\n";
  //    }
  //   }
  // for (IterH7 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH7 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << "{" << Q7.c(i,j,0) << "," << Q7.c(i,j,1) << "},\n";
  //    }
  //   }

  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << Q6.w(i,j)   << ",\n";
  //    }
  //   }
  // for (IterH7 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH7 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << Q7.w(i,j)   << ",\n";
  //    }
  //   }


  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //    for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << "{" << SIGN(Q6.c(i,j,0)) << "," <<  SIGN(Q6.c(i,j,1)) << "},\n";

  //    }
  //   }
  // for (IterH7 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH7 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << "{" <<  SIGN(Q7.c(i,j,0)) << "," <<  SIGN(Q7.c(i,j,1)) << "},\n";
  //    }
  //   }

  // int index = 0;
  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //    for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      if (SIGN(Q6.c(i,j,1)) > 0) cout  << index << ",";
  //      index++;
  //    }
  //   }
  // for (IterH7 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH7 j=j.begin(); j!=j.end(); ++j)
  //    { 
  //      if (SIGN(Q7.c(i,j,1)) > 0) cout  << index << ",";
  //      index++;
  //    }
  //   }

  // int index = 0;
  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //    for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      if (SIGN(Q6.c(i,j,1)) < 0) cout  << index << ",";
  //      index++;
  //    }
  //   }
  // for (IterH7 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH7 j=j.begin(); j!=j.end(); ++j)
  //    { 
  //      if (SIGN(Q7.c(i,j,1)) < 0) cout  << index << ",";
  //      index++;
  //    }
  //   }


  ///  H5/6 -- 2D
  // typedef Quad2D<5> H5;
  // typedef Quad2D<6> H6;
  // typedef H5::Iterator IterH5;
  // typedef H6::Iterator IterH6;
  // H5 Q5; H6 Q6;
  // Q5.rescale(1./Q6.c0(),.5);
  // Q6.rescale(1./Q6.c0(),.5);
  // cout << Q5.c0()/Q6.c0() << "\n";

  // // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  // //   {
  // //    for (IterH5 j=j.begin(); j!=j.end(); ++j)
  // //    {
  // //      cout << "{" << Q5.c(i,j,0) << "," << Q5.c(i,j,1) << "},\n";
  // //    }
  // //   }
  // // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  // //   {
  // //     for (IterH6 j=j.begin(); j!=j.end(); ++j)
  // //    {
  // //      cout << "{" << Q6.c(i,j,0) << "," << Q6.c(i,j,1) << "},\n";
  // //    }
  // //   }
  // double sum=0.;
  // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH5 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      sum += Q5.w(i,j);
  //      //       cout << setiosflags(ios::fixed) << Q5.w(i,j)   << ",\n";
  //    }
  //   }
  // cout << sum << "\n";
  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
    
  //      //  cout << setiosflags(ios::fixed) << Q6.w(i,j)   << ",\n";
  //    }
  //   }
  // cout << sum << "\n";
  // // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  // //   {
  // //    for (IterH5 j=j.begin(); j!=j.end(); ++j)
  // //    {
  // //      cout << "{" << SIGN(Q5.c(i,j,0)) << "," <<  SIGN(Q5.c(i,j,1)) << "},\n";

  //    }
  //   }
  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << "{" <<  SIGN(Q6.c(i,j,0)) << "," <<  SIGN(Q6.c(i,j,1)) << "},\n";
  //    }
  //   }

  // int index = 0;
  // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  //   {
  //    for (IterH5 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      if (SIGN(Q5.c(i,j,1)) > 0) cout  << index << ",";
  //      index++;
  //    }
  //   }
  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    { 
  //      if (SIGN(Q6.c(i,j,1)) > 0) cout  << index << ",";
  //      index++;
  //    }
  //   }

  // int ndex = 0;
  // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  //   {
  //    for (IterH5 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      if (SIGN(Q5.c(i,j,1)) < 0) cout  << index << ",";
  //      index++;
  //    }
  //   }
  // for (IterH6 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH6 j=j.begin(); j!=j.end(); ++j)
  //    { 
  //      if (SIGN(Q6.c(i,j,1)) < 0) cout  << index << ",";
  //      index++;
  //    }
  //   }

  // // Examplas

  // H4 -- 2D
  // typedef Quad2D<5> A;
  // typedef A::Iterator Iter;
  // A Q;
  // Q.rescale(1./Q.c0(),1.);
  // cout << Q.c0() << "\n";
  // for (Iter i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (Iter j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << Q.c(i,j,0) << " " 
  //           << Q.c(i,j,1) << " " 
  //           << Q.w(i,j)   << " ";
  //    }
  //   }
 
  
  // // H4 -- 3D
  // typedef Quad3D<4> B;
  // typedef B::Iterator Iter;
  // B L;
  // L.rescale(1./L.c0(),1.);
  // cout << L.c0() << "\n";
  // for (Iter i=i.begin(); i!=i.end(); ++i)
  //   for (Iter j=j.begin(); j!=j.end(); ++j)
  //     for (Iter k=k.begin(); k!=k.end(); ++k)
  //    {
  //      cout << L.c(i,j,k,0) << " " 
  //           << L.c(i,j,k,1) << " " 
  //           << L.c(i,j,k,2) << " " 
  //           << L.w(i,j,k)   << " ";
  //    }

        
  // H4/5 -- 2D
  // typedef Quad2D<4> H4;
  // typedef Quad2D<5> H5;
  // typedef H4::Iterator IterH4;
  // typedef H5::Iterator IterH5;
  // H4 Q4; H5 Q5;
  // Q5.rescale(1./Q5.c0(),.5);
  // Q4.rescale(1./Q5.c0(),.5);
  // cout << Q5.c0() << "\n";
  // double sumW = 0;
  // for (IterH4 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH4 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << Q4.c(i,j,0) << " " 
  //           << Q4.c(i,j,1) << " " 
  //           << Q4.w(i,j)   << " ";
  //    }
  //   }
  // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  //   {
  //     for (IterH5 j=j.begin(); j!=j.end(); ++j)
  //    {
  //      cout << Q5.c(i,j,0) << " " 
  //           << Q5.c(i,j,1) << " " 
  //           << Q5.w(i,j)   << " ";
  //    }
  //   }


  // // H4/5 -- 3D
  // typedef Quad3D<4> H4;
  // typedef Quad3D<5> H5;
  // typedef H4::Iterator IterH4;
  // typedef H5::Iterator IterH5;
  // H4 Q4; H5 Q5;
  // Q5.rescale(1./Q5.c0(),.5);
  // Q4.rescale(1./Q5.c0(),.5);
  // cout << Q5.c0() << "\n";
  // for (IterH4 i=i.begin(); i!=i.end(); ++i)
  //   for (IterH4 j=j.begin(); j!=j.end(); ++j)
  //     for (IterH4 k=k.begin(); k!=k.end(); ++k)
  //    {
  //      cout << Q4.c(i,j,k,0) << " " 
  //           << Q4.c(i,j,k,1) << " " 
  //           << Q4.c(i,j,k,2) << " " 
  //           << Q4.w(i,j,k)   << " ";
  //    }
  // for (IterH5 i=i.begin(); i!=i.end(); ++i)
  //   for (IterH5 j=j.begin(); j!=j.end(); ++j)
  //     for (IterH5 k=k.begin(); k!=k.end(); ++k)
  //    {
  //      cout << Q5.c(i,j,k,0) << " " 
  //           << Q5.c(i,j,k,1) << " " 
  //           << Q5.c(i,j,k,2) << " " 
  //           << Q5.w(i,j,k)   << " ";
  //    }

  cout << "\n";
  return 0;
}

