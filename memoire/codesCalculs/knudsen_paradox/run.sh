#!/bin/sh

for i in h[1-9] h[1-9][1-9]; do cp -f *.cpp *.hpp input $i; done


for i in h[1-9] h[1-9][1-9]; do
    cd $i
    echo $i
    rm -f *.res
    make superclean && make && sim
    cd ..
done

