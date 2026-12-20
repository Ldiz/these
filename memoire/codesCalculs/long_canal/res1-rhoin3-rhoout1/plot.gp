reset
I = 0
Lx = 1000
Ly = 25

unset key

set term png large truecolor interlace font arial 12

#set colobox 
 set format cb "%1.0e"

set sample 20
set xlabel "x"
set ylabel "y"

set ytics 0,500,1000

set contour; set cntrparam levels 50;
set view 73,85,1.1,.9

set out 'kn-lc-c1-1.png'
spl [1:23][1:999][]'sim.res' index I using (.1)/(($1)) w pm3d # Kn local

set out 'rho-lc-c1-1.png
spl [1:23][1:999][]'sim.res' index I using ($1) w pm3d # \rho

set out 'drho-lc-c1-1.png'
spl [1:23][1:999][]'sim.res' index I using 2 w pm3d # delta \rho


set cntrparam levels 20
set view 75,64,1,1
set out 'ux-lc-c1-1.png'
spl [1:23][1:999][]'sim.res' index I using ($3)/3 w pm # u_x


set ytics 980,20,1000
set cntrparam levels 60
set view 56,148,1,1
set out 'uyout-lc-c1-1.png'
spl [0:24][980:1000][] 'sim.res' index I using ($4)/3 w pm3d # u_y


set ytics 0,50
set cntrparam levels 60
set view 57,37,1,1
set out 'uyin-lc-c1-1.png'
spl [1:23][400:600][] 'sim.res' index I using ($4)/3 w pm3d # u_y


set ytics 0,500,1000
set cntrparam levels 40
set view 63,25,1,1
set out 'rhou-lc-c1-1.png'
spl [1:23][1:999][]'sim.res' index I using ($1)*($5)/3 w pm


set cntrparam levels 40
set view 72,108,1,1
set out 'theta-lc-c1-1.png'
spl  [1:23][1:999][]'sim.res' index I using ($6) w pm3d # \theta


# set out '.png'
# spl  [1:23][][]'sim.res' index I using ($2) w pm3d # P = \rho * \theta

 # ==================================================================

I = 1
Lx = 1000
Ly = 25

set contour; set cntrparam levels 50;
set view 73,85,1.1,.9
set out 'kn-lc-c1-2.png'
spl [1:23][1:999][]'sim.res' index I using (1)/(($1)) w pm3d # Kn local

set out 'rho-lc-c1-2.png
spl [1:23][1:999][]'sim.res' index I using ($1) w pm3d # \rho

set out 'drho-lc-c1-2.png'
spl [1:23][1:999][]'sim.res' index I using ($2) w pm3d # delta \rho

set cntrparam levels 20
set view 75,64,1,1
set out 'ux-lc-c1-2.png'
spl [1:23][1:999][]'sim.res' index I using ($3)/1.2 w pm # u_x

set ytics 980,20,1000
set cntrparam levels 60
set view 56,148,1,1
set out 'uyout-lc-c1-2.png'
spl [0:24][960:1000][] 'sim.res' index I using ($4)/1.2 w pm3d #u_y

set ytics 0,50
set cntrparam levels 60
set view 57,37,1,1
set out 'uyin-lc-c1-2.png'
spl [1:23][400:600][] 'sim.res' index I using ($4)/1.2 w pm3d #u_y

set ytics 0,500,1000
set cntrparam levels 40
set view 63,25,1,1
set out 'rhou-lc-c1-2.png'
spl [1:23][1:999][]'sim.res' index I using ($1)*($5)/1.2 w pm

set cntrparam levels 40
set view 72,108,1,1
set out 'theta-lc-c1-2.png'
spl  [1:23][1:999][]'sim.res' index I using ($6) w pm3d #\theta


reset

set terminal fig color solid textspecial metric small pointsmax 1000


set out 'prX.fig'
kn = 0.1;
p =3;
pl 'profilsX.res' index 0 using (-1)/1000:($1)*($5) w l,-6*kn + sqrt((6*kn)**2+(1+12*kn)*x/1000. +(p**2 +12*kn*p)*(1-x/1000.))
