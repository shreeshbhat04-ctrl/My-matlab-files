clc;clear;
msglen=10;
chips=8;snr=5;
msgbit=randi([0 1],1,msglen);
pnseq=randi([0 1],1,msglen*chips);
pnseqbipo=2*pnseq-1;
msgbitbipo=2*msgbit-1;
msgups=repelem(msgbitbipo,chips);
spread1=msgups.*pnseqbipo;
rxsig=awgn(spread1,snr,"measured");
despread=rxsig.*pnseqbipo;
recbit=[];
for i=1:chips:length(despread)
    chipblock=despread(i:i+chips-1);
    recbit=[recbit chipblock];
end
recmsg=(sum(reshape(despread,chips,[]))>0);
[bits_err,ber]=biterr(msgbit,recmsg);
t=1:length(spread1);
figure
subplot(3,1,1);
stairs(1:msglen,msgbit,'LineWidth',2);
title('original msg bit');
ylim([-0.5 1.5]);grid on;
subplot(3,1,2);
plot(t,spread1,'LineWidth',2);
grid on;
subplot(3,1,3);
plot(t,rxsig,'LineWidth',2);
grid on;