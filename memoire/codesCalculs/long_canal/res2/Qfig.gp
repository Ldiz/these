reset

set terminal fig color solid textspecial metric small pointsmax 1000 
set out 'Q.fig'

#==================================
#set title "D{\351}bit"
#set sample 500
set key center top  horizontal
#set key outside rmargin
set key spacing 2.5
#set key left

set logscale x
set xrange [.005:6]
#set format x "10^{%L}"
set xlabel "$K_n$"

set logscale y
set yrange [.8:]
#set format y "10^{%L}"
set ylabel "$Q/Q_0$"

NS(x) = 1/(6*x)

# Fit Q0(x)
a1 = 1.
#a2 = .13
Q0fit(x) = 1/(6*x)*(1 + 6*a1*x + 12*a2*x**2)
fit [:]Q0fit(x) '../h67/results.res' using 1:($2) via a2
#fit []Q0fit(x) 'experimental.txt' using 1:($2) via a2,a3
Q0(x) = Q0fit(x)


plot Q0(x) title "BGK" w l lw 3,\
     NS(x) title "Navier-Stokes" w l lw 2,\
     'experimental.txt' using  1:2 title\
     "Valeurs exp\\'erimentales" w p ps 1.5 pt 6,\
     '../h3/results.res' using 1:2 title "$\\ch_3$" w lp,\
     '../h4/results.res' using 1:2 title "$\\ch_4$" w lp,\
     '../h5/results.res' using 1:2 title "$\\ch_5$" w lp,\
     '../h6/results.res' using 1:2 title "$\\ch_6$" w lp,\
     '../h7/results.res' using 1:2 title "$\\ch_7$" w lp,\
     '../h8/results.res' using 1:2 title "$\\ch_8$" w lp,\
     '../h34/results.res' using 1:2 title "$\\ch_{3|4}$" w lp,\
     '../h45/results.res' using 1:2 title "$\\ch_{4|5}$" w lp,\
     '../h56/results.res' using 1:2 title "$\\ch_{5|6}$" w lp,\
     '../h67/results.res' using 1:2 title "$\\ch_{6|7}$" w lp

