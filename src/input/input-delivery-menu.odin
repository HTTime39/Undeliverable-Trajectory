package input

import "../state"
import "core:fmt"
import rl "vendor:raylib"

// Procedures for controlling the delivery menu
DeliveryMenuUp :: proc() { 
  // Move up menu list
  if state.selectedDelivery == 0 {
    state.selectedDelivery = len(state.deliveryList) - 1
  } else {
    state.selectedDelivery = abs((state.selectedDelivery - 1) % len(state.deliveryList))
  }
}

DeliveryMenuDown :: proc() {
  // Move down menu list
  state.selectedDelivery = (state.selectedDelivery + 1) % len(state.deliveryList)
}

DeliveryMenuEnter :: proc() {
  rl.PlaySound(state.soundEffects["bump"])
  
  state.currentDelivery = state.deliveryList[state.selectedDelivery]
  state.GenerateMap()
  state.gameState = .MAP
  state.selectedDelivery = 0

  state.ResetPlayer()

  for payload in state.currentDelivery.payloads {
    append(&state.player.bag, payload)
  }
}

DELIVERY_BINDINGS:[]Binding = {
  {.W, DeliveryMenuUp},
  {.UP, DeliveryMenuUp},
  {.S, DeliveryMenuDown},
  {.DOWN, DeliveryMenuDown},
  {.ENTER, DeliveryMenuEnter},
  {.BACKSPACE, state.ReturnToTitle},
}

ControlDeliveryMenu :: proc() {
  for bind in DELIVERY_BINDINGS {
    if rl.IsKeyPressed(bind.key) do bind.action()
  }
}