reset

# set term postscript  eps color enhanced "Helvetica" 17
# set out 'pr10Y.eps'

f(x,p,kn) = -6*kn + sqrt((6*kn)**2+(1+12*kn)*x/1000. +(p**2 +12*kn*p)*(1-x/1000.))

pl [2:998]'profilsX.res' index 0 using ($1)*($5) w l title "Kn0 = .1",\
   'profilsX.res' index 1 using ($1) w l title "Kn0 = 1"

#pl [0:1000]-6*.1 + sqrt((6*.1)**2+(1+12*.1)*x/1000. +(10**2 +12*.1*10)*(1-x/1000.))
#pl  [0:1000]-6*kn + sqrt((6*kn)**2+(1+12*kn)*x/1000. +(p**2 +12*kn*p)*(1-x/1000.)) - (-(p-1)*x/1000 + p)

!epstopdf pr10Y.eps
