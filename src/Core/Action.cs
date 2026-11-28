namespace PeasantUprising.Core;
using Microsoft.CodeAnalysis;
using Microsoft.CodeAnalysis.CSharp;
using System.Reflection;
using System.Linq;


public class GA // Game Action
{
    public string SaveDirectory { get; } = Environment.GetFolderPath(
        Environment.SpecialFolder.LocalApplicationData
    );
    public GA()
    {
        
    }
    public bool IsInside(int x, int y)
    {
        return 0 <= x && x < 9 && 0 <= y && y < 3;
    }
}