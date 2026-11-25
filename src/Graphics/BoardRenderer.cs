using Raylib_cs;
using PeasantUprising.Core;

namespace PeasantUprising.Graphics;

public class Renderer
{
    static public void cg() /*Create Game*/
    {

        // Preparation
        Raylib.InitWindow(800, 600, "PUG");
        Raylib.SetTargetFPS(60);
        Raylib.ToggleBorderlessWindowed();
        Raylib.HideCursor();
        int screenwidth = Raylib.GetScreenWidth();
        int screenheight = Raylib.GetScreenHeight();
        //Game Loop
        gl:
            Raylib.BeginDrawing();
            Raylib.ClearBackground(Color.Gray);
            Raylib.DrawText("Peasant Uprising",screenwidth / 2 - 16,screenheight - (32 * 24),32,Color.Black);
            Raylib.DrawFPS(15, 15);
            Raylib.EndDrawing();
            if (!Raylib.WindowShouldClose())
            {
                goto gl;
            }

        Raylib.CloseWindow();
    }
}