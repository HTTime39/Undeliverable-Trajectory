package main

import "state"
import "render"
import "input"

import "core:fmt"
import rl "vendor:raylib"

main :: proc() {
  rl.SetConfigFlags({.WINDOW_UNDECORATED})
  rl.InitWindow(render.WINDOW_WIDTH, render.WINDOW_HEIGHT, "Undeliverable Trajectory")
  defer rl.CloseWindow()
  
  monitor := rl.GetCurrentMonitor()
  screen_w := rl.GetMonitorWidth(monitor)
  screen_h := rl.GetMonitorHeight(monitor)
  rl.SetWindowSize(screen_w, screen_h)
  rl.SetWindowPosition(0, 0)

  target := rl.LoadRenderTexture(render.WINDOW_WIDTH, render.WINDOW_HEIGHT)
  defer rl.UnloadRenderTexture(target)

  rl.SetTextureFilter(target.texture, .BILINEAR)

  rl.SetTargetFPS(60)

  source_rect := rl.Rectangle{0, 0, render.WINDOW_WIDTH, -render.WINDOW_HEIGHT}
  dest_rect   := rl.Rectangle{0, 0, f32(screen_w), f32(screen_h)}

  // Loading player data
  state.player = state.LoadPlayerState()

  // Load delivery menu data
  state.LoadDeliveriesData()
  state.LoadEncounterNodes()
  
  state.LoadItemDictionary()

  // Load images
	state.encounterBackgrounds = rl.LoadTexture("assets/encounter-backgrounds.png")
  state.playerSprite = rl.LoadTexture("assets/player.png")
  state.playerDead = rl.LoadTexture("assets/player-dead.png")

  // Load images for encounter specific sprites into map
  for node in state.encounterNodeList {
    if node.image != "" {
      state.encounterSprites[string(node.image)] = rl.LoadTexture(fmt.ctprintf("assets/%s.png", node.image))
    }
  }

  // Load images for tutorial
  for i in 0..<9 {
    append(&state.tutorialSteps, rl.LoadTexture(fmt.ctprintf("assets/tutorial-%d.png", i)))
  }

  for(!rl.WindowShouldClose() && state.isRunning) {
    deltaT := rl.GetFrameTime()

    rl.BeginTextureMode(target)
    rl.ClearBackground(rl.BLACK)

    switch state.gameState {
      case .TITLE:
        render.DrawTitle(input.titleMenuSelected)
        input.ControlTitleMenu()
      case .DELIVERY_MENU:
        render.DrawDeliveryMenu()
        input.ControlDeliveryMenu()
      case .MAP:
        render.DrawMap()
        input.ControlMap()
      case .ENCOUNTER:
        render.DrawEncounter(deltaT)
        if !state.isAnimating do input.ControlEncounter()
      case .ENDING:
        render.DrawEnding()
        input.ControlEnding()
      case .TUTORIAL:
        render.DrawTutorial(state.tutorialSteps[state.currentTutorialStep])
        input.ControlTutorial()
      case .DEATH_SCREEN:
        render.DrawDeathScreen()
        input.ControlDeathScreen()
    }

    render.DrawKeyHints(state.gameState)

    rl.EndTextureMode()

    rl.BeginDrawing()
    rl.ClearBackground(rl.BLACK)

    rl.DrawTexturePro(
      target.texture,
      source_rect,
      dest_rect,
      {0, 0}, // Origin
      0,      // Rotation
      rl.WHITE,
    )

		rl.EndDrawing()
  }
}