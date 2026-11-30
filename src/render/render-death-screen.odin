package render

import "../state"

import rl "vendor:raylib"

DrawDeathScreen :: proc() {
  t : cstring = "Cargo Undeliverable"
  fSize : i32 = 60
  rl.DrawText(t, 640 - rl.MeasureText(t, fSize) / 2, 200, fSize, rl.RED)
  
  t = "You Died"
  fSize = 50
  rl.DrawText(t, 640 - rl.MeasureText(t, fSize) / 2, 300, fSize, rl.RED)

  rl.DrawTexturePro(state.playerDead, rl.Rectangle{0, 0, 52, 28}, rl.Rectangle{500, 430, 312, 168}, rl.Vector2{0, 0}, 0, rl.GRAY)

}