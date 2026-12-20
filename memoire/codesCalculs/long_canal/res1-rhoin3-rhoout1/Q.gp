reset
set encod iso_8859_1
set term postscript eps color enhanced "Helvetica" 17
set out 'Q.eps'

#==================================
#set title "D{\351}bit"
set sample 500
set key center top horizontal
set key spacing 2.5
#set key left

set logscale x
set xrange [.005:5]
#set format x "10^{%L}"
set xlabel "K_n"

set logscale y
set yrange [.8:]
#set format y "10^{%L}"
set ylabel "Q/Q_0"

NS(x) = 1/(6*x)

# Fit Q0(x)
a1 = 1.
a2 = .13
Q0fit(x) = 1/(6*x)*(1 + 6*a1*x + 12*a2*x**2)
#fit [:]Q0fit(x) '../h67/results' using 1:($2) via a2
#fit []Q0fit(x) 'experimental.txt' using 1:($2) via a2,a3
Q0(x) = Q0fit(x)


plot Q0(x) title "BGK" w l lw 3,\
     NS(x) title "Navier-Stokes" w l lw 2,\
     'experimental.txt' using  1:2 title\
     "Valeurs experimentales" w p ps 1.5 pt 6,\
     'results' using 1:2 title "H_{4|5}" w lp
     
! epstopdf Q.eps
