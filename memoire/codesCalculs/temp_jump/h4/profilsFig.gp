reset

set terminal fig color solid textspecial metric small pointsmax 1000 
set out 'profilesTj.fig'

set key top  horizontal maxcol 2
set key spacing 2

set xrange [0:49]
set yrange [1-.05:1.05]

set ytics .01
set xtics 7

set ylabel "$\\theta (y) / \\theta_0$"
set xlabel "$y$"

pl 'profils.res' ind 0 us 4 tit "$K_n = 0,005$" w l,\
   'profils.res' ind 1 us 4 tit "$K_n = 0,01$" w l,\
   'profils.res' ind 2 us 4 tit "$K_n = 0,02$" w l,\
   'profils.res' ind 3 us 4 tit "$K_n = 0,04$" w l,\
   'profils.res' ind 4 us 4 tit "$K_n = 0,08$" w l,\
   'profils.res' ind 5 us 4 tit "$K_n = 0,16$" w l,\
   'profils.res' ind 6 us 4 tit "$K_n = 0,32$" w l,\
   'profils.res' ind 7 us 4 tit "$K_n = 0,64$" w l,\
   'profils.res' ind 8 us 4 tit "$K_n = 1,28$" w l,\
   'profils.res' ind 9 us 4 tit "$K_n = 2,56$" w l,\
   'profils.res' ind 10 us 4 tit "$K_n = 5,12$" w l

     
