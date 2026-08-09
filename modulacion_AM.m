clc;
clear;
close all;

%% 1. Parámetros de la simulación

fs = 100000;        % Frecuencia de muestreo
t = 0:1/fs:0.01;   % Vector de tiempo

fm = 1000;          % Frecuencia del mensaje
fc = 10000;         % Frecuencia de la portadora

Am = 1;             % Amplitud del mensaje
Ac = 1;             % Amplitud de la portadora

%% 2. Señal de información

m = Am*cos(2*pi*fm*t);

figure;
plot(t,m);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal de información');

%% 3. Señal portadora

c = Ac*cos(2*pi*fc*t);

figure;
plot(t,c);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal portadora');

%% 4. Modulación AM

s = (Ac + m).*cos(2*pi*fc*t);

figure;
plot(t,s);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal modulada AM');

%% 5. Espectro de frecuencia

N = length(s);

S = fft(s);

f = (-N/2:N/2-1)*(fs/N);

S_shift = fftshift(abs(S))/N;

figure;
plot(f,S_shift);
grid on;
xlabel('Frecuencia (Hz)');
ylabel('Amplitud');
title('Espectro de frecuencia de la señal AM');
xlim([-20000 20000]);
%% 6. Agregar ruido a la señal AM

ruido = 0.3 * randn(size(s));

s_ruido = s + ruido;

%% 7. Graficar señal AM con ruido

figure;
plot(t, s_ruido);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal AM con ruido');
%% 8. Atenuación de la señal AM

factor_atenuacion = 0.5;

s_atenuada = factor_atenuacion * s;

%% 9. Graficar señal AM atenuada

figure;
plot(t, s_atenuada);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal AM con atenuación');
%% 10. Distorsión de la señal AM

nivel_distorsion = 0.15;

s_distorsionada = s + nivel_distorsion*(s.^3);

%% 11. Graficar señal AM distorsionada

figure;
plot(t, s_distorsionada);
grid on;
xlabel('Tiempo (s)');
ylabel('Amplitud');
title('Señal AM con distorsión');