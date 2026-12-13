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
        const string san = "san";
        const char cSpace = ' ';
        const int zero = 0;
        string[] arr = Console.ReadLine().Split(cSpace);
        string S = arr[zero];
        Console.WriteLine(String.Concat(S, cSpace, san));
        Environment.Exit(0);
    }
}