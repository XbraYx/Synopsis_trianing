# Flujo de diseño digital con Synopsys (CIC-IPN)

Entrenamiento en el Centro de Investigación en Computación (CIC) del IPN: flujo completo de diseño digital, desde RTL en SystemVerilog hasta el ruteo físico, con los PDK abiertos SKY130 y GF180MCU.

## Flujo

| Etapa | Qué se hace | Herramienta |
|---|---|---|
| Diseño RTL | Descripción del circuito en SystemVerilog | |
| Verificación funcional | Simulación con testbenches y depuración de formas de onda | VCS, Verdi |
| Verificación formal | Comprobación matemática de propiedades o de equivalencia | VC Formal, Formality |
| Síntesis | Conversión del RTL a celdas estándar con restricciones de tiempo | Design Compiler / Fusion Compiler |
| Place and route | Floorplan, colocación, árbol de reloj y ruteo | Fusion Compiler / IC Compiler II |

## Proyectos

| Carpeta | PDK | Diseño |
|---|---|---|
| `gf180mcu_cpu` | GF180MCU | CPU multiciclo de diseño propio, con operaciones básicas |
| `gf180mcu_counter` | GF180MCU | Contador |
| `gf180mcu_counter_fc` | GF180MCU | Contador, variante _fc_ |
| `sky130_semaforo` | SKY130 | Controlador de semáforo |
| `sky130_trafic_light` | SKY130 | Controlador de semáforo |
| `sky130_traffic_light_2` | SKY130 | Controlador de semáforo, segunda versión |
| `sky130_prueba` | SKY130 | Prueba inicial |

## CPU multiciclo

Procesador de diseño propio en el que cada instrucción se ejecuta en varios ciclos de reloj, controlado por una máquina de estados.

## Nota

Este repositorio no incluye PDK, librerías ni material con licencia de Synopsys.
