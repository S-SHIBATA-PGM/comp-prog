import java.io.*;
// import java.math.*;
// import java.time.*;
import java.util.*;
// import java.util.Map.*;
// import java.util.stream.*;

public class Main {
    public static void main (String[] args) throws Exception {
        FastScanner sc = new FastScanner();
        final int N = sc.nextInt();
        final int one = 1;
        final int zero = 0;
        final int rouletteSize = 37;
        final String space = " ";
        int[] C = new int[N + one];
        boolean[][] A = new boolean[N + one][rouletteSize];
        for (int person = one; person <= N; person++) {
            int c = sc.nextInt();
            C[person] = c;
            for (int j = zero; j < c; j++) {
                int a = sc.nextInt();
                A[person][a] = true;
            }
        }
        final int X = sc.nextInt();
        sc.close();
        int minBetCount = Integer.MAX_VALUE;
        for (int person = one; person <= N; person++) {
            if (A[person][X]) {
                minBetCount = Math.min (minBetCount, C[person]);
            }
        }
        int K = zero;
        StringJoiner sj = new StringJoiner (space);
        for (int person = one; person <= N; person++) {
            if (A[person][X] && C[person] == minBetCount) {
                K += one;
                int B = person;
                sj.add (String.valueOf (B));
            }
        }
        PrintWriter out = new PrintWriter (System.out);
        out.println (K);
        out.println (sj.toString());
        out.close();
        System.exit (0);
    }
    // FastScanner start
    static class FastScanner {
        final private int BUFFER_SIZE = 1 << 16;
        private DataInputStream din;
        private byte[] buffer;
        private int bufferPointer, bytesRead;
        public FastScanner() {
            din = new DataInputStream (System.in);
            buffer = new byte[BUFFER_SIZE];
            bufferPointer = bytesRead = 0;
        }
        public FastScanner (String file_name) throws IOException {
            din = new DataInputStream (new FileInputStream (file_name));
            buffer = new byte[BUFFER_SIZE];
            bufferPointer = bytesRead = 0;
        }
        private byte read() throws IOException {
            if (bufferPointer == bytesRead)
                fillBuffer();
            return buffer[bufferPointer++];
        }
        public void close() throws IOException {
            if (din == null)
                return;
            din.close();
        }
        private void fillBuffer() throws IOException {
            bytesRead = din.read (buffer, bufferPointer = 0, BUFFER_SIZE);
            if (bytesRead == -1)
                buffer[0] = -1;
        }
        public int nextInt() throws IOException {
            int ret = 0;
            byte c = read();
            while (c <= ' ')
                c = read();
            boolean neg = (c == '-');
            if (neg)
                c = read();
            do {
                ret = ret * 10 + c - '0';
            } while ((c = read()) >= '0' && c <= '9');
            if (neg)
                return -ret;
            return ret;
        }
    }
    // FastScanner end
}