s=1;
set xlabel "Racines"
set ylabel "Poids"

set term eps

set out "H3_1d.eps";
pl [-5:5]'rw' index 2 using (s*$2):($3/s) w im title "quadrature (N = 3)", \
   (1./sqrt(2*acos(-1)*s**2))*exp(-x**2/(2*s**2)) title "Gaussienne";

set out "H4_1d.eps";
pl [-5:5]'rw' index 3 using (s*$2):($3/s) w im title "quadrature (N = 4)", \
   (1./sqrt(2*acos(-1)*s**2))*exp(-x**2/(2*s**2)) title "Gaussienne";
