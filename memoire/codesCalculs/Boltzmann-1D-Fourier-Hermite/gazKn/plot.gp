reset
set terminal fig color textspecial metric size  8 6

I = 23
I = 15

set sampl 2**8
set key spacing 2.5

tr = .1*(I+1);
L = 50
alpha = .01
rho(x) = 1.+alpha*exp(-(x-L/2)**2./(2.*(1.+tr**2)))/sqrt(1.+tr**2)
u(x) = alpha*(x-L/2)*tr*exp(-(x-L/2)**2./(2.*(1.+tr**2)))/sqrt((1.+tr**2)**3)
T(x) = (1.+alpha*(1+tr**2+((x-L/2)*tr)**2)*exp(-(x-L/2)**2./(2.*(1.+tr**2)))/sqrt((1.+tr**2)**5))/rho(x)

set xlabel "$x$"

# set out 'kg-rho.fig'
# set ylabel "$\\rho$"
# pl [][1:1.007]'kg4-5.resgp'   using 1:2 index I title "$\\ch_{4|5}$" w l lw 3,\
#    'kg9.resgp'   using 1:2 index I title "$\\ch_{9}$" w l lw 2,\
#     rho(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-rho})"
    
# set out 'kg-u.fig'
# set ylabel "$u$"
# pl 'kg4-5.resgp'  using 1:3 index I  title "$\\ch_{4|5}$" w l lw 3,\
#    'kg9.resgp'  using 1:3 index I title "$\\ch_{9}$"  w l lw 2,\
#     u(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-u})"

# set out 'kg-T.fig'
# set ylabel "$\\theta$"
# pl [][:1.004]'kg4-5.resgp'  using 1:4 index I  title "$\\ch_{4|5}$" w l lw 3,\
#    'kg9.resgp'  using 1:4 index I title "$\\ch_{9}$"  w l lw 2,\
#     T(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-theta})"

set out 'kg-rho4.fig'
set ylabel "$\\rho$"
pl [][1:1.007] 'kg3.resgp'   using 1:2 index I title "$\\ch_{3}$" w l lw 4,\
   'kg6.resgp'   using 1:2 index I title "$\\ch_{6}$" w l lw 3,\
   'kg9.resgp'   using 1:2 index I title "$\\ch_{9}$" w l lw 2,\
    rho(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-rho})"
    
set out 'kg-u4.fig'
set ylabel "$u$"
pl 'kg3.resgp'   using 1:3 index I title "$\\ch_{3}$" w l lw 4,\
   'kg6.resgp'   using 1:3 index I title "$\\ch_{6}$" w l lw 3,\
   'kg9.resgp'   using 1:3 index I title "$\\ch_{9}$" w l lw 2,\
   u(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-u})"

set out 'kg-T4.fig'
set ylabel "$\\theta$"
pl [][:1.004]'kg3.resgp'   using 1:4 index I title "$\\ch_{3}$" w l lw 4,\
   'kg6.resgp'   using 1:4 index I title "$\\ch_{6}$" w l lw 3,\
   'kg9.resgp'   using 1:4 index I title "$\\ch_{9}$" w l lw 2,\
    T(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-theta})"

#set term X11
# I = 40
# set sampl 2**8
# set key spacing 2.5

# tr = .1*(I+1);
# L = 50
# alpha = .01
# rho(x) = 1.+alpha*exp(-(x-L/2)**2./(2.*(1.+tr**2)))/sqrt(1.+tr**2)
# u(x) = alpha*(x-L/2)*tr*exp(-(x-L/2)**2./(2.*(1.+tr**2)))/sqrt((1.+tr**2)**3)
# T(x) = (1.+alpha*(1+tr**2+((x-L/2)*tr)**2)*exp(-(x-L/2)**2./(2.*(1.+tr**2)))/sqrt((1.+tr**2)**5))/rho(x)

# set xlabel "$x$"

# set out 'kg-rho2.fig'
# set ylabel "$\\rho$"
# pl [][1:1.007]'kg4-5.resgp'   using 1:2 index I title "$\\ch_{4|5}$" w l lw 3,\
#    'kg9.resgp'   using 1:2 index I title "$\\ch_{9}$" w l lw 2,\
#     rho(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-rho})"
    
# set out 'kg-u2.fig'
# set ylabel "$u$"
# pl 'kg4-5.resgp'  using 1:3 index I  title "$\\ch_{4|5}$" w l lw 3,\
#    'kg9.resgp'  using 1:3 index I title "$\\ch_{9}$"  w l lw 2,\
#     u(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-u})"

# set out 'kg-T2.fig'
# set ylabel "$\\theta$"
# pl [][:1.004]'kg4-5.resgp'  using 1:4 index I  title "$\\ch_{4|5}$" w l lw 3,\
#    'kg9.resgp'  using 1:4 index I title "$\\ch_{9}$"  w l lw 2,\
#     T(x) title "Solu. analyt. (Eq.~\\ref{eq:kg-theta})"

# set term X11
# pl 'kg3.resgp' using 1:2 index I w l lw 4,\
#    'kg6.resgp' using 1:2 index I w l lw 3,\
#    'kg9.resgp' using 1:2 index I w l lw 2,\
#    rho(x) w l lc 0

# pl 'kg3.resgp' using 1:3 index I w l ,\
#    'kg6.resgp' using 1:3 index I w l lw 2,\
#    'kg9.resgp' using 1:3 index I w l lw 3,\
#    u(x) lw 4

# pl 'kg3.resgp' using 1:4 index I w l ,\
#    'kg6.resgp' using 1:4 index I w l lw 2,\
#    'kg9.resgp' using 1:4 index I w l lw 3,\
#    T(x) lw 4


