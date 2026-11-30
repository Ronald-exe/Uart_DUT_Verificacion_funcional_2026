# Verificación del UART 16550 con UVM

Proyecto de verificación funcional del UART 16550 de OpenCores con Synopsys VCS y UVM 1.2.

**Integrantes:** Ronald Duarte Barrantes y Alexander Sotela Alvarado.

## Informes

| Entrega | Documento |
|---|---|
| **E3: informe final** | [Informe_final_E3.pdf](doc/e3/Informe_final_E3.pdf) ([fuente LaTeX](doc/e3/informe_final_e3.tex)) |
| **E3: reporte de cobertura de URG** | [dashboard.html](doc/e3/cov_report_final/dashboard.html) |
| E2: avance | [avance_E2_uart16550.pdf](doc/e2/avance_E2_uart16550.pdf) |
| E1: plan de verificación | [plan_verificacion_uart16550.pdf](doc/plan/plan_verificacion_uart16550.pdf) ([ODT](doc/plan/plan_verificacion_uart16550.odt)) |
| Especificación del DUT | [UART_spec.pdf](doc/UART_spec.pdf) |

## Archivos clave

| Qué | Dónde |
|---|---|
| Ambiente UVM | [`tb/`](tb/) |
| Casos de la regresión (`.args`) | [`sim/args/`](sim/args/) |
| Makefile (compilar, correr, regresión y cobertura) | [`sim/Makefile`](sim/Makefile) |
| Exclusiones de cobertura | [`sim/exclusiones.el`](sim/exclusiones.el) |
| Curva de la línea base | [`sim/curva_base.sh`](sim/curva_base.sh) |

## Cómo correr

```sh
cd sim
make comp                                   # compilar
make run CASE=base SEED=1                   # una prueba
make regress_all SEEDS=20                   # todos los casos
make regress CASE=base SEEDS=200            # linea base
make cov                                    # fusionar la cobertura con URG (aplica exclusiones.el)
./curva_base.sh                             # curva de cobertura contra semillas
```

Los comandos para reproducir cada BUG del DUT están en la Tabla de BUG del informe final.

Origen del RTL: [uart16550 de OpenCores](https://opencores.org/projects/uart16550), espejo [freecores/uart16550](https://github.com/freecores/uart16550), commit `2b0ad80`. Licencia GNU LGPL (ver el encabezado de cada archivo de `rtl/`). El RTL no se modificó.
