// import java.io.BufferedOutputStream
// import java.io.BufferedReader
// import java.io.DataInputStream
// import java.io.FileInputStream
// import java.io.IOException
// import java.io.InputStreamReader
// import java.io.PrintWriter
// import java.lang.StringBuilder
// import java.math.BigDecimal
// import java.math.RoundingMode
// import java.time.DayOfWeek
// import java.time.LocalTime
// import java.time.format.DateTimeFormatter
// import java.time.format.TextStyle
// import java.util.Locale
// import java.util.Scanner
// import java.util.StringTokenizer
// import java.util.TreeMap

// import kotlin.math.*

const val YES: String = "YES"
const val NO: String = "NO"
const val three: Int = 3
const val five: Int = 5
const val seven: Int = 7

fun main() {
    val X: Int = readln().toInt()
    val shichigosan: IntArray = intArrayOf(seven, five, three)
    if (X in shichigosan) {
        println(YES)
    } else {
        println(NO)
    }
    kotlin.system.exitProcess(0)
}