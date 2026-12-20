s=2;
set xlabel "Racines"
set ylabel "Poids"

pl [-10:10][]'rw' index  9 using (s*$2):($3/s) w im title "quadrature (N = 68)", \
   (1./sqrt(2*acos(-1)*s**2))*exp(-x**2/(2*s**2)) title "Gaussienne";
