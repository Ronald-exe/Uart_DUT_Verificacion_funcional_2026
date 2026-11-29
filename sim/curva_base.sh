#!/bin/bash
# Curva de linea base (enunciado): cobertura contra numero de semillas del caso base
# No simula nada: URG junta solo las primeras N pruebas (base_1 ... base_N) que ya estan en simv.vdb
# Uso, en sim/ despues de la regresion:  ./curva_base.sh
# Resultado: curva_base.txt, una linea por N con SCORE LINE COND TOGGLE FSM BRANCH ASSERT GROUP

# Si existe exclusiones.el se aplica igual que en make cov
EL=""
if [ -f exclusiones.el ]; then EL="-elfile exclusiones.el"; fi

echo "N SCORE LINE COND TOGGLE FSM BRANCH ASSERT GROUP" > curva_base.txt
for n in 1 5 10 20 50 100 200; do
  # 1. lista de pruebas: simv/base_1 ... simv/base_n (simv es el nombre de la base de datos)
  : > curva_tests.txt
  for s in $(seq 1 $n); do echo "simv/base_$s" >> curva_tests.txt; done
  # 2. URG arma un reporte solo con esas pruebas
  urg -full64 -dir simv.vdb -tests curva_tests.txt -report curva_$n $EL -format text > curva_$n.log 2>&1
  # 3. guardamos la linea de numeros, que esta justo debajo de "SCORE LINE ..." en el dashboard
  echo "$n $(grep -m1 -A1 '^SCORE' curva_$n/dashboard.txt | sed -n 2p)" >> curva_base.txt
done
cat curva_base.txt
