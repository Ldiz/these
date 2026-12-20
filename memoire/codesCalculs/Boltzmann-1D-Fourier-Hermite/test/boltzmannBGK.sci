//========================================================
// Fichier : boltzmannBGK.sci
// Language : Scilab
//
//       Résolution de l'equation Boltzmann-BGK 1D
//========================================================
clear;

//********************************************************
//                    Function feq()
//********************************************************
//*** Fonction de distribution d'équilibre.
//***
// Liste des arguments :
// Mi : Moments de f.
//      - M0 : Densité.
//      - M1 : Impulsion.
//      - M2 : Energie totale.
// ci : Noeuds des l'espace des vitesses.
// wi : Poids de la quadrature.
function [fi] = feq(M0,M1,M2,cw)
rho = M0; 
u = M1./rho;
theta = (M2 - (u.^2)./rho)./rho;

// feq pour N=0
//deff( '[y] = maxwellienne(c)', '[y] = rho');

// feq pour N=1
//deff( '[y] = maxwellienne(c)', '[y] = rho.*(1.+ c*u)');

// feq pour N=2
deff( '[y] = maxwellienne(c)', '[y] = rho.*(1.+ c*u + (c*u)^2/2. + (theta-1)*(c^2-1)/2. -u^2/2.)');

// feq pour N=3
// deff( '[y] = maxwellienne(c)', ...
//     '[y] = rho.*(1.+ c*u + (c*u)^2/2. +  (theta-1.)*(c^2-1)/2. -u^2/2. + ... 
//     (c*u)^3/6.- (c*u).*u.^2/2. + (theta-1.).*(c.^2-2).*(c.*u)./2.)');

for i= 1:length(cw(1,:)),
  fi(:,i) = cw(2,i).*maxwellienne(cw(1,i));
end;
endfunction

//********************************************************
//*** Initialisation
//********************************************************

// Définition des paramètres de la simulation 
// Mi  : Moments initiaux
//      - M0 : Densité.
//      - M1 : Impulsion.
//      - M2 : Energie totale.
// tau : Temps de relaxation vers l'équilibre.
// Nx  : Nombre de noeuds en configurations.
// L   : Longueur de l'espace des configuration.
// x   : Variable de configurations (position).
// dx  : Pas d'espace.
// Nv  : Nombre de noeuds en vitesses.  
// k   : Variable de Fourier.
// k0  : Vecteur d'onde du mode fondamantal.
// dt  : Pas de temps.
// Tf  : Temps discret final.
// Nv  : Nombre de vitesses discretes.

//*** Quadrature de G-H.
exec("GaussHermite.sci");
Nv = 50; 
//*** Schemas 'Pures'
cw = [racines(hermite(Nv))' ; poids(hermite(Nv))'];

//*** Schemas composites
//cw = [[racines(hermite(Nv-1)); racines(hermite(Nv))]' ; [poids(hermite(Nv-1))./2;poids(hermite(Nv))./2]'];
//Nv=2*Nv-1; // Nombre de vitesses discretes du schema composites.


L  = 20; 
Nx = 2*L;
x  = L*[1:Nx]'/Nx; 
dx = L/Nx;
k0 = 2*%pi/L;
k  = k0*[-[0:Nx/2],[Nx/2-1:-1:1]]';
dt = .1;
//(L./Nx)./(4*cw(1,length(cw(1,:)))); // Condition CFL : dx/dt <= c_{max} (= ici).
Tf = 500;//floor(4*Nx*cw(1,length(cw(1,:))));
tau = 10*dt;

//*** Definition des moments initiaux
//=== Densité initiale (M00 = rho).
rho0  = 1.; // Densité de référence.
// Densité initiale constante :
//M0 = rho0; 

// Perturbation gaussienne d'amplitude alpha de la densité initiale :
alpha = .01; M0 = rho0 * (1. + alpha.*exp(-(((x)-L/2).^2)/(2))); 

// Perturbation sinusoidale d'amplitude alpha de la densité initiale :
//alpha = .1; M00 = rho0 * (1 + alpha*sin(2*%pi*(x-1)/(L))); 

//=== Impulsion initiale.
// M1 = rho*u0
u0 = 0; // Vitesse initiale
M1 = M0.*u0;

//=== Energie totale initiale.
theta0 = 1; // 'Température' de référence (imposée à 1 du fait de la quadrature).
// M2 = D*rho*theta + rho*u^2
// Rmq. : theta = k_B * T / m  et D = 1 (Dimension de l'espace).
//M2 = M0*theta0 + (M1.^2)./M0; theta = (theta0./M0).*M0;

// Condition de Pression constante :
theta = theta0./M0; M2 = M0.*theta + (M1.^2)./M0;

// Diffusivité de masse est de chaleur.
dens = rho0 * (1. + alpha.*exp(-(((x)-L/2).^2)/(2)));
densTmp = dens;
temp = theta;
tempTmp =temp;

//********************************************************
//*** Simulation
//********************************************************
set figure_style new;
fig=gcf();
fig.pixmap='on';
clf();

// Initialisation de la fonction de distribution.
f = feq(M0,M1,M2,cw);

unix_g('rm diff.res')
fd = mopen("./diff.res",'w'); 
mfprintf(fd,'#Nv=%d, Tau=%f, dt=%f\n',Nv,tau,dt);   

// Boucle principale.
for t = 1:Tf,

  // Transport //
  for i=1:Nv, 
    fk(:,i) = fft(f(:,i));
    f(:,i)  = real(ifft(fk(:,i).*exp(%i*k*cw(1,i)*dt)));
  end;  
  
  // Calcul des Moments //
  M0 = sum(f,'c');
  
  for i=1:Nx,
    M1(i) = sum((cw(1,:)).*f(i,:),'c');
  end;

  for i=1:Nx,
    M2(i) = sum(((cw(1,:)).^2).*f(i,:),'c');
  end;
  
  // Collisions //
  f = f - (dt./(tau+dt/2)).*(f - feq(M0,M1,M2,cw)); 
  
  //** Résolution de l'équation de la chaleur **//
  // Calcul de la diffusivite thermique locale //
  densTmp(1) = dens(1) + tau*(dt/dx^2)*(dens(2) + dens(Nx) -2*dens(1));
  densTmp(Nx) = dens(Nx) + tau*(dt/dx^2)*(dens(1) + dens(Nx-1) -2*dens(Nx));
  
  tempTmp(1) = temp(1) + tau*(dt/dx^2)*(temp(2) + temp(Nx) -2*temp(1));  
  tempTmp(Nx) = temp(Nx) + tau*(dt/dx^2)*(temp(1) + temp(Nx-1) -2*temp(Nx));
    
  for i=2:(Nx-1),
    tempTmp(i) = temp(i) + tau*(dt/dx^2)*(temp(i+1) + temp(i-1) -2*temp(i)); 
    densTmp(i) = dens(i) + tau*(dt/dx^2)*(dens(i+1) + dens(i-1) -2*dens(i));
  end
  
  temp = tempTmp; 
  dens = densTmp;
  
  mfprintf(fd,'#Index %d, t = %f\n',t,(t-1)*dt); 
  for i=1:Nx,
//    mfprintf(fd,'%f %f %f\n',i*dx,(M2(i) - M1(i)*M1(i))./M0(i),theta(i));     
    mfprintf(fd,'%f %f %f %f %f\n',i*dx,M0(i),dens(i),(M2(i) - M1(i)*M1(i))./M0(i),theta(i));
  end
  mfprintf(fd,'\n\n');
   
  tr = (t-1)*dt;
  
  // Affichage //   
  delete(gce()); 
  plot(x,M0,'.-',x,dens,x,(M2 - M1.*M1)./M0,'+-',x,temp); 
  show_pixmap;
  
end; // Fin de la boucle principale.

mclose (fd);
