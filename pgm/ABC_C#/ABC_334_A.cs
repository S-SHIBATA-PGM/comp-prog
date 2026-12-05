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
        const String Bat = "Bat";
        const String Glove = "Glove";
        const char cSpace = ' ';
        const int one = 1;
        const int zero = 0;
        string[] arr = Console.ReadLine().Split(cSpace);
        int B = int.Parse(arr[zero]);
        int G = int.Parse(arr[one]);
        Console.WriteLine(B > G ? Bat : Glove);
        Environment.Exit(0);
    }
}