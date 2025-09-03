# Calculadora de Puntuación de Bolos

Una implementación en Ruby de una calculadora de puntuación de bolos que sigue las reglas estándar de puntuación de bolos. Este programa calcula la puntuación total de una partida de bolos basándose en los cuadros proporcionados.

## Características

- Calcula puntuaciones para cuadros regulares, spares y strikes
- Gestiona puntos de bonificación por spares y strikes
- Diseño orientado a objetos simple y limpio
- Incluye casos de prueba para verificación

## Requisitos

- Ruby 2.7 o superior
- Minitest (incluido en la biblioteca estándar de Ruby)

## Instalación

1. Clona este repositorio:
```bash
git clone <repository-url>
cd bowling
```

2. Asegúrate de tener Ruby instalado en tu sistema:
```bash
ruby --version
```

## Uso

El programa incluye un archivo de prueba con partidas de ejemplo. Para ejecutar las pruebas:

```bash
ruby test/bowling_test.rb
```

### Ejemplo de uso en el código

```ruby
require_relative 'lib/bowling'

# Ejemplo 1: Partida regular con strike y spare
frames1 = [[5, 3], [10], [4, 6]]
score1 = Bowling.new.calculate_score(frames1)
puts "Puntuación de #{frames1}: #{score1} puntos"

# Ejemplo 2: Partida con strike
frames2 = [[10], [7, 2], [8, 1]]
score2 = Bowling.new.calculate_score(frames2)
puts "Puntuación de #{frames2}: #{score2} puntos"
```

### Formato de entrada

El método `calculate_score` acepta una matriz de Marcos, donde cada marco es una matriz de enteros que representa el número de bolos derribados en cada tirada.

- Marco regular: `[3, 4]` (3 bolos en la primera tirada, 4 en la segunda)
- Spare: `[5, 5]` (5 + 5 = 10 bolos en total)
- Strike: `[10]` (10 bolos en la primera tirada)

## Estructura del proyecto

- `lib/bowling.rb`: Clase principal que calcula la puntuación de los bolos
- `lib/bowling_points_bonus.rb`: Gestiona el cálculo de puntos de bonificación para spares y strikes
- `test/bowling_test.rb`: Casos de prueba y ejemplos de uso

## Ejecución de pruebas

El archivo de prueba incluye juegos de ejemplo que muestran cómo usar la calculadora. Ejecute las pruebas con:

```bash
ruby test/bowling_test.rb
```

## Contribuciones

No dude en enviarnos sus problemas y solicitudes de mejora.

## Licencia

Este proyecto es de código abierto y está disponible bajo la [Licencia MIT](LICENCIA).