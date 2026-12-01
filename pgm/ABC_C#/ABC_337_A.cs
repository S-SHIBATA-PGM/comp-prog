using System;
using System.Collections.Generic;
// using System.Globalization;
// using System.IO;
using System.Linq;
// using System.Text;
// using System.Text.RegularExpressions;

class Program
{
    static void Main()
    {
        int N = int.Parse(Console.ReadLine());
        const string Takahashi = "Takahashi";
        const string Aoki = "Aoki";
        const string Draw = "Draw";
        const char cSpace = ' ';
        const int one = 1;
        const int zero = 0;
        List<int> X = new(N);
        List<int> Y = new(N);
        for (int i = zero; i < N; i++)
        {
            string[] arr = Console.ReadLine()!.Trim().Split(cSpace);
            int x = int.Parse(arr[zero]);
            int y = int.Parse(arr[one]);
            X.Add(x);
            Y.Add(y);
        }
        int sumX = X.Sum();
        int sumY = Y.Sum();
        Console.WriteLine(sumX > sumY ? Takahashi : sumX < sumY ? Aoki : Draw);
        Environment.Exit(0);
    }
}