

#==================================
#set title "D{\351}bit"
#set sample 500
#set key center top  horizontal
#set key outside rmargin
set key spacing 2.5
#set key left

set logscale x
set xrange [.001:6]
#set format x "10^{%L}"
set xlabel "$K_n$"

set logscale y
set yrange [.1:]
#set format y "10^{%L}"
set ylabel "$Q/Q_0$"

NS(x) = 1/(6*x)

# Fit Q0(x)
a1 = 1.
a2 = .13
Q0fit(x) = 1/(6*x)*(1 + 6*a1*x + 12*a2*x**2)
#fit [:]Q0fit(x) '../h67/results.res' using 1:($2) via a2
#fit []Q0fit(x) 'experimental.txt' using 1:($2) via a2,a3
Q0(x) = Q0fit(x)

set out 'Q.fig'
plot Q0(x) title "BGK" w l lw 3,\
     NS(x) title "NS non glis." w l lw 2,\
     'experimental.txt' using  1:2 title\
     "Valeurs exp\\'erimentales" w p ps 1.5 pt 6,\
     '../h3/results.res' using 1:2 title "$\\ch_3$" w lp,\
     '../h4/results.res' using 1:2 title "$\\ch_4$" w lp,\
     '../h5/results.res' using 1:2 title "$\\ch_5$" w lp,\
     '../h6/results.res' using 1:2 title "$\\ch_6$" w lp,\
     '../h7/results.res' using 1:2 title "$\\ch_7$" w lp,\
     '../h8/results.res' using 1:2 title "$\\ch_8$" w lp

set out 'Qcompo.fig'
plot Q0(x) title "BGK" w l lw 3,\
     NS(x) title "NS non glis." w l lw 2,\
     'experimental.txt' using  1:2 title\
     "Valeurs exp\\'erimentales" w p ps 1.5 pt 6,\
     '../h34/results.res' using 1:2 title "$\\ch_{3|4}$" w lp,\
     '../h45/results.res' using 1:2 title "$\\ch_{4|5}$" w lp,\
     '../h56/results.res' using 1:2 title "$\\ch_{5|6}$" w lp,\
     '../h67/results.res' using 1:2 title "$\\ch_{6|7}$" w lp

set key right
set out 'QBounce.fig'
plot Q0(x) title "BGK" w l lw 3,\
     NS(x) title "NS non glis." w l lw 2,\
     'experimental.txt' using  1:2 title\
     "Valeurs exp\\'erimentales" w p ps 1.5 pt 6,\
     '../h3/results.res' using 1:2 title "LBM $D_2Q_9$, bords cinétiques" w lp,\
     'Bounce.txt' using 1:2 title "LBM $D_2Q_9$, Bounce-Back" w lp
#reset; set term x11
set log x
set log y
set xrange [.001:200]
set yrange [.5:]

a1 = 1.; a2 = .13
Q0(x) = 1/(6*x) + a1 + 2*a2*x
Q00(x) = 1/sqrt(pi)*log(x)
set out 'Qexplications.fig'

plot Q0(x) title "$Q_0$ (Eq.~\\eqref{eq:QonQ0}) avec $C_1 = 1$ et $C_2 = O,13$" w l lw 3,\
     Q00(x) title "$Q_{\\infty}$ (Eq.~\\eqref{eq:QinfonQ0})" w l lw 3,\
     NS(x) title "N-S non-glissement" w l lw 2,\
     'experimental.txt' using  1:2 title\
     "Valeurs exp\\'erimentales (\\cf Tab.~\\ref{tab:QvsKn})" w p ps 1.5 pt 6
     
#set key left
