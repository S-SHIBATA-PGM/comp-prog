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
        const string Yes = "Yes";
        const string No = "No";
        const int one = 1;
        const int zero = 0;
        string capitalizedStr =
            string.Concat(
                S[zero..one].ToUpperInvariant(), S[one..].ToLowerInvariant());
        Console.WriteLine(S == capitalizedStr ? Yes : No);
        Environment.Exit(0);
    }
}