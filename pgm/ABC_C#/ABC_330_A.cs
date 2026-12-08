using System;
// using System.Collections.Generic;
// using System.Globalization;
// using System.IO;
using System.Linq;
// using System.Text;
// using System.Text.RegularExpressions;

class Program
{
    static void Main()
    {
        const char cSpace = ' ';
        const int one = 1;
        const int zero = 0;
        string[] arr = Console.ReadLine().Split(cSpace);
        int N = int.Parse(arr[zero]);
        int L = int.Parse(arr[one]);
        int[] A = Array.ConvertAll(Console.ReadLine().Split(cSpace), int.Parse);
        Console.WriteLine(A.Count(a => a >= L));
        Environment.Exit(0);
    }
}