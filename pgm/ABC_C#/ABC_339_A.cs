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
        const char cPeriod = '.';
        const int one = 1;
        string[] S = Console.ReadLine().Split(cPeriod);
        Console.WriteLine(S[^one]);
        Environment.Exit(0);
    }
}