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
        final int one = 1;
        final int zero = 0;
        int cnt = zero;
        for (int month = one; month <= N; month++) {
            int D = sc.nextInt();
            for (int day = one; day <= D; day++) {
                if (isRepdigitDate (month, day)) {
                    cnt += one;
                }
            }
        }
        sc.close();
        PrintWriter out = new PrintWriter (System.out);
        out.println (cnt);
        out.close();
        System.exit (0);
    }
    private static boolean isRepdigitDate (int month, int day) {
        final int zero = 0;
        final int one = 1;
        String combined = String.valueOf (month) + String.valueOf (day);
        char targetDigit = combined.charAt (zero);
        for (int idx = one; idx < combined.length(); idx++) {
            if (combined.charAt (idx) != targetDigit) {
                return false;
            }
        }
        return true;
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