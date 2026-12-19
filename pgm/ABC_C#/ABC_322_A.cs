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
        Console.ReadLine();
        string S = Console.ReadLine();
        const string ABC = "ABC";
        const int one = 1;
        const int zero = 0;
        int pos = S.IndexOf(ABC, StringComparison.Ordinal);
        Console.WriteLine(pos >= zero ? pos + one : -one);
        Environment.Exit(0);
    }
}