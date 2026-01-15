function [y,h,t]=phi4x(n,h0,y0,alpha,e,na) % y=phi4c(x,t,r,lamda)
% [y,h,t]=phi4x(n,h0,y0,alpha,e,na) 
% Euler discretization
% y=phi4c(x,t,r,lamda)
% 2d 1-loop correlation function, integrand.
% [m,h]=phi4x(100/0.001/5,0,min(real(roots([a4 0 a2 0]))),5,0.02,100);
% [m,h]=phi4x(100/dt/alpha,h0,min(real(roots([a4 0 a2 -h0]))),alpha,0.02,100);
 
% if nargin<4, lamda=1; end;
% if nargin<3, r=-1; end;

% y=x.*(1-exp(-2*lamda*(r+x.^2)*t))./(2*lamda*(r+x.^2));
% y(find(x==-r))=t;
% y=exp(-r*x)./x;
% y=exp(-2*r*x)-x.^(3/2).\1;
la=0.0005; dt=0.1; sdt=sqrt(dt); y(1,:)=y0*ones(1,na); r=-400; g=948;
%la=1; dt=.0005; sdt=sqrt(dt); y(1,:)=y0*ones(1,na); r=-1; g=1/6;
g=948;
r=-400;
%r=-1*(10/alpha)^(-2/5);
%r=-400*(10/alpha)^(-1/2);
%r=0;a
%r=r*(0.002/alpha)^(-1/3); g=g*(0.002/alpha)^(1/3);
t=[0:n]*dt';  
h=h0+alpha*t';
randn('seed',sum(100*clock)+3);
for i=1:n
 %y(i+1,:)=y(i,:)+dt*(-la*r*y(i,:)-la*g*y(i,:).^3+la*h(i)*ones(1,na))+e*randn(1,na)/sqrt(la)*sdt;
   y(i+1,:)=y(i,:)+dt*(-r*y(i,:)-g*y(i,:).^3+h(i)*ones(1,na))+e*randn(1,na)/sqrt(la)*sdt;
%   y(i+1,:)=y(i,:)+dt*(-r*y(i,:)-g*y(i,:).^3+h(i)*ones(1,na))+e*(alpha/10)^(1/2)*randn(1,na)/sqrt(la)*sdt;
end;
% y=mean(y')';
