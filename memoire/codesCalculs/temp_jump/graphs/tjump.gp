reset
set log x
set log y

     
plot [.004:3][:.1]'../h3/slip.txt' using 1:(4/3*$1*50*$4) title "H_3" w lp,\
     '../h3/slip.txt' using 1:(.05-($5-1)) title "H_3",\
     '../h4/slip.txt'  using 1:(4/3*$1*50*$4) title "H_4" w lp,\
     '../h4/slip.txt'  using 1:(.05-($5-1)) title "H_4",\
     '../h5/slip.txt'  using 1:(4/3*$1*50*$4) title "H_5" w lp,\
     '../h5/slip.txt'  using 1:(.05-($5-1)) title "H_5"


     # ,\
     # '../h45/slip.txt'  using 1:(4/3*$1*50*$4) title "H_{4|5}" w lp,\
     # '../h45/slip.txt'  using 1:(.05-($5-1)) title "H_{4|5}",\
     # '../h56/slip.txt'  using 1:(4/3*$1*50*$4) title "H_{5|6}" w lp,\
     # '../h56/slip.txt'  using 1:(.05-($5-1)) title "H_{5|6}"


