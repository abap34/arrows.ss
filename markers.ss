import std:graphics using { LineCap, LineJoin }
import "./style" using { StrokeStyle }

;; Every line cap fits inside a circle of diameter sqrt(2) times the line width.
const max_cap_width_ratio: Number = 1.4142135623730951

fn marker(style: StrokeStyle, size: Number, enabled: Bool) -> Marker?
  if not enabled
    return none
  end
  let result = Marker {
    path = style.head.geometry
    width = size * max(0.1, style.head.aspect)
    height = size
    fill = solid_fill(style.color)
    stroke = Stroke { color = style.color, width = style.width * max_cap_width_ratio, cap = LineCap.round, join = LineJoin.round }
  }
  if style.head.outline
    return result with { fill = no_fill() }
  end
  return result
end
