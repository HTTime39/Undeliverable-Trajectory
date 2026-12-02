package render

import "../state"

import "core:fmt"
import rl "vendor:raylib"

DrawDeliveryMenu :: proc() {
  xOffset: i32 = 30
  
  // This makes the menu "scrollable" when the menu overflows past 5 items
  slice := state.selectedDelivery / 5
  sliceOffset : i32 = -i32(slice) * 600 // This comes from 120 * 5; it pulls menu items up

  for i in 0..<len(state.deliveryList) {
    yOffset: i32 = 120*i32(i)
    fontColour := rl.WHITE
    borderColour := rl.WHITE
    if state.selectedDelivery == i {
      fontColour = rl.YELLOW
      borderColour = rl.PURPLE
    }

    // Only drawing if a part of the current viewable slice
    if i >= 5*slice && i < 5*(slice+1) {
      rl.DrawText(state.deliveryList[i].title, xOffset, i32(20 + yOffset) + sliceOffset, 32, fontColour)
      rl.DrawText(
        fmt.ctprintf("to %s", state.deliveryList[i].destination), 
        xOffset, 52 + yOffset + sliceOffset, 24, fontColour
      )
      rl.DrawText(
        fmt.ctprintf("Payloads:   S:%d   M:%d   L:%d", state.deliveryList[i].small, state.deliveryList[i].medium, state.deliveryList[i].large), 
        xOffset, 76 + yOffset + sliceOffset, 24, fontColour
      )
      rl.DrawText(
        fmt.ctprintf("Distance: %d nodes", state.deliveryList[i].encounterLayers),
        xOffset, 100 + yOffset + sliceOffset, 24, fontColour
      )
  
      rl.DrawLine(15, 10 + yOffset + sliceOffset, 1265, 10 + yOffset + sliceOffset, borderColour)
      rl.DrawLine(15, 126 + yOffset + sliceOffset, 1265, 126 + yOffset + sliceOffset, borderColour)
    }
  }
}