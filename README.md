# 🛗 Ascensor-FPGA  

Diseño e implementación digital en FPGA de un sistema de control para un ascensor de 4 plantas, con gestión de llamadas, señalización mediante LEDs y visualización de planta en pantalla OLED.

---

## 📋 Lógica de Funcionamiento

1. **Selección de destino:** El usuario indica el piso al que desea ir mediante los interruptores (*switches*).
2. **Desplazamiento exclusivo:** El ascensor se dirige al piso solicitado. Mientras está en movimiento, **se ignoran las nuevas pulsaciones** hasta finalizar el trayecto actual.
3. **Llegada y espera:** Al alcanzar la planta de destino, el motor se detiene y se abren las puertas, permaneciendo abiertas hasta que se reciba una nueva llamada.
4. **Inicialización (`RESET`):** Al encender la placa o pulsar el botón de reinicio, el sistema vuelve a su estado inicial definido.

---

## 🛠️ Componentes Hardware

* **4 Switches:** Selección de planta (`Piso 0` a `Piso 3`).
* **Pantalla OLED:** Muestra en tiempo real el piso actual en el que se encuentra el ascensor.
* **2 LEDs (Motor):** Indican el estado de desplazamiento (`parado`, `subiendo` o `bajando`).
* **1 LED (Puerta):** Indica si la puerta está `abierta` o `cerrada`.
* **Botón de RESET:** Establece el estado inicial del sistema al arrancar la FPGA.
* **Salida de audio *(opcional)*:** Reproducción de música ambiental de ascensor.

### Resumen de indicadores LED

| Señal | Estado | Descripción |
| :--- | :--- | :--- |
| **LEDs Motor (2 bits)** | `00` | Motor parado |
| **LEDs Motor (2 bits)** | `01` / `10` | Subiendo / Bajando |
| **LED Puerta (1 bit)** | `1` / `0` | Puerta abierta / Puerta cerrada |

---

## ⚙️ Estados de la FSM

El sistema se organiza mediante una Máquina de Estados Finitos (FSM) combinada con un control macro de operación:

* **FSM Macro (Estado general):**
  * `PARADO`: Ascensor detenido en planta a la espera de una nueva orden.
  * `FUNCIONANDO`: Ascensor ejecutando un desplazamiento hacia el piso seleccionado.

* **Estados de Planta:**
  * `0` — **Piso 0** (Estado inicial tras `RESET`)
  * `1` — **Piso 1**
  * `2` — **Piso 2**
  * `3` — **Piso 3**

---

## 🚀 Funcionalidades Adicionales

- [ ] Efectos visuales y sonoros al subir/bajar y al abrir/cerrar puertas (secuencias de LEDs).
- [ ] Musiquita cliché de ascensor durante el trayecto.
- [ ] Campana accionada por un motor (o actuador similar) al llegar a cada planta.
