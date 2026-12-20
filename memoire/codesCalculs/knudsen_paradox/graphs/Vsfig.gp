reset

set terminal fig color solid textspecial metric small pointsmax 1000 


#set sample 500
#set key left top box 
#set key left top
set key center top left
set key spacing 2.5

set logscale x
set xrange [.001:3]
set xlabel "$K_n$"

set logscale y
set yrange [:100]
set ylabel "$U_{slip} / U_0$"

# Fit
# a1 = 1.
# a2 = 0.13
# Vsfit(x) = 4*(a1*x + 2*a2*x**2)
# #fit []Vsfit(x) '../h67/slip.txt' using 1:($2) via a2
# #fit []Vsfit(x) '../h7/slip.txt' using 1:($2) via a1,a2
# Vs(x) = Vsfit(x)
Vs(x) = 4*(x + 2*.31*x**2)
Vs1(x) = 4*(x)

set out 'Vs.fig'
pl Vs(x) title "Eq. (\\ref{eq:glissement})" w li lw 3,\
   Vs1(x) title "$4\\,K_n$)" w li lw 3,\
   '../h3/slip.txt' using 1:2 title "$\\ch_3$" w lp,\
   '../h4/slip.txt' using 1:2 title "$\\ch_4$" w lp,\
   '../h5/slip.txt' using 1:2 title "$\\ch_5$" w lp,\
   '../h6/slip.txt' using 1:2 title "$\\ch_6$" w lp,\
   '../h7/slip.txt' using 1:2 title "$\\ch_7$" w lp,\
   '../h8/slip.txt' using 1:2 title "$\\ch_8$" w lp

set out 'Vscompo.fig'
pl Vs(x) title "Th\\'eorique" w li lw 3,\
   '../h34/slip.txt' using 1:2 title "$\\ch_{3|4}$" w lp,\
   '../h45/slip.txt' using 1:2 title "$\\ch_{4|5}$" w lp,\
   '../h56/slip.txt' using 1:2 title "$\\ch_{5|6}$" w lp,\
   '../h67/slip.txt' using 1:2 title "$\\ch_{6|7}$" w lp

