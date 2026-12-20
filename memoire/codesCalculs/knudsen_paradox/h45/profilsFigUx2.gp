reset

set terminal fig color textspecial metric small pointsmax 1000 
set out 'profilsUx2.fig'

set key cent cent  horizontal maxcol 2
set key spacing 2

set xrange [0:99]
set yrange [0:]

# set ytics .01
set xtics 9

set ylabel "$u_x (y) / (U_{max})$"
set xlabel "$y$"

Fi = 2



# pl 1.,'profils.res' ind 0 us ($2/.955) tit "$K_n = 0,005$" w l,\
#    'profils.res' ind 1 us ($2/.99) tit "$K_n = 0,01$" w l,\
#    'profils.res' ind 2 us ($2/1.035) tit "$K_n = 0,02$" w l,\
#    'profils.res' ind 3 us ($2/1.1179) tit "$K_n = 0,04$" w l,\
#    'profils.res' ind 4 us ($2/1.2875) tit "$K_n = 0,08$" w l,\
#    'profils.res' ind 5 us ($2/1.6494) tit "$K_n = 0,16$" w l ,\
#    'profils.res' ind 6 us  ($2/2.4165) tit "$K_n = 0,32$" w l ,\
#     'profils.res' ind 7 us ($2/4.0688) tit "$K_n = 0,64$" w l ,\
#     'profils.res' ind 8 us ($2/7.9668) tit "$K_n = 1,28$" w l,\
#  'profils.res' ind 9 us ($2/18.5065) tit "$K_n = 2,56$" w l,\
#  'profils.res' ind 10 us ($2/50.94) tit "$K_n = 5,12$" w l

     
c2 = .13;
H = 99;
f(x,kn) = 4.*(x/H -x**2/H**2 +kn+2.*c2*kn**2)

pl 'profils.res' ind 0 us 2 tit "$K_n = 0,005$" w l,\
   'profils.res' ind 5 us 2 tit "$K_n = 0,16$" w l ,\
   'profils.res' ind 6 us  2 tit "$K_n = 0,32$" w l ,\
    'profils.res' ind 7 us 2 tit "$K_n = 0,64$" w l ,\
    'profils.res' ind 8 us 2 tit "$K_n = 1,28$" w l,\
 'profils.res' ind 9 us 2 tit "$K_n = 2,56$" w l,\
  f(x,.005) notitl w l lt 0,\
  f(x,.16) notitl w l lt 0 ,\
  f(x,.32) notitl w l lt 0,\
  f(x,.64) notitl w l lt 0,\
  f(x,1.28) notitl w l lt 0,\
  f(x,2.56) notitl w l lt 0

     
