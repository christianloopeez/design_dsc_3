#include <stdio.h>
#include <math.h>
#include "platform.h"
#include "xil_printf.h"
#include "xil_io.h"
#include "xparameters.h"
#include "sleep.h"
#include "xtime_l.h"

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

// =========================================================
// TU MAPA DE MEMORIA REAL E INTOCABLE
// =========================================================
#define DAC_BASE_ADDR   XPAR_AXI_DAC_CONTROLLER_0_S00_AXI_BASEADDR
#define DAC_REG_CTRL    0x00
#define DAC_REG_DATA    0x04
#define DAC_REG_ADDR    0x08

#define ADC_BASE_ADDR   XPAR_AXI_ADC_CONTROLLER_0_S00_AXI_BASEADDR
#define ADC_REG_CTRL    0x00
#define ADC_REG_RAW     0x08

#define DSP_BASE_ADDR   XPAR_AXI_DSP_FILTERS_0_S00_AXI_BASEADDR
#define DSP_REG_MAV     0x00
#define DSP_REG_FIR     0x04
#define DSP_REG_FREQ    0x08

#define MUESTRAS 500
u32 buffer_raw[MUESTRAS];
u32 buffer_mav[MUESTRAS];
u32 buffer_fir[MUESTRAS];

// =========================================================
// FUNCIONES DE GENERACIÓN DE ONDA (CENTRADAS EN 2048)
// =========================================================
void cargar_diente_sierra(int amp, int freq) {
    xil_printf("Cargando Sierra en RAM...\r\n");
    int offset = 2048;
    int half_amp = amp / 2;
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 1);
    for(int i = 0; i < 16384; i++) {
        int fase = (i * freq * 10) % 4096;
        int val = (offset - half_amp) + (fase * amp / 4095);
        if(val < 0) val = 0; if(val > 4095) val = 4095;
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_DATA, val);
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_ADDR, i);
    }
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 0);
}

void cargar_cuadrada(int amp, int freq) {
    xil_printf("Cargando Cuadrada en RAM...\r\n");
    int offset = 2048;
    int half_amp = amp / 2;
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 1);
    int periodo_muestras = 16384 / (freq * 40);
    if (periodo_muestras < 2) periodo_muestras = 2;

    for(int i = 0; i < 16384; i++) {
        int val = ((i % periodo_muestras) < (periodo_muestras / 2)) ? (offset + half_amp) : (offset - half_amp);
        if(val < 0) val = 0; if(val > 4095) val = 4095;
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_DATA, val);
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_ADDR, i);
    }
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 0);
}

void cargar_senoidal(int amp, int freq) {
    xil_printf("Cargando Senoidal en RAM...\r\n");
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 1);
    int offset = 2048;
    int amplitud_max = (amp > 4095) ? 2047 : amp / 2;

    for(int i = 0; i < 16384; i++) {
        double angulo = (2.0 * M_PI * (double)i * (double)(freq * 20)) / 16384.0;
        int val = offset + (int)(amplitud_max * sin(angulo));
        if(val < 0) val = 0; if(val > 4095) val = 4095;
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_DATA, (u32)val);
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_ADDR, i);
    }
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 0);
}

void cargar_triangular(int amp, int freq) {
    xil_printf("Cargando Triangular en RAM...\r\n");
    int offset = 2048;
    int half_amp = amp / 2;
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 1);
    freq = freq * 80;
    for(int i = 0; i < 16384; i++) {
        int fase = (i * freq) % 16384;
        int val_raw = (fase < 8192) ? (fase * amp / 8191) : ((16384 - fase) * amp / 8191);
        int val = (offset - half_amp) + val_raw;
        if(val < 0) val = 0; if(val > 4095) val = 4095;
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_DATA, val);
        Xil_Out32(DAC_BASE_ADDR + DAC_REG_ADDR, i);
    }
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 0);
}

// =========================================================
// PROGRAMA PRINCIPAL
// =========================================================
int main() {
    init_platform();
    int tipo = 0, amplitud = 0, frecuencia = 1;

    u32 periodo_raw;
    XTime tStart, tEnd;
    double tiempo_total_seg;
    double fs_real_hz;
    double freq_onda_hz;

    // 1. MENU
    xil_printf("\n\r==========================================\n\r");
    xil_printf("1. Selecciona tipo (1:Sierra, 2:Cuadrada, 3:Seno, 4:Triang): ");
    scanf("%d", &tipo); xil_printf("%d\n\r", tipo);

    xil_printf("2. Introduce Amplitud (0-4095): ");
    scanf("%d", &amplitud); xil_printf("%d\n\r", amplitud);

    xil_printf("3. Introduce Frecuencia (Multiplicador 1-100): ");
    scanf("%d", &frecuencia); xil_printf("%d\n\r", frecuencia);

    switch(tipo) {
        case 1: cargar_diente_sierra(amplitud, frecuencia); break;
        case 2: cargar_cuadrada(amplitud, frecuencia);      break;
        case 3: cargar_senoidal(amplitud, frecuencia);      break;
        case 4: cargar_triangular(amplitud, frecuencia);    break;
        default: cargar_diente_sierra(amplitud, frecuencia); break;
    }

    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 2);
    usleep(10);
    Xil_Out32(DAC_BASE_ADDR + DAC_REG_CTRL, 0);

    // 2. CAPTURA
    while(1) {

        XTime_GetTime(&tStart);

        for(int i=0; i<MUESTRAS; i++) {
            // El valor 3 (Start=1, FirOffset=1) y el valor 2 (Start=0, FirOffset=1)
            Xil_Out32(ADC_BASE_ADDR + ADC_REG_CTRL, 3);
            Xil_Out32(ADC_BASE_ADDR + ADC_REG_CTRL, 2);
            usleep(40);

            buffer_raw[i] = Xil_In32(ADC_BASE_ADDR + ADC_REG_RAW) & 0xFFF;
            buffer_mav[i] = Xil_In32(DSP_BASE_ADDR + DSP_REG_MAV) & 0xFFF;
            buffer_fir[i] = Xil_In32(DSP_BASE_ADDR + DSP_REG_FIR) & 0xFFF;
        }

        XTime_GetTime(&tEnd);

        // MATEMÁTICAS
        tiempo_total_seg = (double)(tEnd - tStart) / (double)COUNTS_PER_SECOND;
        fs_real_hz = (double)MUESTRAS / tiempo_total_seg;

        periodo_raw = Xil_In32(DSP_BASE_ADDR + DSP_REG_FREQ);

        if (periodo_raw > 0) {
            freq_onda_hz = fs_real_hz / (double)periodo_raw;
        } else {
            freq_onda_hz = 0.0;
        }

        // CALCULO DEL MAV
        u32 suma_mav = 0;
        for(int i=0; i<MUESTRAS; i++) {
            suma_mav += buffer_mav[i];
        }
        u32 promedio_mav = suma_mav / MUESTRAS;

        // VOLCADO DE DATOS
        xil_printf("RAW\tREF\tFIR\n\r");
        for(int i=0; i<MUESTRAS; i++) {
            xil_printf("%lu\t%lu\t%lu\n\r", buffer_raw[i], buffer_mav[i], buffer_fir[i]);
        }

        xil_printf("--- FIN DATOS ---\n\r");
        printf(">> Fs: %d Hz | Freq Senal: %d Hz\n\r", (int)fs_real_hz, (int)freq_onda_hz);
        printf(">> Valor Medio MAV: %d\n\r", (int)promedio_mav);

        sleep(2);
    }

    cleanup_platform();
    return 0;
}
