function [type]=typo(vector)
polarised=vector(1,:);
k=vector(2,:);
v=k+[4,2.3,0.2];%so that never in the direction of the propogastion
a=cross(k,v);
b=cross(k,a);
pa_d=sum(polarised.*a);%data of pa
pb_d=sum(polarised.*b);%data of pb
pa_m=abs(pa_d);
pb_m=abs(pb_d);
pa_an=angle(pa_d);
pb_an=angle(pb_d);
ang_d=abs(pa_an-pb_an);
cc=ang_d/(round(ang_d/(pi/2)));
if (abs(pa_m-pb_m)<1e-6)
    if(abs(cc-pi/2)<1e-6)
        type="circular";
        return;
    end
else

if(ang_d <1e-6|| abs(ang_d-pi)<1e-6)
    type="linear";
    return;
else
    type="ellipse";
    return;
end
end
end
