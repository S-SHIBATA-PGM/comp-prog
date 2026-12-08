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

const val space: String = " "
const val one: Int = 1
const val two: Int = 2
const val ten: Int = 10
const val zero: Int = 0

fun main() {
    val (A: Int, B: Int, C: Int) = readln().split(space).map { it.toInt() }
    val abc: IntArray = intArrayOf(A, B, C).apply { sortDescending() }
    println(ten * abc[zero] + abc[one] + abc[two])
    kotlin.system.exitProcess(0)
}
