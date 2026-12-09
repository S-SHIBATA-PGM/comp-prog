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
        char[] S = Console.ReadLine().ToCharArray();
        const char cSpace = ' ';
        Console.WriteLine(string.Join(cSpace, S));
        Environment.Exit(0);
    }
}