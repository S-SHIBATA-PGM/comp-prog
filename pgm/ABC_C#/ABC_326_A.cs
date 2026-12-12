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
        const char cSpace = ' ';
        const int one = 1;
        const int two = 2;
        const int three = 3;
        const int zero = 0;
        string[] arr = Console.ReadLine().Split(cSpace);
        int X = int.Parse(arr[zero]);
        int Y = int.Parse(arr[one]);
        Console.WriteLine(
            X < Y && Y - X <= two
            ? Yes
            : X > Y && X - Y <= three
            ? Yes
            : No
        );
        Environment.Exit(0);
    }
}