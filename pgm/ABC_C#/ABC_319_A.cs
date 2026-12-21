using System;
using System.Collections.Generic;
// using System.Globalization;
// using System.IO;
// using System.Linq;
// using System.Text;
// using System.Text.RegularExpressions;

class Program
{
    static void Main()
    {
        Dictionary<string, int> rating = new(StringComparer.Ordinal)
        {
            ["tourist"] = 3858,
            ["ksun48"] = 3679,
            ["Benq"] = 3658,
            ["Um_nik"] = 3648,
            ["apiad"] = 3638,
            ["Stonefeang"] = 3630,
            ["ecnerwala"] = 3613,
            ["mnbvmar"] = 3555,
            ["newbiedmy"] = 3516,
            ["semiexp"] = 3481,
        };
        string S = Console.ReadLine();
        Console.WriteLine(rating[S]);
        Environment.Exit(0);
    }
}