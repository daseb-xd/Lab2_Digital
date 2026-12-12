# Laboratorio 2 — Electrónica Digital I

Laboratorio #2 de la asignatura **Electrónica Digital I** (2026-2).
Diseño y simulación en Verilog de un **sumador completo de 1 bit**, un **sumador de 4 bits** y un **sumador-restador de 4 bits**, usando Icarus Verilog y GTKWave.
Implementación usando displays de 7 segmentos.

Integrantes:
-Daniel Jiménez
-Taizoo Ávila
-Sebastian Poveda

## Video

[![Ver video](https://img.youtube.com/vi/hwWrXF4N0As/hqdefault.jpg)](https://www.youtube.com/watch?v=hwWrXF4N0As)

## Contenido
- [Código Verilog](#código-verilog)
- [Simulación](#simulación)
- [Sumador completo de 1 bit](#sumador-completo-de-1-bit)
  - [Testbench 1 bit](#testbench-1-bit)
  - [GTKWave 1 bit](#gtkwave-1-bit)
- [Sumador de 4 bits](#sumador-de-4-bits)
  - [Testbench 4 bits](#testbench-4-bits)
  - [GTKWave 4 bits](#gtkwave-4-bits)
- [Sumador-restador de 4 bits](#sumador-restador-de-4-bits)
  - [Testbench SumadorRestador](#testbench-sumadorrestador)
  - [GTKWave SumadorRestador](#gtkwave-sumadorrestador)

## Código Verilog
El circuito se divide en 6 módulos:
- Sumador: Sumador completo de 1 bit.
- Sumador_4b: Utiliza 4 módulos Sumador para sumar 4 bits.
- sumador-restador: A partir de un input Sel, utiliza el Sumador_4b y compuertas xor para sumar o restar.
- segin: Codifica los numeros de entrada para que sean visibles en el 7 segmentos.
- segout: Codifica los números de salida para que aparezca la suma o resta de las entradas.
- Sum7seg: Unifica todos los módulos anteriores para que la FPGA reciba 2 números de 4 bits y Sel, opere y muestre los números en los 7 segmentos.

## Simulación

**Herramientas:** Icarus Verilog (`iverilog` / `vvp`) y GTKWave.

1. Compilar el diseño y su testbench con `iverilog` para generar el archivo `.vvp`.
2. Ejecutar con `vvp`: el testbench imprime los resultados en consola y genera el archivo de ondas `.vcd`.
3. Abrir el `.vcd` en GTKWave para ver las formas de onda.

```bash
vvp sumador_sim.vvp
gtkwave sumador_waves.vcd
```

| Circuito | Testbench | Archivo de ondas |
|---|---|---|
| Sumador completo de 1 bit | `sumador1b_tb.v` | `sumador_waves.vcd` |
| Sumador de 4 bits | `sumador4b_tb.v` | `sumador4b_waves.vcd` |
| Sumador-restador de 4 bits | `sumadorrestador_tb.v` | `sumadorrestador_waves.vcd` |

En los tres testbench se aplica una nueva combinación de entradas cada **10 ns**.

---

## Sumador completo de 1 bit

- **Entradas:** `A`, `B`, `Cin`
- **Salidas:** `S` (suma) y `Cout` (acarreo de salida)

### Testbench 1 bit

El testbench recorre las 8 combinaciones posibles de entrada (0 a 80 ns). Los resultados coinciden con la tabla de verdad del sumador completo:

| t (ns) | A | B | Cin | S | Cout |
|:---:|:---:|:---:|:---:|:---:|:---:|
| 0  | 0 | 0 | 0 | 0 | 0 |
| 10 | 0 | 0 | 1 | 1 | 0 |
| 20 | 0 | 1 | 0 | 1 | 0 |
| 30 | 0 | 1 | 1 | 0 | 1 |
| 40 | 1 | 0 | 0 | 1 | 0 |
| 50 | 1 | 0 | 1 | 0 | 1 |
| 60 | 1 | 1 | 0 | 0 | 1 |
| 70 | 1 | 1 | 1 | 1 | 1 |

![Testbench del sumador de 1 bit](img/testbench-1bit.png)

### GTKWave 1 bit

![Formas de onda del sumador de 1 bit en GTKWave](img/gtkwave-1bit.png)

---

## Sumador de 4 bits

- **Entradas:** `A4[3:0]`, `B4[3:0]`, `Cin`
- **Salidas:** `S4[3:0]` y `Cout4`

### Testbench 4 bits

En todos los casos se cumple que `A4 + B4 + Cin = 16·Cout4 + S4`:

| t (ns) | A4 | B4 | Cin | S4 | Cout4 | Comprobación |
|:---:|:---:|:---:|:---:|:---:|:---:|:---|
| 0  | 0 (0000)  | 0 (0000)  | 0 | 0 (0000)  | 0 | 0 + 0 + 0 = 0 |
| 10 | 7 (0111)  | 2 (0010)  | 1 | 10 (1010) | 0 | 7 + 2 + 1 = 10 |
| 20 | 9 (1001)  | 6 (0110)  | 0 | 15 (1111) | 0 | 9 + 6 = 15 |
| 30 | 10 (1010) | 10 (1010) | 0 | 4 (0100)  | 1 | 10 + 10 = 20 = 16 + 4 |
| 40 | 5 (0101)  | 3 (0011)  | 0 | 8 (1000)  | 0 | 5 + 3 = 8 |
| 50 | 15 (1111) | 15 (1111) | 1 | 15 (1111) | 1 | 15 + 15 + 1 = 31 = 16 + 15 |
| 60 | 1 (0001)  | 1 (0001)  | 1 | 3 (0011)  | 0 | 1 + 1 + 1 = 3 |

![Testbench del sumador de 4 bits](img/testbench-4bits.png)

### GTKWave 4 bits

![Formas de onda del sumador de 4 bits en GTKWave](img/gtkwave-4bits.png)

---

## Sumador-restador de 4 bits

- **Entradas:** `A[3:0]`, `B[3:0]`, `sel`
- **Salidas:** `S[3:0]` y `BCout`

La señal `sel` elige la operación:

- `sel = 0` → **suma:** `S = A + B`, y `BCout` es el acarreo de salida.
- `sel = 1` → **resta:** `S = A − B`, calculada como `A` más el complemento a 2 de `B`. `BCout = 1` indica que `A ≥ B`. `BCout = 0` indica que el resultado es negativo; en ese caso `S` vale `A − B + 16` (por ejemplo, 2 − 15 = −13 → S = 3).

### Testbench SumadorRestador

| t (ns) | A | B | sel | Operación | S | BCout |
|:---:|:---:|:---:|:---:|:---:|:---:|:---:|
| 0   | 0 (0000)  | 0 (0000)  | 0 | 0 + 0   | 0 (0000)  | 0 |
| 10  | 2 (0010)  | 15 (1111) | 1 | 2 − 15  | 3 (0011)  | 0 |
| 20  | 10 (1010) | 7 (0111)  | 1 | 10 − 7  | 3 (0011)  | 1 |
| 30  | 7 (0111)  | 12 (1100) | 1 | 7 − 12  | 11 (1011) | 0 |
| 40  | 7 (0111)  | 1 (0001)  | 1 | 7 − 1   | 6 (0110)  | 1 |
| 50  | 1 (0001)  | 1 (0001)  | 1 | 1 − 1   | 0 (0000)  | 1 |
| 60  | 15 (1111) | 15 (1111) | 1 | 15 − 15 | 0 (0000)  | 1 |
| 70  | 10 (1010) | 12 (1100) | 1 | 10 − 12 | 14 (1110) | 0 |
| 80  | 1 (0001)  | 1 (0001)  | 0 | 1 + 1   | 2 (0010)  | 0 |
| 90  | 15 (1111) | 10 (1010) | 0 | 15 + 10 | 9 (1001)  | 1 |
| 100 | 4 (0100)  | 4 (0100)  | 0 | 4 + 4   | 8 (1000)  | 0 |
| 110 | 10 (1010) | 5 (0101)  | 0 | 10 + 5  | 15 (1111) | 0 |

![Testbench del sumador-restador](img/testbench-sumador-restador.png)

### GTKWave SumadorRestador

![Formas de onda del sumador-restador en GTKWave](img/gtkwave-sumador-restador.png)
