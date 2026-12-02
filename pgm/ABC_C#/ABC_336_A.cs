using System;
// using System.Collections.Generic;
// using System.Globalization;
// using System.IO;
// using System.Linq;
// using System.Text;
// using System.Text.RegularExpressions;

class Program
{
    static void Main()
    {
        int N = int.Parse(Console.ReadLine());
        const char cL = 'L';
        const char cO = 'o';
        const char cN = 'n';
        const char cG = 'g';
        Console.WriteLine($"{cL}{new string(cO, N)}{cN}{cG}");
        Environment.Exit(0);
    }
}