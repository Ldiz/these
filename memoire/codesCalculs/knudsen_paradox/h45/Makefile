CC      = g++
CFLAGS  = -O3

OBJ     = sim.o bulk.o bound.o
EXEC    = sim

all: $(EXEC)

$(EXEC): $(OBJ)
	$(CC) $(CFLAGS) -o $@ $^ 

sim.o: sim.cpp bulk.hpp bound.hpp constants.hpp
	${CC} $(CFLAGS) -c $< 

bulk.o: bulk.cpp bulk.hpp bound.hpp constants.hpp
	${CC} $(CFLAGS) -c $< 

bound.o: bound.cpp bound.hpp bulk.hpp constants.hpp
	${CC} $(CFLAGS) -c $< 

clean:
	rm -f  *.o *~

superclean:
	rm -f  $(EXEC) *.o *~ *.res
