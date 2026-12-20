reset

set terminal fig color textspecial metric size  8 6
#======================================================
set sample 100
set key top right
set key spacing 2.4

set xrange [-1.2:1.2]
set yrange [0:.7]

s = 1
mb(x) = (1./pi)*exp(-x**2/(2*s**2))

#======================================================
set out 'H3.fig'
set xlabel "$v_i / v_{max}(\\ch_3)$"
set ylabel "$\\omega_i(\\ch_3)$"
s=0.577350269189625731058868041145615279674530029296875
plot mb(x) title "Maxwell-Boltzmann" w l lw 1,\
     '../Q3.dat' title "$\\ch_3$" w im lw 3

set out 'H4.fig'
set xlabel "$v_i / v_{max}(\\ch_4)$"
set ylabel "$\\omega_i(\\ch_4)$"
s=0.428372990596132208196422652690671384334564208984375
plot mb(x) title "$Maxwell-Boltzmann$" w l lw 1,\
     '../Q4.dat' title "$\\ch_4$" w im lw 3

set out 'H5.fig'
set xlabel "$v_i / v_{max}(\\ch_5)$"
set ylabel "$\\omega_i(\\ch_5)$"
s=0.350021174581540694958903259248472750186920166015625
plot mb(x) title "$Maxwell-Boltzmann$" w l lw 1,\
     '../Q5.dat' title "$\\ch_5$" w im lw 3

set out 'H6.fig'
set xlabel "$v_i / v_{max}(\\ch_6)$"
set ylabel "$\\omega_i(\\ch_6)$"
s=0.30081906109523381953607668037875555455684661865234375
plot mb(x) title "Maxwell-Boltzmann" w l lw 1,\
     '../Q6.dat' title "$\\ch_6$" w im lw 3

set out 'H7.fig'
set xlabel "c_i / c_{max}(H_7)"
set ylabel "{/Symbol w}_i(H_7)"
s=0.266635401516704728663853529724292457103729248046875
plot mb(x) title "$\\feq$" w l lw 1,\
     '../Q7.dat' title "H_7" w im lw 3

set out 'H8.fig'
set xlabel "c_i / c_{max}(H_8)"
set ylabel "{/Symbol w}_i(H_8)"
s=0.24128088186510612822566201884910697117447853088378906
plot mb(x) title "$\\feq$" w l lw 1,\
     '../Q8.dat' title "H_8" w im lw 3

set yrange [0:.35]
mb(x) = (1./(2*pi))*exp(-x**2/(2*s**2))

set out 'H3-4.fig'
set xlabel "$v_i / v_{max}(\\ch_4)$"
set ylabel "$\\omega_i(\\ch_{3|4})$"
s=0.428372990596132208196422652690671384334564208984375
plot mb(x) title "Maxwell-Boltzmann" w l lw 1,\
     '../Q34.dat' index 0 title "$\\ch_3 \\in \\ch_{3|4}$" w im lw 3 lt 2,\
     '../Q34.dat' index 1 title "$\\ch_4 \\in \\ch_{3|4}$" w im lw 5 lt 4

set out 'H4-5.fig'
set xlabel "$v_i / v_{max}(\\ch_5)$"
set ylabel "$\\omega_i(\\ch_{4|5})$"
s=0.350021174581540694958903259248472750186920166015625
plot mb(x) title  "Maxwell-Boltzmann" w l lw 1,\
     '../Q45.dat' index 0 title "$\\ch_4 \\in \\ch_{4|5}$" w im lw 3 lt 2,\
     '../Q45.dat' index 1 title "$\\ch_5 \\in \\ch_{4|5}$" w im lw 5 lt 4
     
set out 'H5-6.fig'
set xlabel "c_i / c_{max}(H_6)"
set ylabel "{/Symbol w}_i(H_{5|6})"
s=0.30081906109523381953607668037875555455684661865234375
plot mb(x) title "$\\feq$" w l lw 1,\
     '../Q56.dat' index 0 title "H_5 in H_{5|6}" w im lw 3 lt 2,\
     '../Q56.dat' index 1 title "H_6 in H_{5|6}" w im lw 5 lt 4
     
set out 'H6-7.fig'
set xlabel "c_i / c_{max}(H_7)"
set ylabel "{/Symbol w}_i(H_{6|7})"
s=0.266635401516704728663853529724292457103729248046875
plot mb(x) title "$\\feq$" w l lw 1,\
     '../Q67.dat' index 0 title "H_6 in H_{6|7}" w im lw 3 lt 2,\
     '../Q67.dat' index 1 title "H_7 in H_{6|7}" w im lw 5 lt 4

