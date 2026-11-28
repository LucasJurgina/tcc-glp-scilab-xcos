// TCC de Lucas Jurgina Mendes. Executar este arquivo no Scilab 2026.0.1.
// As tabelas CSV sao gravadas junto ao script.
clear;
pasta = get_absolute_file_path("reproduzir.sce");
s = poly(0,"s");
K = 2.210;
a = 4.505/(2*22.5);
w = sqrt(1/22.5-a^2);
ti = atan(w/a)/w;
yi = K*(1-exp(-a*ti)*(cos(w*ti)+a/w*sin(w*ti)));
m = K/(22.5*w)*exp(-a*ti)*sin(w*ti);
L = ti-yi/m; T = K/m; q = L/T;
p1=1.2*T/(K*L); i1=p1/(2*L); d1=p1*L/2;
p2=(4/(3*q)+1/4)/K; i2=p2/(L*(32+6*q)/(13+8*q)); d2=p2*4*L/(11+2*q);
ganhos=[p1,i1,d1;p2,i2,d2;0.075*p2,0.075*i2,0.075*d2];
tn=0:0.01:100;
nominal=zeros(length(tn),3);
for j=1:3
    g=ganhos(j,:);
    num=K*(g(3)*s^2+g(1)*s+g(2));
    den=s*(22.5*s^2+4.505*s+1)+num;
    nominal(:,j)=85*csim("step",tn,syslin("c",num/den))';
end
csvWrite([tn',nominal],pasta+"nominal.csv",",",".","%.10g");
// Inventario e abertura em fracoes de suas escalas; derivada do erro.
// Integracao condicional impede acúmulo que agravaria a saturacao.
function [t,r,y,u]=batelada(g,dt)
    t=(0:dt:7200)'; k=0.85/4500;
    r=min(k*t,0.85*ones(t));
    y=zeros(t); u=zeros(t); integ=0; anterior=0;
    for n=1:length(t)
        e=r(n)-y(n); d=(e-anterior)/dt;
        livre=g(1)*e+integ+g(3)*d;
        u(n)=min(1,max(0,livre));
        if (livre>=0 & livre<=1) | (livre>1 & e<0) | (livre<0 & e>0) then
            integ=integ+g(2)*e*dt;
        end
        if n<length(t) then y(n+1)=y(n)+dt*k*u(n); end
        anterior=e;
    end
endfunction
for dt=[1,0.5]
    fy=[];fu=[];
    for j=1:3
        [t,r,y,u]=batelada(ganhos(j,:),dt);
        fy=[fy,y];fu=[fu,u];
    end
    if dt==1 then
        series = [t,100*r,100*fy,100*fu];
        csvWrite(series,pasta+"batelada.csv",",",".","%.10g");
    end
    if dt==0.5 then
        finais = [100*fy(4500/dt+1,:);100*fy($,:)];
        csvWrite(finais,pasta+"convergencia.csv",",",".","%.10g");
    end
end
V=117.270; mg=0.85*V*520; C=37845*490+mg*2500;
Cw=20*1000/3600*4184; tau=C/Cw;
alfa=45/(7850*490); atraso=0.0254^2/alfa;
tt=(0:10:21600)';
temp=zeros(length(tt),3);
for j=1:3
    efet=[1,0.75,0.50]; tauj=tau/efet(j);
    tempoAtivo=max(tt-atraso,zeros(tt));
    temp(:,j)=20+20*exp(-tempoAtivo/tauj);
end
csvWrite([tt,temp],pasta+"termico.csv",",",".","%.10g");
csvWrite(ganhos,pasta+"ganhos.csv",",",".","%.12g");
parametros = [ti,yi,m,L,T,mg,C,Cw,tau,atraso];
csvWrite(parametros,pasta+"parametros.csv",",",".","%.12g");
