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
        string N = Console.ReadLine();
        const string Yes = "Yes";
        const string No = "No";
        const char cZero = '0';
        const int one = 1;
        const int zero = 0;
        char[] rawDigits = N.ToCharArray();
        int len = rawDigits.Length;
        int[] digits = new int[len];
        for (int i = zero; i < len; i++)
        {
            digits[i] = rawDigits[i] - cZero;
        }
        bool isStrictlyDecreasing = true;
        for (int i = zero; i < len - one; i++)
        {
            if (digits[i] <= digits[i + one])
            {
                isStrictlyDecreasing = false;
                break;
            }
        }
        Console.WriteLine(isStrictlyDecreasing ? Yes : No);
        Environment.Exit(0);
    }
}