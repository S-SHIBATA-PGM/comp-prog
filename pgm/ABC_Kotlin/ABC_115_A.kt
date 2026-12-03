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

const val Christmas: String = "Christmas"
const val ChristmasEve: String = "Christmas Eve"
const val ChristmasEveEve: String = "Christmas Eve Eve"
const val ChristmasEveEveEve: String = "Christmas Eve Eve Eve"
const val twentyThird: Int = 23
const val twentyFourth: Int = 24
const val twentyFifth: Int = 25

fun main() {
    val D: Int = readln().toInt()
    if (D == twentyFifth) {
        println(Christmas)
    } else if (D == twentyFourth) {
        println(ChristmasEve)
    } else if (D == twentyThird) {
        println(ChristmasEveEve)
    } else {
        println(ChristmasEveEveEve)
    }
    kotlin.system.exitProcess(0)
}