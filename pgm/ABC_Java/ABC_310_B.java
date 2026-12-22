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
        final int M = sc.nextInt();
        final String Yes = "Yes";
        final String No = "No";
        final int one = 1;
        final int zero = 0;
        final int[] P = new int[N];
        final int[] C = new int[N];
        boolean[][] F = new boolean[N][M + one];
        for (int i = zero; i < N; i++) {
            P[i] = sc.nextInt();
            int c = sc.nextInt();
            C[i] = c;
            for (int k = zero; k < c; k++) {
                int f = sc.nextInt();
                F[i][f] = true;
            }
        }
        sc.close();
        boolean found = false;
    outer:
        for (int i = zero; i < N; i++) {
            for (int j = zero; j < N; j++) {
                if (P[i] < P[j]) {
                    continue;
                }
                if (P[i] == P[j] && C[j] <= C[i]) {
                    continue;
                }
                boolean containsAll = true;
                for (int f = one; f <= M; f++) {
                    if (F[i][f] && !F[j][f]) {
                        containsAll = false;
                        break;
                    }
                }
                if (containsAll) {
                    found = true;
                    break outer;
                }
            }
        }
        PrintWriter out = new PrintWriter (System.out);
        out.println (found ? Yes : No);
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
        public String nextString() throws IOException {
            byte c = read();
            while (Character.isWhitespace (c)) {
                c = read();
            }
            StringBuilder builder = new StringBuilder();
            builder.append ((char)c);
            c = read();
            while (!Character.isWhitespace (c)) {
                builder.append ((char)c);
                c = read();
            }
            return builder.toString();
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