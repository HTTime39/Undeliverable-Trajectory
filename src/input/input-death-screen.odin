package input 

import "../state"

import rl "vendor:raylib"

DEATH_SCREEN_BINDINGS:[]Binding = {
  {.ENTER, DeathScreenEnter}
}

ControlDeathScreen :: proc() {
  for bind in DEATH_SCREEN_BINDINGS {
    if rl.IsKeyPressed(bind.key) do bind.action()
  }
}

DeathScreenEnter :: proc() {
  rl.PlaySound(state.soundEffects["bump"])

  state.ResetPlayer()
  state.encounterBGIndex = 5
  state.gameState = .TITLE
}