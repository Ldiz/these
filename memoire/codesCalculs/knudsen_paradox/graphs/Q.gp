reset; set term x11

#==================================
#set title "D{\351}bit"
#set sample 500
#set key center top  horizontal
#set key outside rmargin
set key spacing 2.5
#set key left

set logscale x
set xrange [.001:100]
#set format x "10^{%L}"
set xlabel "$K_n$"

set logscale y
set yrange [.9:]
#set format y "10^{%L}"
set ylabel "$Q/Q_0$"

NS(x) = 1/(6*x)

# Fit
Q0(x) = 1/(6*x)*(1. + 6*c1*x + c2*12*x**2)
Q1(x) = 1/(6*x)*(1. + 6*1*x)
Q00(x) = 1/sqrt(pi)*log(x)
fit [.1:100]Q0(x) 'data.txt' using 1:($2) via  c1,c2



# set xrange [.001:200]
# set yrange [.5:]

# plot Q0(x) title "$Q_0$ (Eq.~\\eqref{eq:QonQ0}) avec $C_1 = 1$ et $C_2 = O,13$" w l lw 3,\
#      Q00(x) title "$Q_{\\infty}$ (Eq.~\\eqref{eq:QinfonQ0})" w l lw 3,\
#      Q1(x) title "$Q_{\\infty}$ (Eq.~\\eqref{eq:QinfonQ0})" w l lw 3,\
#      NS(x) title "N-S non-glissement" w l lw 2,\
#      'experimental.txt' using  1:2 title\
#      "Valeurs exp\\'erimentales (\\cf Tab.~\\ref{tab:QvsKn})" w p ps 1.5 pt 6
   

plot Q0(x) title "$Q_0$ (Eq.~\\eqref{eq:QonQ0}) avec $C_1 = 1$ et $C_2 = O,13$" w l lw 3,\
     Q00(x) title "$Q_{\\infty}$ (Eq.~\\eqref{eq:QinfonQ0})" w l lw 3,\
     Q1(x) title "$Q_{\\infty}$ (Eq.~\\eqref{eq:QinfonQ0})" w l lw 3,\
     NS(x) title "N-S non-glissement" w l lw 2,\
     'data.txt' using  1:2 w p ps 1.5 pt 6,\
     '../h34/results.res' using 1:2 title "$\\ch_{3|4}$" w lp,\
     '../h45/results.res' using 1:2 title "$\\ch_{4|5}$" w lp,\
     '../h56/results.res' using 1:2 title "$\\ch_{5|6}$" w lp,\
     '../h67/results.res' using 1:2 title "$\\ch_{6|7}$" w lp
   
