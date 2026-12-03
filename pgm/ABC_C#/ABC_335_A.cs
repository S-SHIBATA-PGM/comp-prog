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
        string S = Console.ReadLine();
        const char cFour = '4';
        const int one = 1;
        const int zero = 0;
        Console.WriteLine($"{S[zero..^one]}{cFour}");
        Environment.Exit(0);
    }
}