package input

import "../state"

import rl "vendor:raylib"

TUTORIAL_BINDINGS:[]Binding = {
  {.ENTER, TutorialNextStep},
}

ControlTutorial :: proc() {
  for bind in TUTORIAL_BINDINGS {
    if rl.IsKeyPressed(bind.key) do bind.action()
  }
}

TutorialNextStep :: proc() {
  rl.PlaySound(state.soundEffects["bump"])
  
  if state.currentTutorialStep == len(state.tutorialSteps) - 1 {
    state.currentTutorialStep = 0
    state.gameState = .TITLE
  }

  state.currentTutorialStep += 1
}