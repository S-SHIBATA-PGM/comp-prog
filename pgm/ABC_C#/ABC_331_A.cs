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
        const char cSpace = ' ';
        const int one = 1;
        const int two = 2;
        const int zero = 0;
        string[] arr = Console.ReadLine().Split(cSpace);
        int M = int.Parse(arr[zero]);
        int D = int.Parse(arr[one]);
        arr = Console.ReadLine().Split(cSpace);
        int y = int.Parse(arr[zero]);
        int m = int.Parse(arr[one]);
        int d = int.Parse(arr[two]);
        d += one;
        if (d > D)
        {
            d -= D;
            m += one;
        }
        if (m > M)
        {
            m -= M;
            y += one;
        }
        Console.WriteLine(string.Join(cSpace, y, m, d));
        Environment.Exit(0);
    }
}