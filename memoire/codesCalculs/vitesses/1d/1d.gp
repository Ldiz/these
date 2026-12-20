reset
set encod iso_8859_1
set term postscript color eps enhanced "Helvetica" 25

set xlabel "Vitesses (v_i)"
set ylabel "Poids (w_i)"

unset key

set out "H3_1d.eps"
set title "q = 3, D = 1"
pl 'rw' index 2 using 2:3 w im lw 5

set out "H4_1d.eps"
set title "q = 4, D = 1"
pl 'rw' index 3 using 2:3 w im lw 5
   
