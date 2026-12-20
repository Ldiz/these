#reset
#

set terminal fig color solid textspecial metric small pointsmax 1000 
set out 'diag.fig'
#set term wxt
# set key top  horizontal maxcol 2
# set key spacing 2
unset key

set zlabel "$|\V u|$"
set xlabel "x"
set ylabel "y"

I = 25
Lx = 40
Ly = Lx
uMax = 0.035002117458154

set isosamp 40
#spl [1:Ly-1][1:Lx-1][]'sim.res' index I using 1 w pm3d # \rho
#spl [0:Ly][0:Lx][]'sim.res' index I using 2 w pm3d # u_x
#spl [0:Ly][0:Lx][]'sim.res' index I using 3 w pm3d # u_y
spl [0:40][0:40][0:]'sim.res' index I using ($4)/uMax w pm3,\
    1.35 -(((x-(Lx+1)/4)-(y +(Lx+1)/4))**2/((Lx/2.-1.)**2)) w pm
    
# norm(u) = sqrt(u_x^2 + u_y^2)
#spl [0:Ly][0:Lx][]'sim.res' index I using 5 w pm3d # \theta
#spl [0:Ly][1:Lx-1][]'sim.res' index I using ($1)*($5) w pm3d # P = \rho * \theta

! cat sim.log

set out 'geom.fig'
#  reset
set size ratio -1
set xtics 1
set ytics 1
set grid
set key outside 

Lx = 10
Ly = Lx
#set term X11
pl  'coord_test.txt' index 0 title "Fluide" w poi pt 3 ps 1,\
   'coord_test.txt' index 1 title "Solide" w poi pt 4 ps 1,\
   'coord_test.txt' index 2 title "Bords" w poi pt 7 ps 1,\
   'coord_test.txt' index 3 using 1:2:3:4 title "Normales" w vec lc 0 lw 2

