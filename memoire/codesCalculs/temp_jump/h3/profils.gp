set term x11
reset
L0=2
L1=48

xo=0.5
x1=L1 -.5
sh=.5

g(x)= - a*x + b + c*x**3

set print 'slip.txt'
kn = .005
# idx=0
# idx_t=sprintf("slope=%2i",idx)
# fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
# pl 'profils.res' index idx using :4 title idx_t,g(x)
# print kn,g(xo),g(x1),a,b
# pause 2

kn=2*kn
idx=1
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.01,g(xo),g(x1)
#pause 2

kn=2*kn
idx=2
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.02,g(xo),g(x1)
#pause 2

kn=2*kn
idx=3
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.04,g(xo),g(x1)
#pause 2

kn=2*kn
idx=4
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.08,g(xo),g(x1)
#pause 2

kn=2*kn
idx=5
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.16,g(xo),g(x1)
#pause 2

kn=2*kn
idx=6
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.32,g(xo),g(x1)
#pause 2

kn=2*kn
idx=7
idx_t=sprintf("slope=%2i",idx)
fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
pl 'profils.res' index idx using :4 title idx_t,g(x)
print kn,g(xo),g(x1),a,b
#print 0.6:4,g(xo),g(x1)
pause 2

# kn=2*kn
# idx=9
# idx_t=sprintf("slope=%2i",idx)
# fit [L0:L1] g(x) 'profils.res' index idx using :4  via a,b,c
# pl 'profils.res' index idx using :4 title idx_t,g(x)
# print kn,g(xo),g(x1),a,b
# #print 2.56,g(xo),g(x1)
# #pause 2

set logscale x
#set logscale y
s = 1.015
#plot 'slip.txt' using 1:($4),'slip.txt' using 1:($5)
plot 'slip.txt' using 1:(4/3*$1*50*$4) w l,'slip.txt' using 1:(.05-($5-1)) w l
