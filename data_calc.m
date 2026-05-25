function [wave_num,wavl_med,wavl_fmed,refract_index,rela_perm,velocity]=data_calc(vector,frequency)
% datas are as -
%wave number
%wave length in medium
%wavelength in free medium
%refractive index
%relative permeability
%the input arguments are vectors(from the output of electric function) and frequency
mu_nt=4*pi*1e-7;
light_sp=3*1e8;
pp=vector(2,:);
pr=vector(2,:);
amp_x=abs(pp(1));
amp_y=abs(pp(2));
amp_z=abs(pp(3));
mag_prop=sqrt(sum(pr.^2));
velocity=(2*pi/mag_prop)*frequency;
%datas |>
wave_num=sqrt(amp_x.^2+amp_y.^2+amp_z.^2);
refract_index=light_sp/velocity;
rela_perm=(light_sp/velocity).^2;
wavl_med=velocity/frequency;
wavl_fmed=light_sp/frequency;
end