CXX      = g++
CXXFLAGS =

INCLUDE  = include

DEPS     = vsforge.cpp \
	$(INCLUDE)/array.hpp \
	$(INCLUDE)/globalDefs.hpp \
	$(INCLUDE)/quad.hpp \
	$(INCLUDE)/sarray.hpp

ALL      = vsforge

all: $(ALL)

vsforge: $(DEPS)
	$(CXX) $(CXXFLAGS)  -o vsforge vsforge.cpp

doc: Doxyfile $(DEPS)
	doxygen Doxyfile

clean: 
	rm -f $(ALL)

superclean: 
	rm -f $(ALL)
	rm -rf doc
