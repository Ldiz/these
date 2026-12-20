reset

set terminal fig color textspecial metric size  8 6
set out 'profilesQ1.fig'

set key top left  horizontal maxcol 1
set key spacing 2

set xrange [2:97]
set yrange []

# set ytics .01
set xtics 9

set ylabel "$q_x (y) / q_0"
set xlabel "$y$"

A = 0.05424290557360278796

Fi = 6

pl  'profils.res' ind 0 us ($6/(A*.005)) tit "$K_n = 0,005$" w l,\
   'profils.res' ind 1 us ($6/(A*.01)) tit "$K_n = 0,01$" w l,\
   'profils.res' ind 2 us ($6/(A*.02)) tit "$K_n = 0,02$" w l,\
   'profils.res' ind 3 us ($6/(A*.04)) tit "$K_n = 0,04$" w l,\
   'profils.res' ind 4 us ($6/(A*.08)) tit "$K_n = 0,08$" w l,\
    'profils.res' ind 5 us ($6/(A*.16)) tit "$K_n = 0,16$" w l#   ,\
#    'profils.res' ind 6 us ($6/(A*.32)) tit "$K_n = 0,32$" w l#,\
#   'profils.res' ind 7 us ($6/(A*.64)) tit "$K_n = 0,64$" w l   ,\
#    'profils.res' ind 8 us ($6/(A*1.28)) tit "$K_n = 1,28$" w l,\
#    'profils.res' ind 9 us ($6/(A*2.56)) tit "$K_n = 2,56$" w l,\
#    'profils.res' ind 10 us ($6/(A*5.12)) tit "$K_n = 5,12$" w l

     
#pl  'profils.res' ind 0 us ($6/(A*.005)) tit "$K_n = 0,005$" w l
pl
