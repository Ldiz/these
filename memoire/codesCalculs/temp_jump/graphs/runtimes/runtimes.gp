reset
set encod iso_8859_1
set term postscript eps enhanced "Helvetica" 17
set out 'runtimes.eps'

unset key

set xrange [-1:10]
set xlabel "Schemes
set xtics ("H_3" 0,"H_4" 1,"H_5" 2,"H_6" 3,"H_7" 4,"H_8" 5,\
"H_{3|4}" 6,"H_{4|5}" 7,"H_{5|6}" 8,"H_{6|7}" 9)

set ylabel "Run time [H_3]"
set yrange [0:26]
set ytics 1
set grid

pl 'runtimes.txt' w im lw 5

! epstopdf runtimes.eps 
