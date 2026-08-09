# modulacion-AM-MATLAB
# Sistema de Modulación en Amplitud (AM) utilizando MATLAB

## Descripción del proyecto

Este proyecto consiste en la implementación y análisis de un sistema de
modulación en amplitud (AM) utilizando MATLAB.

El objetivo es observar el comportamiento de una señal modulada y analizar
cómo diferentes condiciones de comunicación, como el ruido, la atenuación
y la distorsión, afectan la señal transmitida.

## Objetivo

Implementar un sistema de modulación AM en MATLAB y analizar la señal
obtenida tanto en el dominio del tiempo como en el dominio de la frecuencia.

También se estudia el comportamiento de la señal bajo diferentes condiciones
de transmisión.

## Parámetros utilizados

- Frecuencia de muestreo: 100 kHz
- Frecuencia de la señal de información: 1 kHz
- Frecuencia de la portadora: 10 kHz
- Amplitud de la señal de información: 1
- Amplitud de la portadora: 1
- Tiempo de simulación: 0.01 segundos

## Simulación realizada

El programa desarrollado en MATLAB realiza las siguientes operaciones:

1. Generación de una señal de información.
2. Generación de una señal portadora.
3. Implementación de la modulación en amplitud (AM).
4. Representación de la señal modulada en el dominio del tiempo.
5. Análisis de la señal en el dominio de la frecuencia utilizando FFT.
6. Incorporación de ruido a la señal AM.
7. Simulación de atenuación.
8. Simulación de distorsión no lineal.

## Resultados

La simulación permitió observar las diferencias entre una señal AM ideal
y una señal afectada por diferentes condiciones de transmisión.

En el análisis de frecuencia se identificó la portadora en 10 kHz y las
bandas laterales aproximadamente en 9 kHz y 11 kHz.

Al agregar ruido se observaron fluctuaciones aleatorias en la señal.

Al aplicar un factor de atenuación de 0.5, la amplitud de la señal se redujo
aproximadamente a la mitad.

Finalmente, la distorsión no lineal produjo modificaciones en la forma y
amplitud de la señal.

## Archivos del proyecto

- `modulacion_AM.m`: código principal desarrollado en MATLAB.
- `README.md`: descripción y documentación del proyecto.

## Software utilizado

- MATLAB / MATLAB Online
- MATLAB Drive
- GitHub

## Conclusión

El desarrollo de esta simulación permitió comprender de manera práctica
el funcionamiento de la modulación en amplitud. MATLAB facilitó la
generación, visualización y análisis de las señales.

Los resultados muestran que el ruido, la atenuación y la distorsión
afectan de diferentes maneras la calidad de una señal transmitida, lo
que permite comprender la importancia de analizar estas condiciones
en los sistemas de comunicación.
