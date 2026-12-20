reset
I = 0
Lx = 1000
Ly = 25

unset key
# set encod iso_8859_1
# set term postscript eps color size 6,4 solid  "Helvetica" 17

set term png large truecolor interlace font arial 12# terminal fig color textspecial metric size  10 8 pointsmax 1000 
set sample 20
set xlabel "x"
set ylabel "y"
 set format cb "%1.0e"
 
set ytics 0,500,1000

set contour; set cntrparam levels 50;
set view 73,85,1.1,.9

set out 'kn-lc-c2-1.png'
spl [1:23][1:999][]'sim.res' index I using (.1)/(($1)) w pm3d # Kn local

set out 'rho-lc-c2-1.png
spl [1:23][1:999][]'sim.res' index I using ($1) w pm3d # \rho

set out 'drho-lc-c2-1.png'
spl [1:23][1:999][]'sim.res' index I using 2 w pm3d # delta \rho


set cntrparam levels 20
set view 75,64,1,1
set out 'ux-lc-c2-1.png'
spl [1:23][1:999][]'sim.res' index I using ($3)/27 w pm # u_x


set ytics 980,20,1000
set cntrparam levels 60
set view 56,148,1,1
set out 'uyout-lc-c2-1.png'
spl [0:24][980:1000][] 'sim.res' index I using ($4)/27 w pm3d # u_y


set ytics 0,50
set cntrparam levels 60
set view 57,37,1,1
set out 'uyin-lc-c2-1.png'
spl [0:24][400:600][] 'sim.res' index I using ($4)/27 w pm3d # u_y


set ytics 0,500,1000
set cntrparam levels 40
set view 63,25,1,1
set out 'rhou-lc-c2-1.png'
spl [1:23][1:999][]'sim.res' index I using ($1)*($5)/27 w pm


set cntrparam levels 40
set view 72,108,1,1
set out 'theta-lc-c2-1.png'
spl  [1:23][1:999][]'sim.res' index I using ($6) w pm3d # \theta


# set out '.png'
# spl  [1:23][][]'sim.res' index I using ($2) w pm3d # P = \rho * \theta

 # ==================================================================

I = 1
Lx = 1000
Ly = 25

set view 73,85,1.1,.9
set out 'kn-lc-c2-2.png'
spl [1:23][1:999][]'sim.res' index I using (1)/(($1)) w pm3d # Kn local

set out 'rho-lc-c2-2.png
spl [1:23][1:999][]'sim.res' index I using ($1) w pm3d # \rho

set out 'drho-lc-c2-2.png'
spl [1:23][1:999][]'sim.res' index I using 2 w pm3d # delta \rho

set cntrparam levels 20
set view 75,64,1,1
set out 'ux-lc-c2-2.png'
spl [1:23][1:999][]'sim.res' index I using ($3)/5 w pm # u_x

set ytics 980,20,1000
set cntrparam levels 60
set view 56,148,1,1
set out 'uyout-lc-c2-2.png'
spl [0:24][960:1000][] 'sim.res' index I using ($4)/5 w pm3d #u_y

set ytics 0,50
set cntrparam levels 60
set view 57,37,1,1
set out 'uyin-lc-c2-2.png'
spl [0:24][400:600][] 'sim.res' index I using ($4)/5 w pm3d #u_y

set ytics 0,500,1000
set cntrparam levels 40
set view 63,25,1,1
set out 'rhou-lc-c2-2.png'
spl [1:23][1:999][]'sim.res' index I using ($1)*($5)/5 w pm

set cntrparam levels 40
set view 72,108,1,1
set out 'theta-lc-c2-2.png'
spl  [1:23][1:999][]'sim.res' index I using ($6) w pm3d #\theta


! cat sim.log
