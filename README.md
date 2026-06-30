<div align="center">
  <h1>Evaluador de Expresiones Matemáticas en Prolog</h1>
  <p><strong>Materia:</strong> Programación Lógica y Funcional (I-2026)</p>
  <p><strong>Docente:</strong> Ing. Gino Barroso Viruez</p>
</div>

---

Este proyecto es una implementación completa de un evaluador de expresiones matemáticas en infijo desarrollado en Prolog. El sistema procesa cadenas de caracteres correspondientes a operaciones aritméticas, las tokeniza, realiza una validación sintáctica estricta mediante una máquina de estados finitos, las traduce a notación posfija (RPN) utilizando el algoritmo de Shunting-Yard, y finalmente las evalúa de forma segura.

Desarrollado para la materia de Programación Lógica y Funcional (Semestre I-2026) con el Ing. Gino Barroso Viruez.

---

## Arquitectura y Flujo de Procesamiento

El evaluador está diseñado de forma modular, dividiendo el análisis y la ejecución en etapas bien definidas. A continuación se ilustra el flujo de procesamiento de una expresión a través de sus componentes:

<div align="center">
  <img src="pipeline.svg" alt="Arquitectura y Flujo del Evaluador" width="100%">
</div>

---

## Estructura del Código

El proyecto está compuesto por los siguientes archivos en Prolog:

<table>
  <thead>
    <tr>
      <th align="left">Archivo</th>
      <th align="left">Rol en el Proyecto</th>
      <th align="center">Enlace</th>
    </tr>
  </thead>
  <tbody>
    <tr>
      <td><strong>main.pl</strong></td>
      <td>Coordinador principal. Gestiona la carga de módulos, inicia el bucle REPL y captura excepciones globales.</td>
      <td align="center"><a href="main.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>tokenizer.pl</strong></td>
      <td>Convierte la cadena de entrada en una lista de tokens representados por números, operadores y paréntesis.</td>
      <td align="center"><a href="tokenizer.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>validator.pl</strong></td>
      <td>Máquina de estados finitos que valida la estructura sintáctica de la expresión y el balanceo de paréntesis.</td>
      <td align="center"><a href="validator.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>postfix.pl</strong></td>
      <td>Algoritmo Shunting-Yard para convertir la lista de infijo a postfijo.</td>
      <td align="center"><a href="postfix.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>evaluator.pl</strong></td>
      <td>Evaluador postfijo basado en una pila de operaciones aritméticas elementales.</td>
      <td align="center"><a href="evaluator.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>operators.pl</strong></td>
      <td>Definición de operadores aritméticos permitidos y sus prioridades respectivas.</td>
      <td align="center"><a href="operators.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>utils.pl</strong></td>
      <td>Funciones utilitarias de formateo, incluyendo la simplificación de decimales innecesarios.</td>
      <td align="center"><a href="utils.pl">Ver archivo</a></td>
    </tr>
    <tr>
      <td><strong>test.pl</strong></td>
      <td>Suite completa de pruebas unitarias automatizadas con casos válidos e inválidos.</td>
      <td align="center"><a href="test.pl">Ver archivo</a></td>
    </tr>
  </tbody>
</table>

---

## Cómo Ejecutar el Proyecto

### 1. Requisitos
Asegúrese de tener instalado SWI-Prolog. Puede verificar la instalación con el siguiente comando en la terminal:
```bash
swipl --version
```

### 2. Cargar el Proyecto
Para iniciar el entorno cargando el archivo principal, ejecute:
```bash
swipl main.pl
```
Al cargarse por primera vez, se ejecutarán automáticamente las pruebas definidas en el archivo de test para certificar la integridad del sistema.

### 3. Iniciar el Evaluador Interactivo (REPL)
Una vez en el prompt de Prolog, inicie el intérprete interactivo escribiendo:
```prolog
?- main.
```

Ejemplo de consola interactiva:
```text
================================================
   Evaluador de Expresiones Matematicas en Prolog
================================================
Instrucciones: Ingrese una expresion matematica sin espacios
o con espacios. Ejemplo: (27+15)*127-84/3
Para salir, presione Enter sin escribir nada.
------------------------------------------------
Expresion > (27+15)*127-84/3
Resultado: 5306

Expresion > 10 / 4
Resultado: 2.5

Expresion > 1 + * 2
Error sintactico: Se esperaba un numero o "(" despues del operador, pero se encontro "*".

Expresion > exit
Gracias por usar el evaluador! Programa terminado.
```

---

## Explicación Detallada del Proceso con (10+2)*3

A continuación se describe la transformación y análisis interno para la expresión "(10+2)*3":

<details>
<summary><b>Paso 1: Tokenización (tokenizer.pl)</b></summary>

El predicado de tokenización divide la cadena en componentes individuales de forma recursiva:
```prolog
?- toQueue("(10+2)*3", Q).
Q = ["(", "10", "+", "2", ")", "*", "3"].
```
</details>

<details>
<summary><b>Paso 2: Validación Sintáctica (validator.pl)</b></summary>

El validador recorre los tokens y evalúa transiciones de estados:
*   Estado inicial: start (Paréntesis: 0)
*   Lee "(" -> Estado: open_p (Paréntesis: 1)
*   Lee "10" -> Estado: num (Paréntesis: 1)
*   Lee "+" -> Estado: op (Paréntesis: 1)
*   Lee "2" -> Estado: num (Paréntesis: 1)
*   Lee ")" -> Estado: close_p (Paréntesis: 0)
*   Lee "*" -> Estado: op (Paréntesis: 0)
*   Lee "3" -> Estado: num (Paréntesis: 0)
*   Fin de la cadena: Estado final "num" con 0 paréntesis abiertos. Entrada aprobada.
</details>

<details>
<summary><b>Paso 3: Algoritmo Shunting-Yard (postfix.pl)</b></summary>

Reorganiza los elementos a notación posfija respetando la prioridad y los paréntesis:
```prolog
?- toPostfix(["(", "10", "+", "2", ")", "*", "3"], Post).
Post = ["10", "2", "+", "3", "*"].
```
</details>

<details>
<summary><b>Paso 4: Evaluación Posfija (evaluator.pl)</b></summary>

Usa una pila interna para procesar los tokens posfijos de izquierda a derecha:
1.  Lee "10" -> Pila: [10]
2.  Lee "2" -> Pila: [2, 10]
3.  Lee "+" -> Suma 10 + 2 = 12 -> Pila: [12]
4.  Lee "3" -> Pila: [3, 12]
5.  Lee "*" -> Multiplica 12 * 3 = 36 -> Pila: [36]
6.  Fin de tokens -> Devuelve 36.
</details>

---

## Robustez y Control de Excepciones

El archivo principal implementa un manejador global de excepciones que captura errores de formato y de cómputo:
*   **División por cero:** `10/0` -> Muestra error controlado sin colapsar el entorno.
*   **Paréntesis no balanceados:** `(5+3` -> Informa del desbalance de paréntesis.
*   **Operador sin operandos suficientes:** `+` -> Informa de expresión incompleta.
*   **Operadores consecutivos:** `5++3` -> Informa de error de sintaxis detallando el operador inválido.
*   **Caracteres no permitidos:** `3a + 5` -> Indica qué caracter específico produjo el error en la tokenización.

---

## Pruebas Unitarias Automatizadas (test.pl)

Para verificar el correcto funcionamiento del sistema completo, ejecute:
```prolog
?- test.
```
Salida en consola:
```text
------------------------------------------------
Corriendo pruebas de evaluacion (casos validos):
  [OK] "(27+15)*127-84/3" -> 5306
  [OK] "57*85-40" -> 4805
  [OK] "10/4" -> 2.5
  [OK] "(100)" -> 100
  [OK] "1+2*3" -> 7
  [OK] "(1+2)*3" -> 9
  [OK] "100-50-20" -> 30
  [OK] "100/(20/2)" -> 10
------------------------------------------------
Corriendo pruebas de validacion de errores (casos invalidos):
  [OK] "35*87+" -> Lanzo error esperado: incomplete_expression
  [OK] "2++3" -> Lanzo error esperado: syntax_error
  [OK] "(2+3" -> Lanzo error esperado: mismatched_parentheses
  [OK] "2 3" -> Lanzo error esperado: syntax_error
  [OK] "10/0" -> Lanzo error esperado: division_by_zero
  [OK] "2a+3" -> Lanzo error esperado: invalid_character
  [OK] "()" -> Lanzo error esperado: syntax_error
  [OK] "(2+)3" -> Lanzo error esperado: syntax_error
------------------------------------------------
Pruebas terminadas.
```
