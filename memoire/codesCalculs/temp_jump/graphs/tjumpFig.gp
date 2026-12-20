reset

set terminal fig color solid textspecial metric small pointsmax 1000 
set out 'Tj.fig'

#==================================
#set title "D{\351}bit"
#set sample 500
#set key center top  horizontal
#set key outside rmargin
set key bott
set key spacing 2
#set key left

set logscale x
set xrange [.004:1]
#set format x "10^{%L}"
set xlabel "$K_n$"

set logscale y
set yrange [:.1]
#set format y "10^{%L}"
set ylabel "$\\theta_{jump} / \\theta_0$"

# plot [.004:3][:.1]'../h3/slip.txt' using 1:(4/3*$1*50*$4) title "$H_3$" w lp,\
#      '../h3/slip.txt' using 1:(.05-($5-1)) title "$\\ch_3$",\
#      '../h4/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_4$" w lp,\
#      '../h4/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_4$",\
#      '../h5/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_5$" w lp,\
#      '../h5/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_5$",\
#      '../h45/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_{4|5}$" w lp,\
#      '../h45/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_{4|5}$",\
#      '../h56/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_{5|6}$" w lp,\
#      '../h56/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_{5|6}$"

# plot  '../h3/slip.txt' using 1:(.05-($5-1)) title "$\\ch_3$" w lp,\
#       '../h4/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_4$" w lp,\
#       '../h5/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_5$" w lp,\
#       '../h45/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_{4|5}$" w lp,\
#       '../h56/slip.txt'  using 1:(.05-($5-1)) title "$\\ch_{5|6}$" w lp,\
#       '../h56/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_{5|6}$ (Pour comparaison)" w lp ls 0 lw 2

plot '../h3/slip.txt' using 1:(4/3*$1*50*$4) title "$\\ch_3$" w lp,\
     '../h4/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_4$" w lp,\
     '../h5/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_5$" w lp,\
     '../h45/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_{4|5}$" w lp,\
     '../h56/slip.txt'  using 1:(4/3*$1*50*$4) title "$\\ch_{5|6}$" w lp
