using System;
// using System.Collections.Generic;
// using System.Globalization;
// using System.IO;
using System.Linq;
// using System.Text;
// using System.Text.RegularExpressions;

class Program
{
    static void Main()
    {
        string sN = Console.ReadLine()!.Trim();
        int N = int.Parse(sN);
        Console.WriteLine(string.Concat(Enumerable.Repeat(sN, N)));
        Environment.Exit(0);
    }
}