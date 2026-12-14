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
const val ABC: String = "ABC"
const val ARC: String = "ARC"
const val AGC: String = "AGC"
const val oneThousandTwoHundred: Int = 1200
const val twoThousandEightHundred: Int = 2800

data class RatingType(val threshold: Int, val contest: String)

fun main() {
    val R: Int = readln().toInt()
    val rating: List<RatingType> =
            listOf(RatingType(oneThousandTwoHundred, ABC), RatingType(twoThousandEightHundred, ARC))
    val contest: String = rating.firstOrNull { it.threshold > R }?.contest ?: AGC
    println(contest)
    kotlin.system.exitProcess(0)
}
