package render

import rl "vendor:raylib"

DrawTutorial :: proc(step : rl.Texture2D) {
  rl.DrawTexture(step, 0, 0, rl.WHITE)
}