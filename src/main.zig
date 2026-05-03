const std = @import("std");
const c = @cImport({
    @cInclude("SDL3/SDL.h");
    @cInclude("SDL3/SDL_main.h");
    @cInclude("SDL3_image/SDL_image.h");
});

pub fn main() !void {
    std.debug.print("SUPER GOJO ADVENTURES\n", .{});

    if (!c.SDL_Init(c.SDL_INIT_VIDEO)) {
        std.debug.print("SDL init failed: {s}\n", .{c.SDL_GetError()});
        return error.SDLInitializationFailed;
    }
    defer c.SDL_Quit();

    const window = c.SDL_CreateWindow("Super Gojo Adventures", 800, 600, 0) orelse return error.WindowCreationFailed;
    defer c.SDL_DestroyWindow(window);

    const renderer = c.SDL_CreateRenderer(window, null) orelse return error.RendererCreationFailed;
    defer c.SDL_DestroyRenderer(renderer);

    const target_texture = c.IMG_LoadTexture(renderer, "assets/gojo.png");
    defer c.SDL_DestroyTexture(target_texture);

    var running = true;
    while (running) {
        var event: c.SDL_Event = undefined;
        while (c.SDL_PollEvent(&event)) {
            if (event.type == c.SDL_EVENT_QUIT) running = false;
        }

        _ = c.SDL_SetRenderTarget(renderer, target_texture);

        _ = c.SDL_SetRenderDrawColor(renderer, 0, 0, 0, 0);
        _ = c.SDL_RenderClear(renderer);

        _ = c.SDL_SetRenderTarget(renderer, null);
        _ = c.SDL_RenderClear(renderer);

        const rect: c.SDL_FRect = .{ .x = 300, .y = 300, .w = 200, .h = 200 };
        _ = c.SDL_RenderTexture(renderer, target_texture, null, &rect);

        _ = c.SDL_RenderPresent(renderer);
    }
}
