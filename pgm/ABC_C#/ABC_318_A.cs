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
        string[] arr = Console.ReadLine().Split(' ');
        const int one = 1;
        const int two = 2;
        const int zero = 0;
        const long lZero = 0L;
        int N = int.Parse(arr[zero]);
        int M = int.Parse(arr[one]);
        int P = int.Parse(arr[two]);
        int num = zero;
        long day = lZero;
        while (day < N)
        {
            day = M + num * P;
            if (day > N)
            {
                break;
            }
            num++;
        }
        Console.WriteLine(num);
        Environment.Exit(0);
    }
}