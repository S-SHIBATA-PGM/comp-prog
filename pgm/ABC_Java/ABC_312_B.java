import java.io.*;
// import java.math.*;
// import java.time.*;
// import java.util.*;
// import java.util.Map.*;
// import java.util.stream.*;

public class Main {
    private static final int one = 1;
    private static final int two = 2;
    private static final int three = 3;
    private static final int five = 5;
    private static final int six = 6;
    private static final int eight = 8;
    private static final int nine = 9;
    private static final int zero = 0;
    private static final char black = '#';
    private static final char white = '.';

    public static void main (String[] args) throws Exception {
        FastScanner sc = new FastScanner();
        final int N = sc.nextInt();
        final int M = sc.nextInt();
        final String space = " ";
        final String yn = "\n";
        char[][] S = new char[N][M];
        for (int r = zero; r < N; r++) {
            String s = sc.nextString();
            for (int c = zero; c < M; c++) {
                S[r][c] = s.charAt (c);
            }
        }
        sc.close();
        StringBuilder sb = new StringBuilder();
        final int maxStartRow = N - nine;
        final int maxStartCol = M - nine;
        for (int startRow = zero; startRow <= maxStartRow; startRow++) {
            for (int startCol = zero; startCol <= maxStartCol; startCol++) {
                if (isTaKCode (S, startRow, startCol)) {
                    sb.append (startRow + one)
                        .append (space)
                        .append (startCol + one)
                        .append (yn);
                }
            }
        }
        PrintWriter out = new PrintWriter (System.out);
        out.print (sb.length() == 0 ? yn : sb.toString());
        out.close();
        System.exit (0);
    }

    private static boolean isTaKCode (char[][] S, int startRow, int startCol) {
        for (int dr = zero; dr <= two; dr++) {
            for (int dc = zero; dc <= two; dc++) {
                if (S[startRow + dr][startCol + dc] != black) {
                    return false;
                }
            }
        }
        for (int dr = six; dr <= eight; dr++) {
            for (int dc = six; dc <= eight; dc++) {
                if (S[startRow + dr][startCol + dc] != black) {
                    return false;
                }
            }
        }
        for (int dr = zero; dr <= three; dr++) {
            if (S[startRow + dr][startCol + three] != white) {
                return false;
            }
        }
        for (int dc = zero; dc <= two; dc++) {
            if (S[startRow + three][startCol + dc] != white) {
                return false;
            }
        }
        for (int dr = five; dr <= eight; dr++) {
            if (S[startRow + dr][startCol + five] != white) {
                return false;
            }
        }
        for (int dc = six; dc <= eight; dc++) {
            if (S[startRow + five][startCol + dc] != white) {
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