function [field_vector]=magnetic_field(vector,resist)
polarised=vector(1,:);
propogation=vector(2,:);
mag=sqrt(sum(propogation.^2));
field=cross(propogation,polarised)./(resist*mag);
field_vector=[field;propogation];%final vector
