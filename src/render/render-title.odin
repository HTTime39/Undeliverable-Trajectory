package render

import "../state"

import rl "vendor:raylib"

WINDOW_WIDTH :: 1280
WINDOW_HEIGHT :: 720\

TITLE_SIZE :: 64
TITLE_MENU_SIZE :: 48
TITLE_MENU_SPACING :: 70 // Vertical offsets

TITLE_MENU:[]cstring = {"Play", "Tutorial", "Exit"}

DrawTitle :: proc(menuSelected: int) {
  rl.DrawTexturePro(state.encounterBackgrounds, rl.Rectangle{f32(128*5), 0, 128, 72}, rl.Rectangle{0, 0, 1280, 720}, rl.Vector2{0,0}, 0.0, rl.WHITE)
  rl.DrawTexturePro(state.playerSprite, rl.Rectangle{0, 0, 28, 52}, rl.Rectangle{950, 430, 168, 312}, rl.Vector2{0, 0}, 0, rl.WHITE)
  rl.DrawTexturePro(
      state.encounterSprites["triceratops"], 
      rl.Rectangle{0, 0, 64, 64}, 
      rl.Rectangle{0, 150, 540, 620}, 
      rl.Vector2{0, 0}, 0, rl.WHITE)
  rl.DrawTexturePro(
      state.encounterSprites["rex"], 
      rl.Rectangle{0, 0, 64, 64}, 
      rl.Rectangle{-200, 150, 540, 620}, 
      rl.Vector2{0, 0}, 0, rl.WHITE)
  rl.DrawTexturePro(
    state.encounterSprites["dimorphodon"], 
    rl.Rectangle{0, 0, 64, 64}, 
    rl.Rectangle{-200, -30, 540, 620}, 
    rl.Vector2{0, 0}, 0, rl.WHITE)
  rl.DrawTexturePro(
      state.encounterSprites["dilophosaur"], 
      rl.Rectangle{0, 0, 64, 64}, 
      rl.Rectangle{-150, 150, 540, 620}, 
      rl.Vector2{0, 0}, 0, rl.WHITE)

  t : cstring = "Undeliverable Trajectory"
  tx := (WINDOW_WIDTH - rl.MeasureText("Undeliverable Trajectory", TITLE_SIZE)) / 2
  rl.DrawText(t, tx-3, 197, TITLE_SIZE, rl.BLACK)
  rl.DrawText(t, tx-3, 203, TITLE_SIZE, rl.BLACK)
  rl.DrawText(t, tx+3, 203, TITLE_SIZE, rl.BLACK)
  rl.DrawText(t, tx+3, 197, TITLE_SIZE, rl.BLACK)
  rl.DrawText(t, tx, 200, TITLE_SIZE, rl.WHITE)

  for i in 0..<len(TITLE_MENU) {
    if i == menuSelected {
      x : i32 = (WINDOW_WIDTH - rl.MeasureText(TITLE_MENU[i], TITLE_MENU_SIZE)) / 2
      y : i32 = i32(350 + TITLE_MENU_SPACING*i)
      // Drawing the same text at offsets to give selected element a border
      rl.DrawText(TITLE_MENU[i], x-2, y-2, TITLE_MENU_SIZE, rl.PURPLE)
      rl.DrawText(TITLE_MENU[i], x-2, y+2, TITLE_MENU_SIZE, rl.PURPLE)
      rl.DrawText(TITLE_MENU[i], x+2, y+2, TITLE_MENU_SIZE, rl.PURPLE)
      rl.DrawText(TITLE_MENU[i], x+2, y-2, TITLE_MENU_SIZE, rl.PURPLE)
      // Draw selected text in yellow
      rl.DrawText(TITLE_MENU[i], x, y, TITLE_MENU_SIZE, rl.YELLOW)
    } else {
      // Draw unselected text in white
      rl.DrawText(TITLE_MENU[i], (WINDOW_WIDTH - rl.MeasureText(TITLE_MENU[i], TITLE_MENU_SIZE)) / 2, i32(350 + TITLE_MENU_SPACING*i), TITLE_MENU_SIZE, rl.WHITE)
    }
  }
}