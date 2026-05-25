function [expression,input]=namer(polarised,propogation)
%this function takes two vectors 
%\nFirst is the polarised vector and other one is propogation vectors to
%make electric field
%the output is the text for electric field and a vector containing
%polarised and propogation vector in same order
x1=polarised(:,1);y1=polarised(:,2);z1=polarised(:,3);
k1=propogation(:,1);k2=propogation(:,2);k3=propogation(:,3);

expression="\bf{field}=\rm(("+num2str(x1)+")x^\Lambda+("+num2str(y1)+")y^\Lambda+("+num2str(z1)+")z^\Lambda"+")"+"e^{(("+num2str(k1)+"x)+("+num2str(k2)+"y)+("+num2str(k3)+"z))}";
input=[polarised; propogation];