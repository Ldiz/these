I = 200
!cat chaleur.res | tr ',' '.' >| chaleur.resgp

pl [][1:1.1]'chaleur.resgp'  using 1:2 index I title 'Boltzmann-BGK',\
   'chaleur.resgp'  using 1:3 index I w l title 'Chaleur' 
