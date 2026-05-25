function [propo,wave,wow]=polarizer(vector,frequency)
polarised=vector(1,:);
pr=vector(2,:);
amp_x=abs(polarised(1));
amp_y=abs(polarised(2));
amp_z=abs(polarised(3));

phase_x=angle(polarised(1));
phase_y=angle(polarised(2));
phase_z=angle(polarised(3));
mag_prop=sqrt(sum(pr.^2));
dur=3*2*pi/mag_prop;%10 lambda
duration=0:dur/300:dur;%some pieces of 1 lambda
speed=(2*pi/mag_prop)*frequency;
time=duration/speed;
x=pr(1).*duration;
y=pr(2).*duration;
z=pr(3).*duration;
x_wave=x+amp_x.*sin(2*pi*frequency*time+phase_x-pr(1).*duration);
y_wave=y+amp_y.*sin(2*pi*frequency*time+phase_y-pr(2).*duration);
z_wave=z+amp_z.*sin(2*pi*frequency*time+phase_z-pr(2).*duration);% all instrances at t =0;
propo=[x;y;z]';
l=amp_x.*sin(2*pi*frequency*time+phase_x-pr(1).*duration);
m=amp_y.*sin(2*pi*frequency*time+phase_y-pr(2).*duration);
n=amp_z.*sin(2*pi*frequency*time+phase_z-pr(2).*duration);% all instrances at t =0;

wow=[l;m;n]';
wave=[x_wave;y_wave;z_wave]';
