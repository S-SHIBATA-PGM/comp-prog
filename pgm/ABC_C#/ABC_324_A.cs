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
        const string Yes = "Yes";
        const string No = "No";
        const char cSpace = ' ';
        const int one = 1;
        const int zero = 0;
        int[] A = Array.ConvertAll(Console.ReadLine().Split(cSpace), int.Parse);
        int first = A[zero];
        bool isAllEqual = true;
        for (int i = one; i < A.Length; i++)
        {
            if (A[i] != first)
            {
                isAllEqual = false;
                break;
            }
        }
        Console.WriteLine(isAllEqual ? Yes : No);
        Environment.Exit(0);
    }
}