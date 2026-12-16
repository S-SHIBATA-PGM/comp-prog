using System;
// using System.Collections.Generic;
// using System.Globalization;
// using System.IO;
// using System.Linq;
// using System.Text;
using System.Text.RegularExpressions;

class Program
{
    static void Main()
    {
        string S = Console.ReadLine();
        const string Yes = "Yes";
        const string No = "No";
        const string patternPrefix = "^(.0){";
        const string patternSuffix = "}$";
        const int two = 2;
        int halfLength = S.Length / two;
        string pattern = $"{patternPrefix}{halfLength}{patternSuffix}";
        bool isMatch = Regex.IsMatch(
            S, pattern, RegexOptions.CultureInvariant);
        Console.WriteLine(isMatch ? Yes : No);
        Environment.Exit(0);
    }
}