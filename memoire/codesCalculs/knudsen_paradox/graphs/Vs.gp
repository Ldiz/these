reset
 set encod iso_8859_1
 set term postscript eps color enhanced "Helvetica" 17
# set out 'Vs.eps'

# set sample 500
# #set key left top box 
# set key left top 
# set key spacing 2.5

# set logscale x
# set xrange [.01:3]
# set xlabel "K_n"

# set logscale y
# set yrange [.02:100]
# set ylabel "U_{slip} / U_0"

# # Fit
# # a1 = 1.
# # #a2 = 0.13
# # Vsfit(x) = 4*(a1*x + 2*a2*x**2)
# # fit []Vsfit(x) '../h67/slip.txt' using 1:($2) via a2
# # #fit []Vsfit(x) '../h7/slip.txt' using 1:($2) via a1,a2
# # Vs(x) = Vsfit(x)
# #Vs(x) = 4*(1.14*x + 2*.31*x**2)
# Vs(x) = 4*x

# pl Vs(x) title "Theory" w li lw 3,\
#    '../h3/slip.txt' using 1:($2) title "H_3" w lp,\
#    '../h4/slip.txt' using 1:($2) title "H_4" w lp,\
#    '../h5/slip.txt' using 1:($2) title "H_5" w lp,\
#    '../h6/slip.txt' using 1:($2) title "H_6" w lp,\
#    '../h7/slip.txt' using 1:($2) title "H_7" w lp,\
#    '../h8/slip.txt' using 1:($2) title "H_8" w lp,\
#    '../h34/slip.txt' using 1:($2) title "H_{3|4}" w lp,\
#    '../h45/slip.txt' using 1:($2) title "H_{4|5}" w lp,\
#    '../h56/slip.txt' using 1:($2) title "H_{5|6}" w lp,\
#    '../h67/slip.txt' using 1:($2) title "H_{6|7}" w lp


#set sample 500
#set key left top box 
#set key left top
set key center top left
set key spacing 2.5

set logscale x
set xrange [.01:3]
set xlabel "K_n"

set logscale y
set yrange [:100]
set ylabel "U_{slip} / U_0"

# Fit
# a1 = 1.
# a2 = 0.13
# Vsfit(x) = 4*(a1*x + 2*a2*x**2)
# #fit []Vsfit(x) '../h67/slip.txt' using 1:($2) via a2
# #fit []Vsfit(x) '../h7/slip.txt' using 1:($2) via a1,a2
# Vs(x) = Vsfit(x)
Vs(x) = 4*(x + .31*x**2)
Vs1(x) = 4*(x)

set out 'Vs.eps'
pl Vs(x) title "Theory" w li lw 3,\
   '../h3/slip.txt' using 1:2 title "H_3" w lp,\
   '../h4/slip.txt' using 1:2 title "H_4" w lp,\
   '../h5/slip.txt' using 1:2 title "H_5" w lp,\
   '../h6/slip.txt' using 1:2 title "H_6" w lp,\
   '../h7/slip.txt' using 1:2 title "H_7" w lp,\
   '../h8/slip.txt' using 1:2 title "H_8" w lp

! epstopdf Vs.eps

set out 'Vscompo.eps'
pl Vs(x) title "Theory" w li lw 3,\
   '../h34/slip.txt' using 1:2 title "H_{3|4}" w lp,\
   '../h45/slip.txt' using 1:2 title "H_{4|5}" w lp,\
   '../h56/slip.txt' using 1:2 title "H_{5|6}" w lp,\
   '../h67/slip.txt' using 1:2 title "H_{6|7}" w lp

! epstopdf Vscompo.eps
   


