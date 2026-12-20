reset

set terminal fig textspecial metric size  8 6
#======================================================
set sample 100
set key top 
set key spacing 2.4
set size ratio -1
set key tmargin

unset tics
unset box

set xlabel "$c_{i\\,x}/v_{max}(\\ch_3)$"
set ylabel "$v_{i\\,y}/v_{max}(\\ch_3)$"

# set out 'H3-2D.fig'
# set label "(0,0)" at 0,0 point pt 6 ps 2 offset 1,-.5
# plot 'vec_H3' w vec filled head ls 1 lw 1 title "$\\ch_3$"


# set xlabel "$v_{i\\,x}/v_{max}(\\ch_4)$"
# set ylabel "$v_{i\\,y}/v_{max}(\\ch_4)$"
# set out 'H4-2D.fig'
# unset label 
# plot 'vec_H4' w vec filled head  ls 1 lw 1 title "$\\ch_4$"

# set xlabel "$v_{i\\,x}/v_{max}(\\ch_5)$"
# set ylabel "$v_{i\\,y}/v_{max}(\\ch_5)$"
# set out 'H5-2D.fig'
# set label "(0,0)" at 0,0 point pt 6 ps 2 offset 1,-.5
# plot 'vec_H5' w vec filled head  ls 1 lw 1 title "$\\ch_5$"

# set xlabel "$v_{i\\,x}/v_{max}(\\ch_6)$"
# set ylabel "$v_{i\\,y}/v_{max}(\\ch_6)$"
# set out 'H6-2D.fig'
# unset label 
# plot 'vec_H6' w vec filled head  ls 1 lw 1 title "$\\ch_6$"

# set out 'H34-2D.fig'
# set label "(0,0)" at 0,0 point pt 6 ps 2 offset 1,-.5
# plot 'vec_H3' w vec filled head ls 1 lw 2.5 title "$\\ch_3 \\in \\ch_{3|4}$",\
#      'vec_H4' w vec nofilled head ls 3 lw 1 title "$\\ch_4 \\in \\ch_{3|4}$"

set out 'H45-2D.fig'


set xlabel "$c_{i\\,x}/c_{max}^{\\mathcal H_{5}}$"
set ylabel "$c_{i\\,y}/c_{max}^{\\mathcal H_{5}}$"

set label "" at 0,0 point pt 6 ps 2 offset 1,-.5
plot 'vec_H4' w vec filled head ls 1 lw 1 title "$\\mathcal H_4 \\in \\mathcal H_{4|5}$" ,\
     'vec_H5' w vec nofilled head ls 3 lw 1 title "$\\mathcal H_5 \\in \\mathcal H_{4|5}$"


! fig2pdf H45-2D.fig
# set out 'H2.eps'
# plot 'vec_H2' w vec title "H2"

# set out 'H3.eps'
# plot 'vec_H3' w vec title "H2"

# set out 'H3-2D.eps'
# #set title "q = 3, D = 2"
# set label "(0,0)" at 0,0 point pt 6 ps 5 offset 1,-.5
# plot 'vec_H3' title "H_3"  w vec  filled head lw 2 lc 0
# unset label

# set out 'H4-2D.eps'
# #set title "q = 4, D = 2"
# plot 'vec_H4' title "H_4" w vec filled head lw 2 lc 0

# #unset title
# set out 'H5.eps'
# set label "(0,0)" at 0,0 point pt 6 ps 5 offset 1,-.5
# plot 'vec_H5' w vec title "q = 5"

# set out 'H6.eps'
# plot 'vec_H6' w vec title "q = 6"

# set out 'H7.eps'
# set label "(0,0)" at 0,0 point pt 6 ps 5 offset 1,-.5
# plot 'vec_H7' w vec title "q = 7"

# set out 'H8.eps'
# plot 'vec_H8' w vec title "q = 8"

# set out 'H9.eps'
# set label "(0,0)" at 0,0 point pt 6 ps 5 offset 1,-.5
# plot 'vec_H9' w vec title "q = 9"

# set out 'H10.eps'
# plot 'vec_H10' w vec title "H10"

# set out 'H20.eps'
# plot 'vec_H20' w vec title "H20"

# set out 'H3-4-2D.eps'
# plot 'vec_H3' w vec  filled head lw 3 title "H_3",'vec_H4' w vec filled head lw 2 title "H_4"

# set out 'H4-5.eps'
# plot 'vec_H4' w vec  filled head lw 3 title "H_4",'vec_H5' w vec filled head lw 2 title "H_5"
