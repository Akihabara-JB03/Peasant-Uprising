using Raylib_cs;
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
            Raylib.ClearBackground(Color.White);
            int textWidth = Raylib.MeasureText("Peasant Uprising", 32);
            Raylib.DrawText("Peasant Uprising",(screenwidth - textWidth) / 2,screenheight - (32 * 24),32,Color.Black);
            Raylib.DrawFPS(15, 15);
            Raylib.EndDrawing();
            if (!Raylib.WindowShouldClose())
            {
                goto gl;
            }

        Raylib.CloseWindow();
    }
}