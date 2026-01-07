clc;clear;
v=0;s1=0;s2=0;s3=0;s4=0;s5=0;s6=0;
rho=2;z=3;phi=pi/9;
no_ofrhosteps=100;
no_ofphisteps=100;
no_ofzsteps=100;
drho=(4-2)/no_ofrhosteps;
dphi=(pi/3-pi/18)/no_ofphisteps;
dz=(5-3)/no_ofzsteps;
for k=1:no_ofzsteps
    for j=1:no_ofphisteps
        for i=1:no_ofrhosteps
            v=v+rho*drho*dphi*dz;
        end
        rho=rho+drho;
    end
    rho=2;
end
%for surface
rho1=2;rho2=4;
for k=1:no_ofphisteps
    for j=1:no_ofzsteps
        s1=s1+rho1*dz*dphi;
         s2=s2+rho2*dz*dphi;
    end
end
rho=2;
for k=1:no_ofphisteps
    for j=1:no_ofrhosteps
        s3=s3+rho*drho*dphi;
    end
    rho=rho+drho;
end
s4=s3;
for i=1:no_ofzsteps
    for j=1:no_ofrhosteps
        s5=s5+drho*dz;
    end
end
s6=s5;
s=s1+s2+s3+s4+s5+s6;
