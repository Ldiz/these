reset
I = 7
N = 1
Lx = 101
Ly = 14
set contour; set cntrparam levels 20;
set term wxt 0
# Velocity vector field
#pl [][0:Ly]'u_vec.res' index I using 1:2:(N*$3):(N*$4) title "u" w vec,'coord_geom.txt' index 1 w poi pt 7 ps .5 lc 0 notitl
set nokey
set term wxt 1

#set view 0,90,1
#spl [1:23][][]'sim.res' index I using (.04)/(($1)*sqrt($6)) w pm3d # Kn local
#spl [1:23][][]'sim.res' index I using ($1) w pm3d # \rho
 #spl 'sim.res' index I using 2 w pm3d # \rho
spl [1:23][:][]'sim.res' index I using ($3) w pm # u_x
#spl  [][:][]'sim.res' index I using ($4) w pm3d # u_y

#  set nosurf
#set term wxt 1

#  set contour; set cntrparam levels 100;
# spl [1:23][:][]'sim.res' index I using ($1)*($5)/16 w pm
#spl [1:23][][]'sim.res' index I using ($6) w pm3d # \theta
#spl  [1:23][][]'sim.res' index I using ($6)*($2) w pm3d # P = \rho * \theta

! cat sim.log
