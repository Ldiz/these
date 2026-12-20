reset

#set terminal fig color solid textspecial metric small pointsmax 1000 
set terminal fig color textspecial metric size  8 6

set out 'profilesTheta4.fig'

set key bot  horizontal maxcol 3
set key spacing 1

# set xrange [0:]
# set yrange [0:]

# set ytics .01
set xtics 9
set format y "%1.1E"
set log y

set ylabel "$\\theta (y) / \\theta_0 - 1$"
set xlabel "$y$"

Fi = 4

pl  'profils.res' ind 0 us ($4-1) tit "$K_n = 0,005$" w l,\
    'profils.res' ind 1 us ($4-1) tit "$K_n = 0,01$" w l,\
    'profils.res' ind 2 us ($4-1) tit "$K_n = 0,02$" w l,\
    'profils.res' ind 3 us ($4-1) tit "$K_n = 0,04$" w l,\
    'profils.res' ind 4 us ($4-1) tit "$K_n = 0,08$" w l,\
    'profils.res' ind 5 us ($4-1) tit "$K_n = 0,16$" w l,\
    'profils.res' ind 6 us ($4-1) tit "$K_n = 0,32$" w l,\
    'profils.res' ind 7 us ($4-1) tit "$K_n = 0,64$" w l,\
    'profils.res' ind 8 us ($4-1) tit "$K_n = 1,28$" w l,\
    'profils.res' ind 9 us ($4-1) tit "$K_n = 2,56$" w l,\
    'profils.res' ind 10 us ($4-1) tit "$K_n = 5,12$" w l

  #   pl  [1:98]'profils.res' ind 0 us Fi tit "$K_n = 0,005$" w l
#pl  'profils.res' ind 5 us ($4-1) tit "$K_n = 0,16$" w l
#pl'profils.res' ind 8 us ($4-1) tit "$K_n = 1,28$" w l
