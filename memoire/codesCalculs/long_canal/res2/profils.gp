set term x11
reset
L0=0
L1=24

xo=0.5
sh=.5

g(x)=-a*((x-c)/b-1)*((x-c)/b)

set print 'slip.txt'

kn=.01
idx=0
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=1
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=2
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=3
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=4
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=5
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=6
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2

kn=kn*2
idx=7
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
pl 'profils.res' index idx using :($2) title idx_t,g(x)
print kn,g(xo),g(15.5)
pause 2


# kn=kn*2
# idx=9
# idx_t=sprintf("slope=%2i",idx)
# fit [L0:L1] g(x) 'profils.res' index idx using :($2)  via a,b,c
# pl 'profils.res' index idx using :($2) title idx_t,g(x)
# print kn,g(xo),g(15.5)
# pause 2

set logscale x
set logscale y
s = 1.015
plot 'slip.txt' using 1:2, 4*(x+2*.13*x**2)

