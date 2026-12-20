//========================================================
// Fichier : boltzmannBGK.sci
// Language : Scilab
//
//       Résolution de l'equation Boltzmann-BGK 1D
//========================================================
clear;

//*** Function feq()
//*** Fonction de distribution d'équilibre.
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
  
  // feq pour N=2
  deff( '[y] = maxwellienne(c)', '[y] = rho.*(1.+ c*u + (c*u)^2/2. + (theta-1)*(c^2-1)/2. -u^2/2.)');
  
  // feq pour N=3
 // deff( '[y] = maxwellienne(c)', '[y] = rho.*(1.+ c*u + (c*u)^2/2. +  (theta-1.)*(c^2-1)/2. -u^2/2. + (c*u)^3/6.- (c*u).*u.^2/2. + (theta-1.).*(c.^2-2).*(c.*u)./2.)');
  
  for i= 1:length(cw(1,:)),
    fi(:,i) = cw(2,i).*maxwellienne(cw(1,i));
  end;
endfunction

//********************************************************//
//                ^^ Initialisation ^^                    //
//********************************************************//

// Définition des paramètres de la simulation 
// Mi0  : Moments initiaux
//      - M00 : Densité.
//      - M10 : Impulsion.
//      - M20 : Energie totale.
// tau : Temps de relaxation vers l'équilibre.
// Nx  : Nombre de noeuds en configurations.
// L   : Longueur de l'espace des configuration.
// x : Variable de configurations (position).
// Nv  : Nombre de noeuds en vitesses.  
// k   : Variable de Fourier.
// k0  : Vecteur d'onde du mode fondamantal.
// dt  : Pas de temps.
// Tf  : Temps discret final.

// Quadrature de G-H.
Nv = 9;
exec("GaussHermite.sci");
cw = [racines(hermite(Nv))' ; poids(hermite(Nv))'];

// Schemas composites
// cw = [[racines(hermite(Nv-1)); racines(hermite(Nv))]' ; [poids(hermite(Nv-1))./2;poids(hermite(Nv))./2]'];
// Nv=2*Nv-1;

// L  = 20; 
// Nx = 2*L;
// x  = L*[1:Nx]'/Nx; 
// dx = L/Nx;
// k0 = 2*%pi/L;
// k  = k0*[-[0:Nx/2],[Nx/2-1:-1:1]]';
// dt = (L./Nx)./(4*cw(1,length(cw(1,:)))); // Condition CFL : dx/dt <= c_{max} (= ici).
// Tf = floor(4*Nx*cw(1,length(cw(1,:))));
// tau = 6*dt;

L  = 50; 
Nx = 2^8;  
x  = L*[1:Nx]'/Nx; 
dx = L/Nx; 
k0 = 2*%pi/L;
k  = k0*[-[0:Nx/2],[Nx/2-1:-1:1]]';
//Tf = Nx/2;
dt = .1;//(L/Nx)/(cw(1,length(cw(1,:)))); // Condition CFL (dx/dt =
         //c_{max})
Tf = 100;
tau = 1*dt;

// ** Definition des moments initiaux ** //
//=== Densité initiale (M00 = rho).
rho0  = 1.; // Densité de référence.
// Densité initiale constante :
//M00 = rho0; 

M0 = zeros(Nx,Tf);
M1 = zeros(Nx,Tf);
M2 = zeros(Nx,Tf);

// Perturbation gaussienne d'amplitude alpha de la densité initiale :
alpha = .01; M00 = rho0 * (1. + alpha.*exp(-((x-L/2).^2)/(2))); 

// Perturbation sinusoidale d'amplitude alpha de la densité initiale :
//alpha = .1; M00 = rho0 * (1 + alpha*sin(4*%pi*x/L)); 

//=== Impulsion initiale.
// M10 = rho*u0
u0 = .0; // Vitesse initiale
M10 = M00.*u0;

//=== Energie totale initiale.
theta0 = 1.; // "Température" de référence (imposée à 1 du fait de la quadrature)
// M2 = D*rho*theta + rho*u^2
// Rmq. : theta = k_B * T / m  et D=1 (Dimension de l'espace).
M20 = M00*theta0 + (M10.^2)./M00;

// Condition de Pression constante :
//theta = theta0./M00; M20 = M00.*theta + (M10.^2)./M00;

//****************************************//
//             ^^  Simulation  ^^         //
//****************************************//
set figure_style new;
fig=gcf();
fig.pixmap='on';
clf();

// Initialisation de la fonction de distribution.
f = feq(M00,M10,M20,cw);

unix_g('rm kg.res')
fd = mopen("./kg.res",'w'); 
mfprintf(fd,'#Nv=%d, Tau=%f, dt=%f\n',Nv,tau,dt);   

// Boucle principale.
for t = 1:Tf,

  // Transport //
  for i=1:Nv, 
    fk(:,i) = fft(f(:,i));
    f(:,i)  = real(ifft(fk(:,i).*exp(%i*k*cw(1,i)*dt)));
  end;  
  
  // Calcul des Moments //
  M00 = sum(f,'c');
  M0(:,t) = M00(:);
  
  for i=1:Nx,
    M10(i) = sum((cw(1,:)).*f(i,:),'c');
  end;

  for i=1:Nx,
    M20(i) = sum(((cw(1,:)).^2).*f(i,:),'c');
  end;

  // Affichage //  
  delete(gce());
  //plot(x,M00,'.',x,1-u0+M10./M00,'+',x,(M20 - M10.*M10)./M00,'-'); 
  tr = (t-1)*dt;
  //plot(x,M00,'.',x,1+alpha.*exp(-(x-L/2).^2./(2.*(1.+tr^2)))./sqrt(1.+tr^2));
  //plot(x,M10./M00,'+',x,alpha.*(x-L/2).*tr.*exp(-(x-L/2).^2./(2.*(1.+tr.^2)))./sqrt((1.+tr^2)^3));
  plot(x,(M20 - M10.*M10),'.',x,1+alpha.*(1+tr.^2+((x-L/2).*tr).^2).*exp(-(x-L/2).^2./(2.*(1.+tr.^2)))./sqrt((1.+tr.^2).^5));
  show_pixmap;
  
  mfprintf(fd,'#Index %d, t = %f\n',t,(t-1)*dt);    
  for i=1:Nx,
    mfprintf(fd,'%f %f %f %f\n',i*dx,M00(i),M10(i)./M00(i),(M20(i) - M10(i)*M10(i))./M00(i));
  end
  fprintf(fd,'\n\n');
  
end; 

mclose (fd);
