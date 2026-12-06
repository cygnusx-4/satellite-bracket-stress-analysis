% PROJE-1: UYDU İTİCİ BAĞLANTI BRAKETİ- 3D KUVVET-MOMENT VE GERİLME ANALİZİ;
% 3D konum ve itki kuvvet vektörleri
% r (m),F(N),M (N.m),x_axis (derece), sigma ve tau (MPa)
r1=[0.25 0.1 0];
r2=[0.25 -0.1 0];
r3=[0.15 0.0 0.12];
F1=[120 15 -10];
F2=[115 -18 -12];
F3=[40 5 85];
F_net=F1+F2+F3;
F_mag=norm(F_net);
M1=cross(r1,F1);
M2=cross(r2,F2);
M3=cross(r3,F3);
M_net=M1+M2+M3;
M_mag=norm(M_net);
x_axis=[1 0 0];
theta_x=acosd(dot(F_net,x_axis)/(F_mag*norm(x_axis)));
sigma_x=85.4;sigma_y=-22.;sigma_z=41.2;
tau_xy=18.5;tau_yz=-9.2;tau_xz=14;
stress_tensor=[sigma_x tau_xy tau_xz;tau_xy sigma_y tau_yz;tau_xz tau_yz sigma_z];
principal_stresses=eig(stress_tensor);
sigma_1=max(principal_stresses); % maksimum asal gerilme
sigma_3=min(principal_stresses); % minimum asal gerilme
tau_max=(sigma_1-sigma_3)/2;
hydrostatic_stress=trace(stress_tensor)/3;
% von-mises eşdeğer gerilmesi[MPa]:
sigma_vm=sqrt(0.5*((principal_stresses(1)-principal_stresses(2))^2+(principal_stresses(2)-principal_stresses(3))^2+(principal_stresses(3)-principal_stresses(1))^2))