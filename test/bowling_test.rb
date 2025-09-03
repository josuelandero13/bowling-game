# frozen_string_literal: true

require 'minitest/autorun'
require_relative '../lib/bowling'

# Ejemplo del problema
frames = [[5,3], [10], [4,6]]
score = Bowling.new.calculate_score(frames)
puts "Puntuación para #{frames}: #{score} puntos"

# Otro ejemplo
frames2 = [[10], [7,2], [8,1]]
score2 = Bowling.new.calculate_score(frames2)
puts "Puntuación para #{frames2}: #{score2} puntos"

# Para ejecutar los tests:
#ruby bowling_test.rb
