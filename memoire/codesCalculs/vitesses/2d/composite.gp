reset

set encod iso_8859_1
set term postscript eps enhanced "Helvetica" 25
set size ratio -1
#set key left bottom 
# set xlabel "c_x"
# set ylabel "c_y"

unset tics
unset box

# set out 'H3-4.eps'
# set label "(0,0)" at 0,0 point pt 6 ps 5 offset 1,-.5
# plot 'vec_H3' w vec filled head ls 1 lw 3 title "H_3",\
#      'vec_H4' w vec nofilled head ls 1 lw 1 title "H_4"


set out 'H4-5.eps'
set label "(0,0)" at 0,0 point pt 6 ps 5 offset 1,-.5
plot 'vec_H4' w vec filled head ls 1 title "H_4",\
     'vec_H5' w vec nofilled head ls 1 title "H_5"


# set out 'H5-6.eps'
# plot 'vec_H5' w vec filled head lw 2 title "H_5",\
#      'vec_H6' w vec filled head lw 2 title "H_6"

# set out 'H6-7.eps'
# plot 'vec_H6' w vec filled head lw 2 title "H_6",\
#      'vec_H7' w vec filled head lw 2 title "H_7"

# set out 'H7-8.eps'
# plot 'vec_H7' w vec filled head lw 2 title "H_7",\
#      'vec_H8' w vec filled head lw 2 title "H_8"
     
# set out 'H3-4-5-6-7-8.eps'
# plot 'vec_H4' w vec  title "H_4",\
#      'vec_H5' w vec  title "H_5",\
#      'vec_H6' w vec  title "H_6",\
#      'vec_H7' w vec  title "H_7",\
#      'vec_H8' w vec  title "H_8"
