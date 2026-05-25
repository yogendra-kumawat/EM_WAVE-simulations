clc
clear
[polari]=input("enter polarization vector and propogation vector\ninput type=[a,b,c],[x,y,z]\n please press enter for next input\n");
[propo]=input("");
[Title,vectors]=namer(polari,propo);
frequency=input("\nenter the frequency\n");
[wave_num,wavl_med,wavl_fmed,refract_index,rela_perm,velocity]=data_calc(vectors,frequency);%all required data of assignment
[prop,wave,smart_v]=polarizer(vectors,frequency);%it will draw the electric filed as vectors =comp. of elec_f.
field_vector=magnetic_field(vectors,refract_index);
field_vector_scaled=field_vector*refract_index;
[~,magnetic_wave,~]=polarizer(field_vector_scaled,frequency);%it will draw the magnetic field,scaled to 10^8
[magnetic_title,~]=namer(field_vector(1,:),propo);%for the title of magnetic field
pol_typ=typo(vectors);
subplot(2,2,2)%plot for the data
text(0.1, 0.5, ['wave number: ',num2str(wave_num), newline, 'wavelength in medium: ',num2str(wavl_med),newline...
  'wavelength in free medium: ',num2str(wavl_fmed),newline,'refractive index: ',num2str(refract_index),newline...
  'relative permittivity: ',num2str(rela_perm),newline,'velocity in medium: ' ,num2str(velocity)], 'FontSize', 12);
title("PARAMETERS");
 
 subplot(2,2,1)%plot for the feel of polarizer
 plot3(smart_v(:,1),smart_v(:,2),smart_v(:,3))
title(pol_typ);
grid on
xlabel("x")
ylabel("y")
zlabel("z")
hold on

while(1)
    
for i =1:(length(prop))
   
    subplot(2,2,3)%plot for the electric pield propogating
    plot3( [prop(i,1),wave(i,1)],[prop(i,2),wave(i,2)],[prop(i,3),wave(i,3)]);
    title("\bfElectric",Title);
    grid on
xlabel("x")
ylabel("y")
zlabel("z")
    hold on

    subplot(2,2,4)%plot for the magnetic field propogating
    plot3( [prop(i,1),magnetic_wave(i,1)],[prop(i,2),magnetic_wave(i,2)],[prop(i,3),magnetic_wave(i,3)]);
    title("\bfmagnetic",magnetic_title);
    grid on
xlabel("x")
ylabel("y")
zlabel("z")
hold on
    
    pause(1e-4)


end
hold off
 subplot(2,2,3)
 hold off
end
