reset

set terminal fig color textspecial metric size  8 6

#set sample 500
#set key center top  horizontal
#set key outside rmargin
set key spacing 1
#set key left

set xlabel "$y$"
set ylabel "$u_x (y) / U_0$"


set out 'transL40Kn8192.fig'
set xtics 3
L = 40
theo(x) = 1 -(x-(L-1)/2.)**2/((L-1)/2.)**2
I = 13

pl [:L-1][]theo(x) title "NS Analy. (non glis.)" w l lw 3,\
   './superbee1/profils.res'index I u 2  title "superbee"  w lp,\
   './koren1/profils.res'  index I u 2 title "koren" w lp,\
   './minmod1/profils.res'  index I u 2 title "minmod" w lp

   
set out 'transL15kn8192.fig'
set xtics 1
L = 15
theo(x) = 1 -(x-(L-1)/2.)**2/((L-1)/2.)**2

pl [:L-1][]theo(x) title "NS Analy. (non glis.)" w l lw 3,\
   './superbee2/profils.res'index I-2 u 2  title "superbee"  w lp,\
   './koren2/profils.res'  index I u 2 title "koren" w lp,\
   './minmod2/profils.res'  index I u 2 title "minmod" w lp

