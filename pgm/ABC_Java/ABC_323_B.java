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
        final char cO = 'o';
        final String space = " ";
        final int one = 1;
        final int zero = 0;
        int[] counts = new int[N + one];
        Integer[] players = new Integer[N];
        for (int i = one; i <= N; i++) {
            String S = sc.nextString();
            int wins = zero;
            for (int j = zero; j < N; j++) {
                if (S.charAt (j) == cO) {
                    wins += one;
                }
            }
            counts[i] = wins;
            players[i - one] = i;
        }
        sc.close();
        Arrays.sort (players, (p1, p2) -> {
            if (counts[p1] != counts[p2]) {
                return Integer.compare (counts[p2], counts[p1]);
            }
            return Integer.compare (p1, p2);
        });
        StringJoiner sj = new StringJoiner (space);
        for (int i = zero; i < N; i++) {
            sj.add (String.valueOf (players[i]));
        }
        PrintWriter out = new PrintWriter (System.out);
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