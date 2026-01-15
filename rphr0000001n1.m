for iii=1:10
   a2=-400; a4=50;sigma=0.0004;h=100*(0.000001/10);
   [m,h]=phi4x(floor(h/0.0005/0.000001),0,min(real(roots([a4 0 a2 0]))),0.000001,sqrt(sigma),20);
   save(strcat('~/sigr0/r0000001',int2str(iii)));
end;
quit
