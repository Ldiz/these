reset

set terminal latex roman 11 size 12cm, 7cm rotate

#set sample 500
#set key center top  horizontal
#set key outside rmargin
set key spacing 1
#set key left

set xlabel "$y$"
set ylabel "$u_x (y) / U_0$"


set out 'trans1.tex'
set xtics 3
L = 40
theo(x) = 1 -(x-(L-1)/2.)**2/((L-1)/2.)**2
I = 0

pl [:L-1][]theo(x) title "Navier-Stokes sans glissement" w l lw 3,\
   './superbee1/profils.res'index I u 2  title "superbee"  w l,\
   './koren1/profils.res'  index I u 2 title "koren" w l,\
   './minmod1/profils.res'  index I u 2 title "minmod" w l

   
set out 'trans2.tex'
set xtics 1
L = 15
theo(x) = 1 -(x-(L-1)/2.)**2/((L-1)/2.)**2

pl [:L-1][]theo(x) title "Navier-Stokes sans glissement" w l lw 3,\
   './superbee2/profils.res'index I-2 u 2  title "superbee"  w l,\
   './koren2/profils.res'  index I u 2 title "koren" w l,\
   './minmod2/profils.res'  index I u 2 title "minmod" w l

