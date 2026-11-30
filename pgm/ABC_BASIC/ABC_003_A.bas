' #include once "crt.bi"
' #include once "crt/ctype.bi"
' #include once "crt/limits.bi"
' #include once "crt/math.bi"
' #include once "pcre.bi"
' #include once "vbcompat.bi"

' #define Ceil(x) (-Int(-(x)))
' #define Min(a, b) iif((a) < (b), (a), (b))
' #define Max(a, b) iif((a) > (b), (a), (b))

Dim As UInteger N
Input N
Const one As UInteger = 1U
Const fiveThousand As UInteger = 5000U
' (N * (1 + N)) / 2 * 10000 / N
' (1 + N) / 2 * 10000
' (1 + N) * 5000
Print Str((one + N) * fiveThousand)
End 0