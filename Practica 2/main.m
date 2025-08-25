
Ip=0.0079;
Mc=0.7031;
Lp=0.3302;
Mp=0.23;
Fc=0;
Beq=4.3;
g=9.81;
Bp=0.0024;

X0=[0; 0; 1; 0];

[t,X]= ode45(@(t,X) invert_pen(t,X,Ip, Mc, Lp, Mp, Fc, Beq, g, Bp), [0 10], X0);

figure;
subplot(2,1,1); 
plot(t, X(:,1));
title('Posicion');
subplot(2,1,2); 
plot(t, X(:,3));
title('Angulo')
