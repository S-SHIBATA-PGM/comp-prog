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
        const string Yes = "Yes";
        const string No = "No";
        const string ab = "ab";
        const string ba = "ba";
        Console.ReadLine();
        string S = Console.ReadLine();
        Console.WriteLine(S.Contains(ab) || S.Contains(ba) ? Yes : No);
        Environment.Exit(0);
    }
}