# frozen_string_literal: true

require_relative '../lib/bowling_points_bonus'

# Clase que contiene los puntos de lanzamiento.
class Bowling
  def initialize
    @bowling_points = BowlingPointsBonus.new
  end

  def calculate_score(frames)
    score = 0
    frame_index = 0

    10.times do
      if strike?(frames, frame_index)
        score += 10 + @bowling_points.strike_bonus(frames, frame_index)
        frame_index += 1
      elsif spare?(frames, frame_index)
        score += 10 + @bowling_points.spare_bonus(frames, frame_index)
        frame_index += 1
      else
        score += regular_frame_score(frames, frame_index)
        frame_index += 1
      end
    end

    score
  end

  private

  def strike?(frames, index)
    frames[index] && frames[index][0] == 10
  end

  def spare?(frames, index)
    frames[index] && frames[index].size == 2 && frames[index][0] + frames[index][1] == 10
  end

  def regular_frame_score(frames, index)
    return 0 unless frames[index]

    frames[index].sum
  end
end

