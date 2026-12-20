reset
#set term X11
set key center top
#horizontal
#set key outside rmargin
set key spacing 2.5
#set key left

set logscale x
set logscale y
set xlabel 'Nombre de faisceaux ($N$)'
set ylabel 'Temps CPU'
set xrange [8:100]
#set yrange [1:50]

 set terminal fig color solid textspecial metric small pointsmax 1000 
 set output 'time.fig'

f(x)=a1*x**b1
g(x)=a2*x**b2
fit f(x) 'time' index 0 using 1:2 via a1,b1
fit g(x) 'time' index 1 using 1:2 via a2,b2
plot 'time' index 0 using 1:2 title "Quadratures simples" w p ps 2 pt 10 lc 10,\
     f(x) title "Fit : $0.08\\,N^{1.31}$" w l lc 10,\
     'time' index 1 using 1:2 title "Quadratures composites" w p ps 2 pt 5 lc 3 ,\
     g(x) title "Fit : $0.07\\,N^{1.31}$" w l lc 3


#replot
