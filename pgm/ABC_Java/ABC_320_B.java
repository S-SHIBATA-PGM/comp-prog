import java.io.*;
// import java.math.*;
// import java.time.*;
// import java.util.*;
// import java.util.Map.*;
// import java.util.stream.*;

public class Main {
    public static void main (String[] args) throws Exception {
        FastScanner sc = new FastScanner();
        final String S = sc.nextString();
        sc.close();
        final int one = 1;
        final int zero = 0;
        final int N = S.length();
        int maxLength = one;
        for (int left = zero; left < N; left++) {
            for (int right = left; right < N; right++) {
                if (isPalindrome (S, left, right)) {
                    int currentLength = right - left + one;
                    maxLength = Math.max (maxLength, currentLength);
                }
            }
        }
        PrintWriter out = new PrintWriter (System.out);
        out.println (maxLength);
        out.close();
        System.exit (0);
    }
    private static boolean isPalindrome (String s, int left, int right) {
        final int one = 1;
        int l = left;
        int r = right;
        while (l < r) {
            if (s.charAt (l) != s.charAt (r)) {
                return false;
            }
            l += one;
            r -= one;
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
    }
    // FastScanner end
}