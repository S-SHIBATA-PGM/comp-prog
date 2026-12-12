' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As String c
Input c
Const B As String = "B"
Const Y As String = "Y"
Const R As String = "R"
Const minAscii As Integer = Asc(B)
Const maxAscii As Integer = Asc(Y)
Const firstPos As UInteger = 1U
Dim As String nextColor(minAscii To maxAscii)
nextColor(Asc(B)) = Y
nextColor(Asc(Y)) = R
nextColor(Asc(R)) = B
Print nextColor(Asc(c, firstPos))
End 0