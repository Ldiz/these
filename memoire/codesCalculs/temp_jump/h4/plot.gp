#reset
I =293
Lx = 4
Ly = 20
uMax = 0.0577350269189625/2.
N = 30000

set term wxt 0
# Velocity vector field

#pl 'u_vec.res' index I using 1:2:(N*$3):(N*$4) title "u" w vec,'coord_geom.txt' index 1 w poi pt 7 ps .5 lc 0 notitl
#pl [68:75][68:74]'u_vec.res' index I using 1:2:(N*$3):(N*$4) title "u" w vec,'coord_geom.txt' index 1 w poi pt 7 ps .5 lc 0 notitl

set term wxt 1
#set view 180,90,1
#spl [0:Ly][0:Lx][]'sim.res' index I using 1 w pm3d # \rho
#spl [1:Ly-2][0:Lx][]'sim.res' index I using 2 w pm3d # u_x
#spl [0:Ly][0:Lx][]'sim.res' index I using 3 w pm3d # u_y
#spl [0:Ly][0:Lx][]'sim.res' index I using ($4)/uMax w pm3d # norm(u) = sqrt(u_x^2 + u_y^2)
#spl [0:Ly][0:Lx][]'sim.res' index I using 5 w pm3d # \theta
#spl [1:Ly-2][0:Lx][]'sim.res' index I using ($1)*($5) w pm3d # P = \rho * \theta

pl '../h45/profils.res' using 3 ind 0,'../h45/profils.res' using 3 ind 10

! cat sim.log
