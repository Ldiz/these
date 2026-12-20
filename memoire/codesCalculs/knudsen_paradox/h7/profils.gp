set term x11
reset
L0=2
L1=98

xo=0.5
sh=.5

g(x)=-a*((x-c)/b-1)*((x-c)/b)

set print 'slip.txt'

idx=0
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.005,g(xo),g(15.5)
pause 2

idx=1
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.01,g(xo),g(15.5)
pause 2

idx=2
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.02,g(xo),g(15.5)
pause 2

idx=3
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.04,g(xo),g(15.5)
pause 2

idx=4
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.08,g(xo),g(15.5)
pause 2

idx=5
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.16,g(xo),g(15.5)
pause 2

idx=6
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.32,g(xo),g(15.5)
pause 2

idx=7
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 0.64,g(xo),g(15.5)
pause 2



idx=9
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print 2.56,g(xo),g(15.5)
pause 2

set logscale x
set logscale y
s = 1.015
c0=1/sqrt(3)
plot 'slip.txt' using 1:2, 4*(s*x+(2*s**2 - 1)*x**2)

