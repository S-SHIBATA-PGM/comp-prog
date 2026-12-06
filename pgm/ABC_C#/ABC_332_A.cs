using System;
using System.Collections.Generic;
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
        const int zero = 0;
        const int one = 1;
        const int two = 2;
        string[] arr = Console.ReadLine().Split(cSpace);
        int N = int.Parse(arr[zero]);
        int S = int.Parse(arr[one]);
        int K = int.Parse(arr[two]);
        List<int> P = new(N);
        List<int> Q = new(N);
        for (int i = zero; i < N; i++)
        {
            string[] PQ = Console.ReadLine().Split(cSpace);
            P.Add(int.Parse(PQ[zero]));
            Q.Add(int.Parse(PQ[one]));
        }
        int price = zero;
        for (int i = zero; i < N; i++)
        {
            price += P[i] * Q[i];
        }
        Console.WriteLine(price < S ? price + K : price);
        Environment.Exit(0);
    }
}