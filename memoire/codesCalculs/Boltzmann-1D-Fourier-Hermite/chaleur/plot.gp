reset
set terminal fig color solid textspecial metric small pointsmax 1000 

set key spacing 2.5
set xlabel "$x$"
set ylabel "$\\theta(x)$"

I = 250

set out 'Temp1D1.fig'
pl 'thermH3.resgp'  using 1:3 index I title "Tempr\\'eraure initiale : $\\theta(x,t=0)$" w l,\
   'thermH3.resgp'  using 1:2 index I title '$\ch_{3}$',\
   'thermH4.resgp'  using 1:2 index I title '$\ch_{4}$',\
   'thermH5.resgp'  using 1:2 index I title '$\ch_{5}$',\
   'thermH6.resgp'  using 1:2 index I title '$\ch_{6}$' ,\
   'thermH7.resgp'  using 1:2 index I title '$\ch_{7}$' ,\
   'thermH8.resgp'  using 1:2 index I title '$\ch_{8}$' ,\
   'thermH4.resgp'  using 1:3 index I title "Solution Eq.~(\\ref{eq:chaleur})" w l lw 3

set out 'Temp1D2.fig'
pl 'thermH3.resgp'  using 1:3 index I title "Tempr\\'eraure initiale : $\\theta(x,t=0)$" w l,\
   'thermH3-4.resgp'  using 1:2 index I title '$\ch_{3|4}$' ,\
   'thermH4-5.resgp'  using 1:2 index I title '$\ch_{4|5}$' ,\
   'thermH5-6.resgp'  using 1:2 index I title '$\ch_{5|6}$' ,\
   'thermH4.resgp'  using 1:3 index I title "Solution Eq.~(\\ref{eq:chaleur})" w l lw 3


   
# pl [][:]'thermH4-5.resgp'  using 1:2 index I title 'Boltzmann-BGK',\
#    'thermH4-5.resgp'  using 1:3 index I w l title 'Chaleur'
