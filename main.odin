package main

import "core:fmt"
import "core:time"
import SDL "vendor:sdl3"
import gl "vendor:OpenGL"

main :: proc()
{
	fmt.println("Loaded");

	window := SDL.CreateWindow("Window", 100,100, {.OPENGL})
	renderer := SDL.CreateRenderer(window, "Renderer")

	SDL.GL_SetAttribute(SDL.GLAttr.CONTEXT_MAJOR_VERSION, 4)
	SDL.GL_SetAttribute(SDL.GLAttr.CONTEXT_MINOR_VERSION, 1)
	SDL.GL_SetAttribute(SDL.GLAttr.CONTEXT_PROFILE_MASK, cast(i32)SDL.GLProfile.CORE)

	gl_context := SDL.GL_CreateContext(window)
	SDL.GL_MakeCurrent(window, gl_context)

	defer SDL.DestroyRenderer(renderer)
	defer SDL.DestroyWindow(window)

	start_tick := time.tick_now()


	loop: for {
		duration := time.tick_since(start_tick)
		t := f32(time.duration_seconds(duration))
		
		// event polling
		event: SDL.Event
		for SDL.PollEvent(&event) {
			// #partial switch tells the compiler not to error if every case is not present
			#partial switch event.type {
			case .KEY_DOWN:
				#partial switch event.key.scancode {
				case .ESCAPE:
					// labelled control flow
					break loop
				}
			case .QUIT:
				// labelled control flow
				break loop
			}
		}

		gl.ClearColor(0,1,1,1)
		gl.Clear(gl.COLOR_BUFFER_BIT)

		SDL.GL_SwapWindow(window)

	}

}
