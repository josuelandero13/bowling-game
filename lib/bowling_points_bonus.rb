class BowlingPointsBonus
  def strike_bonus(frames, index)
    bonus = 0

    # Primer bono (siguiente tirada)
    if frames[index + 1]
      bonus += frames[index + 1][0]

      # Segundo bono
      if frames[index + 1].size == 1 # Si el siguiente frame es un strike
        bonus += frames[index + 2][0] if frames[index + 2]
      else
        bonus += frames[index + 1][1] if frames[index + 1].size > 1
      end
    end

    bonus
  end

  def spare_bonus(frames, index)
    frames[index + 1] ? frames[index + 1][0] : 0
  end
end
