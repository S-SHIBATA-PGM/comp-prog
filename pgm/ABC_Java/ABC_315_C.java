import java.io.*;
// import java.math.*;
// import java.time.*;
// import java.util.*;
// import java.util.Map.*;
// import java.util.stream.*;

public class Main {
    public static void main (String[] args) throws Exception {
        FastScanner sc = new FastScanner();
        final int N = sc.nextInt();
        final int zero = 0;
        final long lZero = 0L;
        final long lTwo = 2L;
        int[] F = new int[N];
        long[] S = new long[N];
        int maxIdx = zero;
        for (int i = zero; i < N; i++) {
            F[i] = sc.nextInt();
            S[i] = sc.nextLong();
            if (S[i] > S[maxIdx]) {
                maxIdx = i;
            }
        }
        sc.close();
        final int bestF = F[maxIdx];
        final long bestS = S[maxIdx];
        long maxSatisfaction = lZero;
        for (int i = zero; i < N; i++) {
            if (i == maxIdx) {
                continue;
            }
            long currentSatisfaction;
            if (F[i] != bestF) {
                currentSatisfaction = bestS + S[i];
            } else {
                currentSatisfaction = bestS + (S[i] / lTwo);
            }
            maxSatisfaction = Math.max (maxSatisfaction, currentSatisfaction);
        }
        PrintWriter out = new PrintWriter (System.out);
        out.println (maxSatisfaction);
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
        public long nextLong() throws IOException {
            long ret = 0;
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