; ModuleID = 'src/nucleusc.nuc'
source_filename = "src/nucleusc.nuc"
target triple = "x86_64-pc-linux-gnu"

%StructDef = type { ptr, ptr, ptr, i32 }

%Type = type { i32, ptr, ptr, i32, i32, ptr, ptr }

%Tok = type { i32, i32, i64, ptr }

%Node = type { i32, i32, i64, ptr, ptr, i32 }

%Sym = type { ptr, ptr, ptr, i32, i32, ptr }

%Scope = type { ptr, ptr, i32, i32 }

%StrLit = type { ptr, i32, i32 }

%Val = type { ptr, ptr }

%BinOp = type { ptr, ptr, i32 }

%LibcDecl = type { ptr, ptr, i32, i32, i32, i32, i32, i32, i32 }

%Vec = type { ptr, i32, i32 }

@.str.0 = private unnamed_addr constant [13 x i8] c"arena malloc\00", align 1
@.str.1 = private unnamed_addr constant [27 x i8] c"nucleusc: arena exhausted\0A\00", align 1
@.str.2 = private unnamed_addr constant [18 x i8] c"%s:%d: error: %s\0A\00", align 1
@.str.3 = private unnamed_addr constant [28 x i8] c"unterminated string literal\00", align 1
@.str.4 = private unnamed_addr constant [19 x i8] c"unknown escape \5C%c\00", align 1
@.str.5 = private unnamed_addr constant [24 x i8] c"string literal too long\00", align 1
@.str.6 = private unnamed_addr constant [25 x i8] c"integer literal too long\00", align 1
@.str.7 = private unnamed_addr constant [13 x i8] c"unexpected )\00", align 1
@.str.8 = private unnamed_addr constant [24 x i8] c"unexpected end of input\00", align 1
@.str.9 = private unnamed_addr constant [18 x i8] c"unterminated list\00", align 1
@.str.10 = private unnamed_addr constant [5 x i8] c"void\00", align 1
@.str.11 = private unnamed_addr constant [3 x i8] c"i1\00", align 1
@.str.12 = private unnamed_addr constant [3 x i8] c"i8\00", align 1
@.str.13 = private unnamed_addr constant [4 x i8] c"i16\00", align 1
@.str.14 = private unnamed_addr constant [4 x i8] c"i32\00", align 1
@.str.15 = private unnamed_addr constant [4 x i8] c"i64\00", align 1
@.str.16 = private unnamed_addr constant [4 x i8] c"ptr\00", align 1
@.str.17 = private unnamed_addr constant [5 x i8] c"<fn>\00", align 1
@.str.18 = private unnamed_addr constant [5 x i8] c"%%%s\00", align 1
@.str.19 = private unnamed_addr constant [2 x i8] c"?\00", align 1
@.str.20 = private unnamed_addr constant [28 x i8] c"nucleusc: too many structs\0A\00", align 1
@.str.21 = private unnamed_addr constant [4 x i8] c"int\00", align 1
@.str.22 = private unnamed_addr constant [3 x i8] c"i1\00", align 1
@.str.23 = private unnamed_addr constant [3 x i8] c"i8\00", align 1
@.str.24 = private unnamed_addr constant [4 x i8] c"i16\00", align 1
@.str.25 = private unnamed_addr constant [4 x i8] c"i32\00", align 1
@.str.26 = private unnamed_addr constant [4 x i8] c"i64\00", align 1
@.str.27 = private unnamed_addr constant [5 x i8] c"bool\00", align 1
@.str.28 = private unnamed_addr constant [4 x i8] c"ptr\00", align 1
@.str.29 = private unnamed_addr constant [5 x i8] c"void\00", align 1
@.str.30 = private unnamed_addr constant [17 x i8] c"unknown type: %s\00", align 1
@.str.31 = private unnamed_addr constant [7 x i8] c"malloc\00", align 1
@.str.32 = private unnamed_addr constant [6 x i8] c"%%t%d\00", align 1
@.str.33 = private unnamed_addr constant [4 x i8] c"%ld\00", align 1
@.str.34 = private unnamed_addr constant [69 x i8] c"  %s = getelementptr inbounds [%d x i8], ptr @.str.%d, i64 0, i64 0\0A\00", align 1
@.str.35 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.36 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.37 = private unnamed_addr constant [5 x i8] c"true\00", align 1
@.str.38 = private unnamed_addr constant [2 x i8] c"1\00", align 1
@.str.39 = private unnamed_addr constant [6 x i8] c"false\00", align 1
@.str.40 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.41 = private unnamed_addr constant [14 x i8] c"undefined: %s\00", align 1
@.str.42 = private unnamed_addr constant [34 x i8] c"cannot use function '%s' as value\00", align 1
@.str.43 = private unnamed_addr constant [34 x i8] c"  %s = load %s, ptr %s, align %d\0A\00", align 1
@.str.44 = private unnamed_addr constant [2 x i8] c"+\00", align 1
@.str.45 = private unnamed_addr constant [8 x i8] c"add nsw\00", align 1
@.str.46 = private unnamed_addr constant [2 x i8] c"-\00", align 1
@.str.47 = private unnamed_addr constant [8 x i8] c"sub nsw\00", align 1
@.str.48 = private unnamed_addr constant [2 x i8] c"*\00", align 1
@.str.49 = private unnamed_addr constant [8 x i8] c"mul nsw\00", align 1
@.str.50 = private unnamed_addr constant [2 x i8] c"/\00", align 1
@.str.51 = private unnamed_addr constant [5 x i8] c"sdiv\00", align 1
@.str.52 = private unnamed_addr constant [2 x i8] c"%\00", align 1
@.str.53 = private unnamed_addr constant [5 x i8] c"srem\00", align 1
@.str.54 = private unnamed_addr constant [8 x i8] c"bit-and\00", align 1
@.str.55 = private unnamed_addr constant [4 x i8] c"and\00", align 1
@.str.56 = private unnamed_addr constant [7 x i8] c"bit-or\00", align 1
@.str.57 = private unnamed_addr constant [3 x i8] c"or\00", align 1
@.str.58 = private unnamed_addr constant [8 x i8] c"bit-xor\00", align 1
@.str.59 = private unnamed_addr constant [4 x i8] c"xor\00", align 1
@.str.60 = private unnamed_addr constant [8 x i8] c"bit-shl\00", align 1
@.str.61 = private unnamed_addr constant [4 x i8] c"shl\00", align 1
@.str.62 = private unnamed_addr constant [8 x i8] c"bit-shr\00", align 1
@.str.63 = private unnamed_addr constant [5 x i8] c"ashr\00", align 1
@.str.64 = private unnamed_addr constant [2 x i8] c"=\00", align 1
@.str.65 = private unnamed_addr constant [8 x i8] c"icmp eq\00", align 1
@.str.66 = private unnamed_addr constant [3 x i8] c"!=\00", align 1
@.str.67 = private unnamed_addr constant [8 x i8] c"icmp ne\00", align 1
@.str.68 = private unnamed_addr constant [2 x i8] c"<\00", align 1
@.str.69 = private unnamed_addr constant [9 x i8] c"icmp slt\00", align 1
@.str.70 = private unnamed_addr constant [3 x i8] c"<=\00", align 1
@.str.71 = private unnamed_addr constant [9 x i8] c"icmp sle\00", align 1
@.str.72 = private unnamed_addr constant [2 x i8] c">\00", align 1
@.str.73 = private unnamed_addr constant [9 x i8] c"icmp sgt\00", align 1
@.str.74 = private unnamed_addr constant [3 x i8] c">=\00", align 1
@.str.75 = private unnamed_addr constant [9 x i8] c"icmp sge\00", align 1
@.str.76 = private unnamed_addr constant [18 x i8] c"%s expects 2 args\00", align 1
@.str.77 = private unnamed_addr constant [22 x i8] c"  %s = %s ptr %s, %s\0A\00", align 1
@.str.78 = private unnamed_addr constant [28 x i8] c"%s expects integer operands\00", align 1
@.str.79 = private unnamed_addr constant [25 x i8] c"%s operand type mismatch\00", align 1
@.str.80 = private unnamed_addr constant [21 x i8] c"  %s = %s %s %s, %s\0A\00", align 1
@.str.81 = private unnamed_addr constant [20 x i8] c"cast expects 2 args\00", align 1
@.str.82 = private unnamed_addr constant [35 x i8] c"cast: target type must be a symbol\00", align 1
@.str.83 = private unnamed_addr constant [6 x i8] c"trunc\00", align 1
@.str.84 = private unnamed_addr constant [5 x i8] c"sext\00", align 1
@.str.85 = private unnamed_addr constant [9 x i8] c"inttoptr\00", align 1
@.str.86 = private unnamed_addr constant [9 x i8] c"ptrtoint\00", align 1
@.str.87 = private unnamed_addr constant [29 x i8] c"cast: unsupported conversion\00", align 1
@.str.88 = private unnamed_addr constant [23 x i8] c"  %s = %s %s %s to %s\0A\00", align 1
@.str.89 = private unnamed_addr constant [17 x i8] c". expects 2 args\00", align 1
@.str.90 = private unnamed_addr constant [37 x i8] c".: operand must be pointer to struct\00", align 1
@.str.91 = private unnamed_addr constant [29 x i8] c".: field name must be symbol\00", align 1
@.str.92 = private unnamed_addr constant [32 x i8] c".: no field '%s' on struct '%s'\00", align 1
@.str.93 = private unnamed_addr constant [59 x i8] c"  %s = getelementptr inbounds %%%s, ptr %s, i32 0, i32 %d\0A\00", align 1
@.str.94 = private unnamed_addr constant [34 x i8] c"  %s = load %s, ptr %s, align %d\0A\00", align 1
@.str.95 = private unnamed_addr constant [21 x i8] c".set! expects 3 args\00", align 1
@.str.96 = private unnamed_addr constant [41 x i8] c".set!: operand must be pointer to struct\00", align 1
@.str.97 = private unnamed_addr constant [33 x i8] c".set!: field name must be symbol\00", align 1
@.str.98 = private unnamed_addr constant [36 x i8] c".set!: no field '%s' on struct '%s'\00", align 1
@.str.99 = private unnamed_addr constant [36 x i8] c".set!: type mismatch for field '%s'\00", align 1
@.str.100 = private unnamed_addr constant [59 x i8] c"  %s = getelementptr inbounds %%%s, ptr %s, i32 0, i32 %d\0A\00", align 1
@.str.101 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.102 = private unnamed_addr constant [21 x i8] c"sizeof expects 1 arg\00", align 1
@.str.103 = private unnamed_addr constant [30 x i8] c"sizeof: arg must be type name\00", align 1
@.str.104 = private unnamed_addr constant [42 x i8] c"  %s = getelementptr %s, ptr null, i32 1\0A\00", align 1
@.str.105 = private unnamed_addr constant [31 x i8] c"  %s = ptrtoint ptr %s to i64\0A\00", align 1
@.str.106 = private unnamed_addr constant [27 x i8] c"alloca expects 1 or 2 args\00", align 1
@.str.107 = private unnamed_addr constant [36 x i8] c"alloca: first arg must be type name\00", align 1
@.str.108 = private unnamed_addr constant [36 x i8] c"  %s = alloca %s, i32 %s, align %d\0A\00", align 1
@.str.109 = private unnamed_addr constant [28 x i8] c"  %s = alloca %s, align %d\0A\00", align 1
@.str.110 = private unnamed_addr constant [20 x i8] c"aref expects 2 args\00", align 1
@.str.111 = private unnamed_addr constant [36 x i8] c"aref: operand must be typed pointer\00", align 1
@.str.112 = private unnamed_addr constant [28 x i8] c"aref: index must be integer\00", align 1
@.str.113 = private unnamed_addr constant [26 x i8] c"  %s = sext %s %s to i64\0A\00", align 1
@.str.114 = private unnamed_addr constant [50 x i8] c"  %s = getelementptr inbounds %s, ptr %s, i64 %s\0A\00", align 1
@.str.115 = private unnamed_addr constant [34 x i8] c"  %s = load %s, ptr %s, align %d\0A\00", align 1
@.str.116 = private unnamed_addr constant [21 x i8] c"aset! expects 3 args\00", align 1
@.str.117 = private unnamed_addr constant [37 x i8] c"aset!: operand must be typed pointer\00", align 1
@.str.118 = private unnamed_addr constant [29 x i8] c"aset!: index must be integer\00", align 1
@.str.119 = private unnamed_addr constant [26 x i8] c"  %s = sext %s %s to i64\0A\00", align 1
@.str.120 = private unnamed_addr constant [27 x i8] c"aset!: value type mismatch\00", align 1
@.str.121 = private unnamed_addr constant [50 x i8] c"  %s = getelementptr inbounds %s, ptr %s, i64 %s\0A\00", align 1
@.str.122 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.123 = private unnamed_addr constant [19 x i8] c"char expects 1 arg\00", align 1
@.str.124 = private unnamed_addr constant [37 x i8] c"char: arg must be single-char string\00", align 1
@.str.125 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.126 = private unnamed_addr constant [22 x i8] c"addr-of expects 1 arg\00", align 1
@.str.127 = private unnamed_addr constant [31 x i8] c"addr-of: target must be symbol\00", align 1
@.str.128 = private unnamed_addr constant [30 x i8] c"addr-of: undefined local '%s'\00", align 1
@.str.129 = private unnamed_addr constant [20 x i8] c"deref expects 1 arg\00", align 1
@.str.130 = private unnamed_addr constant [37 x i8] c"deref: operand must be typed pointer\00", align 1
@.str.131 = private unnamed_addr constant [34 x i8] c"  %s = load %s, ptr %s, align %d\0A\00", align 1
@.str.132 = private unnamed_addr constant [24 x i8] c"ptr-set! expects 2 args\00", align 1
@.str.133 = private unnamed_addr constant [40 x i8] c"ptr-set!: operand must be typed pointer\00", align 1
@.str.134 = private unnamed_addr constant [30 x i8] c"ptr-set!: value type mismatch\00", align 1
@.str.135 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.136 = private unnamed_addr constant [20 x i8] c"ptr+ expects 2 args\00", align 1
@.str.137 = private unnamed_addr constant [36 x i8] c"ptr+: operand must be typed pointer\00", align 1
@.str.138 = private unnamed_addr constant [29 x i8] c"ptr+: offset must be integer\00", align 1
@.str.139 = private unnamed_addr constant [26 x i8] c"  %s = sext %s %s to i64\0A\00", align 1
@.str.140 = private unnamed_addr constant [50 x i8] c"  %s = getelementptr inbounds %s, ptr %s, i64 %s\0A\00", align 1
@.str.141 = private unnamed_addr constant [18 x i8] c"not expects 1 arg\00", align 1
@.str.142 = private unnamed_addr constant [23 x i8] c"not expects i1 operand\00", align 1
@.str.143 = private unnamed_addr constant [21 x i8] c"  %s = xor i1 %s, 1\0A\00", align 1
@.str.144 = private unnamed_addr constant [3 x i8] c"or\00", align 1
@.str.145 = private unnamed_addr constant [4 x i8] c"and\00", align 1
@.str.146 = private unnamed_addr constant [18 x i8] c"%s expects 2 args\00", align 1
@.str.147 = private unnamed_addr constant [9 x i8] c"%s.rhs%d\00", align 1
@.str.148 = private unnamed_addr constant [9 x i8] c"%s.end%d\00", align 1
@.str.149 = private unnamed_addr constant [11 x i8] c"%%%s.val%d\00", align 1
@.str.150 = private unnamed_addr constant [27 x i8] c"  %s = alloca i1, align 1\0A\00", align 1
@.str.151 = private unnamed_addr constant [23 x i8] c"%s expects i1 operands\00", align 1
@.str.152 = private unnamed_addr constant [32 x i8] c"  store i1 %s, ptr %s, align 1\0A\00", align 1
@.str.153 = private unnamed_addr constant [36 x i8] c"  br i1 %s, label %%%s, label %%%s\0A\00", align 1
@.str.154 = private unnamed_addr constant [36 x i8] c"  br i1 %s, label %%%s, label %%%s\0A\00", align 1
@.str.155 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.156 = private unnamed_addr constant [23 x i8] c"%s expects i1 operands\00", align 1
@.str.157 = private unnamed_addr constant [32 x i8] c"  store i1 %s, ptr %s, align 1\0A\00", align 1
@.str.158 = private unnamed_addr constant [17 x i8] c"  br label %%%s\0A\00", align 1
@.str.159 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.160 = private unnamed_addr constant [33 x i8] c"  %s = load i1, ptr %s, align 1\0A\00", align 1
@.str.161 = private unnamed_addr constant [1 x i8] c"\00", align 1
@.str.162 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.163 = private unnamed_addr constant [8 x i8] c"%s%s %s\00", align 1
@.str.164 = private unnamed_addr constant [19 x i8] c"not a function: %s\00", align 1
@.str.165 = private unnamed_addr constant [5 x i8] c"%s (\00", align 1
@.str.166 = private unnamed_addr constant [1 x i8] c"\00", align 1
@.str.167 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.168 = private unnamed_addr constant [5 x i8] c"%s%s\00", align 1
@.str.169 = private unnamed_addr constant [1 x i8] c"\00", align 1
@.str.170 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.171 = private unnamed_addr constant [7 x i8] c"%s...)\00", align 1
@.str.172 = private unnamed_addr constant [18 x i8] c"  call %s %s(%s)\0A\00", align 1
@.str.173 = private unnamed_addr constant [23 x i8] c"  %s = call %s %s(%s)\0A\00", align 1
@.str.174 = private unnamed_addr constant [18 x i8] c"  call %s %s(%s)\0A\00", align 1
@.str.175 = private unnamed_addr constant [23 x i8] c"  %s = call %s %s(%s)\0A\00", align 1
@.str.176 = private unnamed_addr constant [12 x i8] c"  ret void\0A\00", align 1
@.str.177 = private unnamed_addr constant [27 x i8] c"return expects 0 or 1 args\00", align 1
@.str.178 = private unnamed_addr constant [13 x i8] c"  ret %s %s\0A\00", align 1
@.str.179 = private unnamed_addr constant [14 x i8] c"let: bad form\00", align 1
@.str.180 = private unnamed_addr constant [31 x i8] c"let: binding list must be even\00", align 1
@.str.181 = private unnamed_addr constant [33 x i8] c"let: binding name must be symbol\00", align 1
@.str.182 = private unnamed_addr constant [27 x i8] c"let: missing :type on '%s'\00", align 1
@.str.183 = private unnamed_addr constant [13 x i8] c"%%%s.addr.%d\00", align 1
@.str.184 = private unnamed_addr constant [28 x i8] c"  %s = alloca %s, align %d\0A\00", align 1
@.str.185 = private unnamed_addr constant [33 x i8] c"let: init type mismatch for '%s'\00", align 1
@.str.186 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.187 = private unnamed_addr constant [35 x i8] c"cond: expects pairs of (test body)\00", align 1
@.str.188 = private unnamed_addr constant [11 x i8] c"cond.end%d\00", align 1
@.str.189 = private unnamed_addr constant [15 x i8] c"cond.then%d.%d\00", align 1
@.str.190 = private unnamed_addr constant [15 x i8] c"cond.test%d.%d\00", align 1
@.str.191 = private unnamed_addr constant [22 x i8] c"cond: test must be i1\00", align 1
@.str.192 = private unnamed_addr constant [36 x i8] c"  br i1 %s, label %%%s, label %%%s\0A\00", align 1
@.str.193 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.194 = private unnamed_addr constant [17 x i8] c"  br label %%%s\0A\00", align 1
@.str.195 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.196 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.197 = private unnamed_addr constant [25 x i8] c"while: missing condition\00", align 1
@.str.198 = private unnamed_addr constant [13 x i8] c"while.cond%d\00", align 1
@.str.199 = private unnamed_addr constant [13 x i8] c"while.body%d\00", align 1
@.str.200 = private unnamed_addr constant [12 x i8] c"while.end%d\00", align 1
@.str.201 = private unnamed_addr constant [17 x i8] c"  br label %%%s\0A\00", align 1
@.str.202 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.203 = private unnamed_addr constant [27 x i8] c"while condition must be i1\00", align 1
@.str.204 = private unnamed_addr constant [36 x i8] c"  br i1 %s, label %%%s, label %%%s\0A\00", align 1
@.str.205 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.206 = private unnamed_addr constant [17 x i8] c"  br label %%%s\0A\00", align 1
@.str.207 = private unnamed_addr constant [5 x i8] c"%s:\0A\00", align 1
@.str.208 = private unnamed_addr constant [20 x i8] c"set! expects 2 args\00", align 1
@.str.209 = private unnamed_addr constant [28 x i8] c"set!: target must be symbol\00", align 1
@.str.210 = private unnamed_addr constant [27 x i8] c"set!: undefined local '%s'\00", align 1
@.str.211 = private unnamed_addr constant [29 x i8] c"set!: type mismatch for '%s'\00", align 1
@.str.212 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.213 = private unnamed_addr constant [19 x i8] c"inc! expects 1 arg\00", align 1
@.str.214 = private unnamed_addr constant [28 x i8] c"inc!: target must be symbol\00", align 1
@.str.215 = private unnamed_addr constant [27 x i8] c"inc!: undefined local '%s'\00", align 1
@.str.216 = private unnamed_addr constant [22 x i8] c"inc!: must be integer\00", align 1
@.str.217 = private unnamed_addr constant [34 x i8] c"  %s = load %s, ptr %s, align %d\0A\00", align 1
@.str.218 = private unnamed_addr constant [25 x i8] c"  %s = add nsw %s %s, 1\0A\00", align 1
@.str.219 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.220 = private unnamed_addr constant [11 x i8] c"empty list\00", align 1
@.str.221 = private unnamed_addr constant [25 x i8] c"list head must be symbol\00", align 1
@.str.222 = private unnamed_addr constant [7 x i8] c"return\00", align 1
@.str.223 = private unnamed_addr constant [3 x i8] c"do\00", align 1
@.str.224 = private unnamed_addr constant [4 x i8] c"let\00", align 1
@.str.225 = private unnamed_addr constant [5 x i8] c"cond\00", align 1
@.str.226 = private unnamed_addr constant [6 x i8] c"while\00", align 1
@.str.227 = private unnamed_addr constant [5 x i8] c"set!\00", align 1
@.str.228 = private unnamed_addr constant [5 x i8] c"inc!\00", align 1
@.str.229 = private unnamed_addr constant [4 x i8] c"not\00", align 1
@.str.230 = private unnamed_addr constant [4 x i8] c"and\00", align 1
@.str.231 = private unnamed_addr constant [3 x i8] c"or\00", align 1
@.str.232 = private unnamed_addr constant [5 x i8] c"cast\00", align 1
@.str.233 = private unnamed_addr constant [8 x i8] c"addr-of\00", align 1
@.str.234 = private unnamed_addr constant [6 x i8] c"deref\00", align 1
@.str.235 = private unnamed_addr constant [9 x i8] c"ptr-set!\00", align 1
@.str.236 = private unnamed_addr constant [5 x i8] c"ptr+\00", align 1
@.str.237 = private unnamed_addr constant [2 x i8] c".\00", align 1
@.str.238 = private unnamed_addr constant [6 x i8] c".set!\00", align 1
@.str.239 = private unnamed_addr constant [7 x i8] c"sizeof\00", align 1
@.str.240 = private unnamed_addr constant [7 x i8] c"alloca\00", align 1
@.str.241 = private unnamed_addr constant [5 x i8] c"char\00", align 1
@.str.242 = private unnamed_addr constant [5 x i8] c"aref\00", align 1
@.str.243 = private unnamed_addr constant [6 x i8] c"aset!\00", align 1
@.str.244 = private unnamed_addr constant [12 x i8] c"unknown: %s\00", align 1
@.str.245 = private unnamed_addr constant [39 x i8] c"defvar: expects name and optional init\00", align 1
@.str.246 = private unnamed_addr constant [28 x i8] c"defvar: name must be symbol\00", align 1
@.str.247 = private unnamed_addr constant [30 x i8] c"defvar: missing :type on '%s'\00", align 1
@.str.248 = private unnamed_addr constant [4 x i8] c"@%s\00", align 1
@.str.249 = private unnamed_addr constant [37 x i8] c"defvar: init must be integer literal\00", align 1
@.str.250 = private unnamed_addr constant [31 x i8] c"%s = global %s %ld, align %d\0A\0A\00", align 1
@.str.251 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.252 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.253 = private unnamed_addr constant [30 x i8] c"%s = global %s %s, align %d\0A\0A\00", align 1
@.str.254 = private unnamed_addr constant [33 x i8] c"defconst: expects name and value\00", align 1
@.str.255 = private unnamed_addr constant [30 x i8] c"defconst: name must be symbol\00", align 1
@.str.256 = private unnamed_addr constant [40 x i8] c"defconst: value must be integer literal\00", align 1
@.str.257 = private unnamed_addr constant [4 x i8] c"%ld\00", align 1
@.str.258 = private unnamed_addr constant [22 x i8] c"defenum: missing name\00", align 1
@.str.259 = private unnamed_addr constant [30 x i8] c"defenum: value must be symbol\00", align 1
@.str.260 = private unnamed_addr constant [3 x i8] c"%d\00", align 1
@.str.261 = private unnamed_addr constant [24 x i8] c"defstruct: missing name\00", align 1
@.str.262 = private unnamed_addr constant [31 x i8] c"defstruct: name must be symbol\00", align 1
@.str.263 = private unnamed_addr constant [38 x i8] c"defstruct: field must be typed symbol\00", align 1
@.str.264 = private unnamed_addr constant [36 x i8] c"defstruct: field '%s' missing :type\00", align 1
@.str.265 = private unnamed_addr constant [15 x i8] c"%%%s = type { \00", align 1
@.str.266 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.267 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.268 = private unnamed_addr constant [5 x i8] c" }\0A\0A\00", align 1
@.str.269 = private unnamed_addr constant [26 x i8] c"extern: expects name:type\00", align 1
@.str.270 = private unnamed_addr constant [30 x i8] c"extern: missing :type on '%s'\00", align 1
@.str.271 = private unnamed_addr constant [4 x i8] c"@%s\00", align 1
@.str.272 = private unnamed_addr constant [26 x i8] c"%s = external global %s\0A\0A\00", align 1
@.str.273 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.274 = private unnamed_addr constant [7 x i8] c"printf\00", align 1
@.str.275 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.276 = private unnamed_addr constant [8 x i8] c"fprintf\00", align 1
@.str.277 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.278 = private unnamed_addr constant [9 x i8] c"snprintf\00", align 1
@.str.279 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.280 = private unnamed_addr constant [6 x i8] c"fputc\00", align 1
@.str.281 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.282 = private unnamed_addr constant [6 x i8] c"fputs\00", align 1
@.str.283 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.284 = private unnamed_addr constant [6 x i8] c"fopen\00", align 1
@.str.285 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.286 = private unnamed_addr constant [7 x i8] c"fclose\00", align 1
@.str.287 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.288 = private unnamed_addr constant [6 x i8] c"fread\00", align 1
@.str.289 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.290 = private unnamed_addr constant [7 x i8] c"fwrite\00", align 1
@.str.291 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.292 = private unnamed_addr constant [6 x i8] c"fseek\00", align 1
@.str.293 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.294 = private unnamed_addr constant [6 x i8] c"ftell\00", align 1
@.str.295 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.296 = private unnamed_addr constant [7 x i8] c"rewind\00", align 1
@.str.297 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.298 = private unnamed_addr constant [7 x i8] c"perror\00", align 1
@.str.299 = private unnamed_addr constant [6 x i8] c"stdio\00", align 1
@.str.300 = private unnamed_addr constant [15 x i8] c"open_memstream\00", align 1
@.str.301 = private unnamed_addr constant [7 x i8] c"stdlib\00", align 1
@.str.302 = private unnamed_addr constant [7 x i8] c"malloc\00", align 1
@.str.303 = private unnamed_addr constant [7 x i8] c"stdlib\00", align 1
@.str.304 = private unnamed_addr constant [8 x i8] c"realloc\00", align 1
@.str.305 = private unnamed_addr constant [7 x i8] c"stdlib\00", align 1
@.str.306 = private unnamed_addr constant [5 x i8] c"free\00", align 1
@.str.307 = private unnamed_addr constant [7 x i8] c"stdlib\00", align 1
@.str.308 = private unnamed_addr constant [5 x i8] c"exit\00", align 1
@.str.309 = private unnamed_addr constant [7 x i8] c"stdlib\00", align 1
@.str.310 = private unnamed_addr constant [7 x i8] c"strtol\00", align 1
@.str.311 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.312 = private unnamed_addr constant [7 x i8] c"memcpy\00", align 1
@.str.313 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.314 = private unnamed_addr constant [7 x i8] c"memset\00", align 1
@.str.315 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.316 = private unnamed_addr constant [7 x i8] c"memcmp\00", align 1
@.str.317 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.318 = private unnamed_addr constant [7 x i8] c"strlen\00", align 1
@.str.319 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.320 = private unnamed_addr constant [7 x i8] c"strcmp\00", align 1
@.str.321 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.322 = private unnamed_addr constant [8 x i8] c"strncmp\00", align 1
@.str.323 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.324 = private unnamed_addr constant [7 x i8] c"strchr\00", align 1
@.str.325 = private unnamed_addr constant [7 x i8] c"string\00", align 1
@.str.326 = private unnamed_addr constant [8 x i8] c"strndup\00", align 1
@.str.327 = private unnamed_addr constant [6 x i8] c"ctype\00", align 1
@.str.328 = private unnamed_addr constant [8 x i8] c"isspace\00", align 1
@.str.329 = private unnamed_addr constant [6 x i8] c"ctype\00", align 1
@.str.330 = private unnamed_addr constant [8 x i8] c"isdigit\00", align 1
@.str.331 = private unnamed_addr constant [28 x i8] c"include: expects one symbol\00", align 1
@.str.332 = private unnamed_addr constant [4 x i8] c"@%s\00", align 1
@.str.333 = private unnamed_addr constant [16 x i8] c"declare %s @%s(\00", align 1
@.str.334 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.335 = private unnamed_addr constant [3 x i8] c"%s\00", align 1
@.str.336 = private unnamed_addr constant [1 x i8] c"\00", align 1
@.str.337 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.338 = private unnamed_addr constant [6 x i8] c"%s...\00", align 1
@.str.339 = private unnamed_addr constant [3 x i8] c")\0A\00", align 1
@.str.340 = private unnamed_addr constant [2 x i8] c"\0A\00", align 1
@.str.341 = private unnamed_addr constant [20 x i8] c"unknown include: %s\00", align 1
@.str.342 = private unnamed_addr constant [15 x i8] c"defn: bad form\00", align 1
@.str.343 = private unnamed_addr constant [26 x i8] c"defn: name must be symbol\00", align 1
@.str.344 = private unnamed_addr constant [26 x i8] c"defn: params must be list\00", align 1
@.str.345 = private unnamed_addr constant [28 x i8] c"defn: missing :type on '%s'\00", align 1
@.str.346 = private unnamed_addr constant [27 x i8] c"defn: param must be symbol\00", align 1
@.str.347 = private unnamed_addr constant [34 x i8] c"defn: missing :type on param '%s'\00", align 1
@.str.348 = private unnamed_addr constant [4 x i8] c"@%s\00", align 1
@.str.349 = private unnamed_addr constant [10 x i8] c"%%%s.addr\00", align 1
@.str.350 = private unnamed_addr constant [9 x i8] c"%%%s.arg\00", align 1
@.str.351 = private unnamed_addr constant [28 x i8] c"  %s = alloca %s, align %d\0A\00", align 1
@.str.352 = private unnamed_addr constant [33 x i8] c"  store %s %s, ptr %s, align %d\0A\00", align 1
@.str.353 = private unnamed_addr constant [12 x i8] c"  ret void\0A\00", align 1
@.str.354 = private unnamed_addr constant [2 x i8] c"0\00", align 1
@.str.355 = private unnamed_addr constant [5 x i8] c"null\00", align 1
@.str.356 = private unnamed_addr constant [13 x i8] c"  ret %s %s\0A\00", align 1
@.str.357 = private unnamed_addr constant [15 x i8] c"define %s @%s(\00", align 1
@.str.358 = private unnamed_addr constant [3 x i8] c", \00", align 1
@.str.359 = private unnamed_addr constant [12 x i8] c"%s %%%s.arg\00", align 1
@.str.360 = private unnamed_addr constant [5 x i8] c") {\0A\00", align 1
@.str.361 = private unnamed_addr constant [8 x i8] c"entry:\0A\00", align 1
@.str.362 = private unnamed_addr constant [4 x i8] c"}\0A\0A\00", align 1
@.str.363 = private unnamed_addr constant [54 x i8] c"@.str.%d = private unnamed_addr constant [%d x i8] c\22\00", align 1
@.str.364 = private unnamed_addr constant [6 x i8] c"\5C%02X\00", align 1
@.str.365 = private unnamed_addr constant [15 x i8] c"\5C00\22, align 1\0A\00", align 1
@.str.366 = private unnamed_addr constant [3 x i8] c"rb\00", align 1
@.str.367 = private unnamed_addr constant [6 x i8] c"fseek\00", align 1
@.str.368 = private unnamed_addr constant [6 x i8] c"ftell\00", align 1
@.str.369 = private unnamed_addr constant [7 x i8] c"malloc\00", align 1
@.str.370 = private unnamed_addr constant [28 x i8] c"usage: nucleusc <file.nuc>\0A\00", align 1
@.str.371 = private unnamed_addr constant [5 x i8] c"defn\00", align 1
@.str.372 = private unnamed_addr constant [4 x i8] c"@%s\00", align 1
@.str.373 = private unnamed_addr constant [53 x i8] c"top-level form must be a list starting with a symbol\00", align 1
@.str.374 = private unnamed_addr constant [9 x i8] c"defconst\00", align 1
@.str.375 = private unnamed_addr constant [8 x i8] c"defenum\00", align 1
@.str.376 = private unnamed_addr constant [7 x i8] c"defvar\00", align 1
@.str.377 = private unnamed_addr constant [10 x i8] c"defstruct\00", align 1
@.str.378 = private unnamed_addr constant [8 x i8] c"include\00", align 1
@.str.379 = private unnamed_addr constant [7 x i8] c"extern\00", align 1
@.str.380 = private unnamed_addr constant [5 x i8] c"defn\00", align 1
@.str.381 = private unnamed_addr constant [27 x i8] c"unknown top-level form: %s\00", align 1
@.str.382 = private unnamed_addr constant [19 x i8] c"; ModuleID = '%s'\0A\00", align 1
@.str.383 = private unnamed_addr constant [24 x i8] c"source_filename = \22%s\22\0A\00", align 1
@.str.384 = private unnamed_addr constant [40 x i8] c"target triple = \22x86_64-pc-linux-gnu\22\0A\0A\00", align 1

declare i32 @printf(ptr, ...)
declare i32 @fprintf(ptr, ptr, ...)
declare i32 @snprintf(ptr, i64, ptr, ...)
declare i32 @fputc(i32, ptr)
declare i32 @fputs(ptr, ptr)
declare ptr @fopen(ptr, ptr)
declare i32 @fclose(ptr)
declare i64 @fread(ptr, i64, i64, ptr)
declare i64 @fwrite(ptr, i64, i64, ptr)
declare i32 @fseek(ptr, i64, i32)
declare i64 @ftell(ptr)
declare void @rewind(ptr)
declare void @perror(ptr)
declare ptr @open_memstream(ptr, ptr)

declare ptr @malloc(i64)
declare ptr @realloc(ptr, i64)
declare void @free(ptr)
declare void @exit(i32)
declare i64 @strtol(ptr, ptr, i32)

declare ptr @memcpy(ptr, ptr, i64)
declare ptr @memset(ptr, i32, i64)
declare i32 @memcmp(ptr, ptr, i64)
declare i64 @strlen(ptr)
declare i32 @strcmp(ptr, ptr)
declare i32 @strncmp(ptr, ptr, i64)
declare ptr @strchr(ptr, i32)
declare ptr @strndup(ptr, i64)

declare i32 @isspace(i32)
declare i32 @isdigit(i32)

@stderr = external global ptr

@stdout = external global ptr

@g-arena = global ptr null, align 8

@g-arena-used = global i64 0, align 8

@g-source-path = global ptr null, align 8

@g-src = global ptr null, align 8

@g-pos = global i64 0, align 8

@g-line = global i32 1, align 4

@g-peek = global ptr null, align 8

@g-peek-valid = global i32 0, align 4

@ty-void = global ptr null, align 8

@ty-i1 = global ptr null, align 8

@ty-i8 = global ptr null, align 8

@ty-i16 = global ptr null, align 8

@ty-i32 = global ptr null, align 8

@ty-i64 = global ptr null, align 8

@ty-ptr = global ptr null, align 8

@g-structs = global ptr null, align 8

@g-structs-len = global i32 0, align 4

@g-globals = global ptr null, align 8

@g-strs = global ptr null, align 8

@g-strs-len = global i32 0, align 4

@g-strs-cap = global i32 0, align 4

@g-tmp = global i32 0, align 4

@g-label = global i32 0, align 4

@g-entry-stream = global ptr null, align 8

@g-entry-bufp = global ptr null, align 8

@g-entry-sizep = global i64 0, align 8

@g-body-stream = global ptr null, align 8

@g-body-bufp = global ptr null, align 8

@g-body-sizep = global i64 0, align 8

@g-block-term = global i32 0, align 4

@g-out = global ptr null, align 8

@g-binops = global ptr null, align 8

@g-num-binops = global i32 0, align 4

@g-libc = global ptr null, align 8

@g-num-libc = global i32 0, align 4

define void @arena-init() {
entry:
  %t0 = sext i32 16777216 to i64
  %t1 = call ptr @malloc(i64 %t0)
  store ptr %t1, ptr @g-arena, align 8
  %t2 = load ptr, ptr @g-arena, align 8
  %t3 = icmp eq ptr %t2, null
  br i1 %t3, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t4 = getelementptr inbounds [13 x i8], ptr @.str.0, i64 0, i64 0
  call void @perror(ptr %t4)
  call void @exit(i32 1)
  br label %cond.end0
cond.end0:
  %t5 = sext i32 0 to i64
  store i64 %t5, ptr @g-arena-used, align 8
  ret void
}

define ptr @arena-alloc(i64 %n.arg) {
entry:
  %n.addr = alloca i64, align 8
  store i64 %n.arg, ptr %n.addr, align 8
  %p.addr.13 = alloca ptr, align 8
  %t0 = load i64, ptr %n.addr, align 8
  %t1 = sext i32 7 to i64
  %t2 = add nsw i64 %t0, %t1
  %t3 = sext i32 -8 to i64
  %t4 = and i64 %t2, %t3
  store i64 %t4, ptr %n.addr, align 8
  %t5 = load i64, ptr @g-arena-used, align 8
  %t6 = load i64, ptr %n.addr, align 8
  %t7 = add nsw i64 %t5, %t6
  %t8 = sext i32 16777216 to i64
  %t9 = icmp sgt i64 %t7, %t8
  br i1 %t9, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t10 = load ptr, ptr @stderr, align 8
  %t11 = getelementptr inbounds [27 x i8], ptr @.str.1, i64 0, i64 0
  %t12 = call i32 (ptr, ptr, ...) @fprintf(ptr %t10, ptr %t11)
  call void @exit(i32 1)
  br label %cond.end0
cond.end0:
  %t14 = load ptr, ptr @g-arena, align 8
  %t15 = load i64, ptr @g-arena-used, align 8
  %t16 = getelementptr inbounds i8, ptr %t14, i64 %t15
  store ptr %t16, ptr %p.addr.13, align 8
  %t17 = load i64, ptr @g-arena-used, align 8
  %t18 = load i64, ptr %n.addr, align 8
  %t19 = add nsw i64 %t17, %t18
  store i64 %t19, ptr @g-arena-used, align 8
  %t20 = load ptr, ptr %p.addr.13, align 8
  %t21 = load i64, ptr %n.addr, align 8
  %t22 = call ptr @memset(ptr %t20, i32 0, i64 %t21)
  %t23 = load ptr, ptr %p.addr.13, align 8
  ret ptr %t23
}

define ptr @arena-strndup(ptr %s.arg, i64 %n.arg) {
entry:
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %n.addr = alloca i64, align 8
  store i64 %n.arg, ptr %n.addr, align 8
  %p.addr.0 = alloca ptr, align 8
  %t1 = load i64, ptr %n.addr, align 8
  %t2 = sext i32 1 to i64
  %t3 = add nsw i64 %t1, %t2
  %t4 = call ptr @arena-alloc(i64 %t3)
  store ptr %t4, ptr %p.addr.0, align 8
  %t5 = load ptr, ptr %p.addr.0, align 8
  %t6 = load ptr, ptr %s.addr, align 8
  %t7 = load i64, ptr %n.addr, align 8
  %t8 = call ptr @memcpy(ptr %t5, ptr %t6, i64 %t7)
  %t9 = load ptr, ptr %p.addr.0, align 8
  %t10 = load i64, ptr %n.addr, align 8
  %t11 = trunc i32 0 to i8
  %t12 = getelementptr inbounds i8, ptr %t9, i64 %t10
  store i8 %t11, ptr %t12, align 1
  %t13 = load ptr, ptr %p.addr.0, align 8
  ret ptr %t13
}

define ptr @arena-strdup(ptr %s.arg) {
entry:
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %t0 = load ptr, ptr %s.addr, align 8
  %t1 = load ptr, ptr %s.addr, align 8
  %t2 = call i64 @strlen(ptr %t1)
  %t3 = call ptr @arena-strndup(ptr %t0, i64 %t2)
  ret ptr %t3
}

define i64 @i64(i32 %n.arg) {
entry:
  %n.addr = alloca i32, align 4
  store i32 %n.arg, ptr %n.addr, align 4
  %t0 = load i32, ptr %n.addr, align 4
  %t1 = sext i32 %t0 to i64
  ret i64 %t1
}

define ptr @fmt-i32(ptr %fmt.arg, i32 %d.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %d.addr = alloca i32, align 4
  store i32 %d.arg, ptr %d.addr, align 4
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 256, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 256 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load i32, ptr %d.addr, align 4
  %t7 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, i32 %t6)
  store i32 %t7, ptr %n.addr.2, align 4
  %t8 = load ptr, ptr %buf.addr.0, align 8
  %t9 = load i32, ptr %n.addr.2, align 4
  %t10 = call i64 @i64(i32 %t9)
  %t11 = call ptr @arena-strndup(ptr %t8, i64 %t10)
  ret ptr %t11
}

define ptr @fmt-i32-i32(ptr %fmt.arg, i32 %a.arg, i32 %b.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %a.addr = alloca i32, align 4
  store i32 %a.arg, ptr %a.addr, align 4
  %b.addr = alloca i32, align 4
  store i32 %b.arg, ptr %b.addr, align 4
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 256, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 256 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load i32, ptr %a.addr, align 4
  %t7 = load i32, ptr %b.addr, align 4
  %t8 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, i32 %t6, i32 %t7)
  store i32 %t8, ptr %n.addr.2, align 4
  %t9 = load ptr, ptr %buf.addr.0, align 8
  %t10 = load i32, ptr %n.addr.2, align 4
  %t11 = call i64 @i64(i32 %t10)
  %t12 = call ptr @arena-strndup(ptr %t9, i64 %t11)
  ret ptr %t12
}

define ptr @fmt-i64(ptr %fmt.arg, i64 %d.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %d.addr = alloca i64, align 8
  store i64 %d.arg, ptr %d.addr, align 8
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 256, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 256 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load i64, ptr %d.addr, align 8
  %t7 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, i64 %t6)
  store i32 %t7, ptr %n.addr.2, align 4
  %t8 = load ptr, ptr %buf.addr.0, align 8
  %t9 = load i32, ptr %n.addr.2, align 4
  %t10 = call i64 @i64(i32 %t9)
  %t11 = call ptr @arena-strndup(ptr %t8, i64 %t10)
  ret ptr %t11
}

define ptr @fmt-s(ptr %fmt.arg, ptr %s.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 512, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 512 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load ptr, ptr %s.addr, align 8
  %t7 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, ptr %t6)
  store i32 %t7, ptr %n.addr.2, align 4
  %t8 = load ptr, ptr %buf.addr.0, align 8
  %t9 = load i32, ptr %n.addr.2, align 4
  %t10 = call i64 @i64(i32 %t9)
  %t11 = call ptr @arena-strndup(ptr %t8, i64 %t10)
  ret ptr %t11
}

define ptr @fmt-sd(ptr %fmt.arg, ptr %s.arg, i32 %d.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %d.addr = alloca i32, align 4
  store i32 %d.arg, ptr %d.addr, align 4
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 512, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 512 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load ptr, ptr %s.addr, align 8
  %t7 = load i32, ptr %d.addr, align 4
  %t8 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, ptr %t6, i32 %t7)
  store i32 %t8, ptr %n.addr.2, align 4
  %t9 = load ptr, ptr %buf.addr.0, align 8
  %t10 = load i32, ptr %n.addr.2, align 4
  %t11 = call i64 @i64(i32 %t10)
  %t12 = call ptr @arena-strndup(ptr %t9, i64 %t11)
  ret ptr %t12
}

define ptr @fmt-2s(ptr %fmt.arg, ptr %s1.arg, ptr %s2.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %s1.addr = alloca ptr, align 8
  store ptr %s1.arg, ptr %s1.addr, align 8
  %s2.addr = alloca ptr, align 8
  store ptr %s2.arg, ptr %s2.addr, align 8
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 512, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 512 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load ptr, ptr %s1.addr, align 8
  %t7 = load ptr, ptr %s2.addr, align 8
  %t8 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, ptr %t6, ptr %t7)
  store i32 %t8, ptr %n.addr.2, align 4
  %t9 = load ptr, ptr %buf.addr.0, align 8
  %t10 = load i32, ptr %n.addr.2, align 4
  %t11 = call i64 @i64(i32 %t10)
  %t12 = call ptr @arena-strndup(ptr %t9, i64 %t11)
  ret ptr %t12
}

define ptr @fmt-2s-i(ptr %fmt.arg, ptr %s1.arg, ptr %s2.arg, i32 %d.arg) {
entry:
  %fmt.addr = alloca ptr, align 8
  store ptr %fmt.arg, ptr %fmt.addr, align 8
  %s1.addr = alloca ptr, align 8
  store ptr %s1.arg, ptr %s1.addr, align 8
  %s2.addr = alloca ptr, align 8
  store ptr %s2.arg, ptr %s2.addr, align 8
  %d.addr = alloca i32, align 4
  store i32 %d.arg, ptr %d.addr, align 4
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i32, align 4
  %t1 = alloca i8, i32 512, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = load ptr, ptr %buf.addr.0, align 8
  %t4 = sext i32 512 to i64
  %t5 = load ptr, ptr %fmt.addr, align 8
  %t6 = load ptr, ptr %s1.addr, align 8
  %t7 = load ptr, ptr %s2.addr, align 8
  %t8 = load i32, ptr %d.addr, align 4
  %t9 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t3, i64 %t4, ptr %t5, ptr %t6, ptr %t7, i32 %t8)
  store i32 %t9, ptr %n.addr.2, align 4
  %t10 = load ptr, ptr %buf.addr.0, align 8
  %t11 = load i32, ptr %n.addr.2, align 4
  %t12 = call i64 @i64(i32 %t11)
  %t13 = call ptr @arena-strndup(ptr %t10, i64 %t12)
  ret ptr %t13
}

define ptr @alloc-tok() {
entry:
  %t0 = getelementptr %Tok, ptr null, i32 1
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = call ptr @arena-alloc(i64 %t1)
  ret ptr %t2
}

define ptr @alloc-node() {
entry:
  %t0 = getelementptr %Node, ptr null, i32 1
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = call ptr @arena-alloc(i64 %t1)
  ret ptr %t2
}

define ptr @alloc-type() {
entry:
  %t.addr.0 = alloca ptr, align 8
  %t1 = getelementptr %Type, ptr null, i32 1
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = call ptr @arena-alloc(i64 %t2)
  store ptr %t3, ptr %t.addr.0, align 8
  %t4 = load ptr, ptr %t.addr.0, align 8
  ret ptr %t4
}

define ptr @alloc-val(ptr %ty.arg, ptr %v.arg) {
entry:
  %ty.addr = alloca ptr, align 8
  store ptr %ty.arg, ptr %ty.addr, align 8
  %v.addr = alloca ptr, align 8
  store ptr %v.arg, ptr %v.addr, align 8
  %r.addr.0 = alloca ptr, align 8
  %t1 = getelementptr %Val, ptr null, i32 1
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = call ptr @arena-alloc(i64 %t2)
  store ptr %t3, ptr %r.addr.0, align 8
  %t4 = load ptr, ptr %r.addr.0, align 8
  %t5 = load ptr, ptr %ty.addr, align 8
  %t6 = getelementptr inbounds %Val, ptr %t4, i32 0, i32 0
  store ptr %t5, ptr %t6, align 8
  %t7 = load ptr, ptr %r.addr.0, align 8
  %t8 = load ptr, ptr %v.addr, align 8
  %t9 = getelementptr inbounds %Val, ptr %t7, i32 0, i32 1
  store ptr %t8, ptr %t9, align 8
  %t10 = load ptr, ptr %r.addr.0, align 8
  ret ptr %t10
}

define ptr @make-vec() {
entry:
  %t0 = getelementptr %Vec, ptr null, i32 1
  %t1 = ptrtoint ptr %t0 to i64
  %t2 = call ptr @arena-alloc(i64 %t1)
  ret ptr %t2
}

define void @vec-push(ptr %v.arg, ptr %item.arg) {
entry:
  %v.addr = alloca ptr, align 8
  store ptr %v.arg, ptr %v.addr, align 8
  %item.addr = alloca ptr, align 8
  store ptr %item.arg, ptr %item.addr, align 8
  %vv.addr.0 = alloca ptr, align 8
  %nc.addr.9 = alloca i32, align 4
  %nd.addr.18 = alloca ptr, align 8
  %t1 = load ptr, ptr %v.addr, align 8
  store ptr %t1, ptr %vv.addr.0, align 8
  %t2 = load ptr, ptr %vv.addr.0, align 8
  %t3 = getelementptr inbounds %Vec, ptr %t2, i32 0, i32 1
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %vv.addr.0, align 8
  %t6 = getelementptr inbounds %Vec, ptr %t5, i32 0, i32 2
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t4, %t7
  br i1 %t8, label %cond.then0.0, label %cond.end0
cond.then0.0:
  store i32 4, ptr %nc.addr.9, align 4
  %t10 = load ptr, ptr %vv.addr.0, align 8
  %t11 = getelementptr inbounds %Vec, ptr %t10, i32 0, i32 2
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t14 = load ptr, ptr %vv.addr.0, align 8
  %t15 = getelementptr inbounds %Vec, ptr %t14, i32 0, i32 2
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 2
  store i32 %t17, ptr %nc.addr.9, align 4
  br label %cond.end1
cond.end1:
  %t19 = load i32, ptr %nc.addr.9, align 4
  %t20 = call i64 @i64(i32 %t19)
  %t21 = call i64 @i64(i32 8)
  %t22 = mul nsw i64 %t20, %t21
  %t23 = call ptr @arena-alloc(i64 %t22)
  store ptr %t23, ptr %nd.addr.18, align 8
  %t24 = load ptr, ptr %vv.addr.0, align 8
  %t25 = getelementptr inbounds %Vec, ptr %t24, i32 0, i32 1
  %t26 = load i32, ptr %t25, align 4
  %t27 = icmp ne i32 %t26, 0
  br i1 %t27, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t28 = load ptr, ptr %nd.addr.18, align 8
  %t29 = load ptr, ptr %vv.addr.0, align 8
  %t30 = getelementptr inbounds %Vec, ptr %t29, i32 0, i32 0
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load ptr, ptr %vv.addr.0, align 8
  %t33 = getelementptr inbounds %Vec, ptr %t32, i32 0, i32 1
  %t34 = load i32, ptr %t33, align 4
  %t35 = call i64 @i64(i32 %t34)
  %t36 = call i64 @i64(i32 8)
  %t37 = mul nsw i64 %t35, %t36
  %t38 = call ptr @memcpy(ptr %t28, ptr %t31, i64 %t37)
  br label %cond.end2
cond.end2:
  %t39 = load ptr, ptr %vv.addr.0, align 8
  %t40 = load ptr, ptr %nd.addr.18, align 8
  %t41 = getelementptr inbounds %Vec, ptr %t39, i32 0, i32 0
  store ptr %t40, ptr %t41, align 8
  %t42 = load ptr, ptr %vv.addr.0, align 8
  %t43 = load i32, ptr %nc.addr.9, align 4
  %t44 = getelementptr inbounds %Vec, ptr %t42, i32 0, i32 2
  store i32 %t43, ptr %t44, align 4
  br label %cond.end0
cond.end0:
  %t45 = load ptr, ptr %vv.addr.0, align 8
  %t46 = getelementptr inbounds %Vec, ptr %t45, i32 0, i32 0
  %t47 = load ptr, ptr %t46, align 8
  %t48 = load ptr, ptr %vv.addr.0, align 8
  %t49 = getelementptr inbounds %Vec, ptr %t48, i32 0, i32 1
  %t50 = load i32, ptr %t49, align 4
  %t51 = sext i32 %t50 to i64
  %t52 = load ptr, ptr %item.addr, align 8
  %t53 = getelementptr inbounds ptr, ptr %t47, i64 %t51
  store ptr %t52, ptr %t53, align 8
  %t54 = load ptr, ptr %vv.addr.0, align 8
  %t55 = load ptr, ptr %vv.addr.0, align 8
  %t56 = getelementptr inbounds %Vec, ptr %t55, i32 0, i32 1
  %t57 = load i32, ptr %t56, align 4
  %t58 = add nsw i32 %t57, 1
  %t59 = getelementptr inbounds %Vec, ptr %t54, i32 0, i32 1
  store i32 %t58, ptr %t59, align 4
  ret void
}

define i32 @char-at(ptr %s.arg, i64 %pos.arg) {
entry:
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %pos.addr = alloca i64, align 8
  store i64 %pos.arg, ptr %pos.addr, align 8
  %t0 = load ptr, ptr %s.addr, align 8
  %t1 = load i64, ptr %pos.addr, align 8
  %t2 = getelementptr inbounds i8, ptr %t0, i64 %t1
  %t3 = load i8, ptr %t2, align 1
  %t4 = sext i8 %t3 to i32
  %t5 = and i32 %t4, 255
  ret i32 %t5
}

define ptr @node-at(ptr %items.arg, i32 %i.arg) {
entry:
  %items.addr = alloca ptr, align 8
  store ptr %items.arg, ptr %items.addr, align 8
  %i.addr = alloca i32, align 4
  store i32 %i.arg, ptr %i.addr, align 4
  %t0 = load ptr, ptr %items.addr, align 8
  %t1 = load i32, ptr %i.addr, align 4
  %t2 = sext i32 %t1 to i64
  %t3 = getelementptr inbounds ptr, ptr %t0, i64 %t2
  %t4 = load ptr, ptr %t3, align 8
  ret ptr %t4
}

define void @die-at(i32 %line.arg, ptr %msg.arg) {
entry:
  %line.addr = alloca i32, align 4
  store i32 %line.arg, ptr %line.addr, align 4
  %msg.addr = alloca ptr, align 8
  store ptr %msg.arg, ptr %msg.addr, align 8
  %t0 = load ptr, ptr @stderr, align 8
  %t1 = getelementptr inbounds [18 x i8], ptr @.str.2, i64 0, i64 0
  %t2 = load ptr, ptr @g-source-path, align 8
  %t3 = load i32, ptr %line.addr, align 4
  %t4 = load ptr, ptr %msg.addr, align 8
  %t5 = call i32 (ptr, ptr, ...) @fprintf(ptr %t0, ptr %t1, ptr %t2, i32 %t3, ptr %t4)
  call void @exit(i32 1)
  ret void
}

define i32 @peek-char() {
entry:
  %t0 = load ptr, ptr @g-src, align 8
  %t1 = load i64, ptr @g-pos, align 8
  %t2 = call i32 @char-at(ptr %t0, i64 %t1)
  ret i32 %t2
}

define i32 @next-char() {
entry:
  %c.addr.0 = alloca i32, align 4
  %t1 = call i32 @peek-char()
  store i32 %t1, ptr %c.addr.0, align 4
  %t2 = load i32, ptr %c.addr.0, align 4
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %cond.then0.0, label %cond.end0
cond.then0.0:
  ret i32 0
cond.end0:
  %t4 = load i64, ptr @g-pos, align 8
  %t5 = sext i32 1 to i64
  %t6 = add nsw i64 %t4, %t5
  store i64 %t6, ptr @g-pos, align 8
  %t7 = load i32, ptr %c.addr.0, align 4
  %t8 = icmp eq i32 %t7, 10
  br i1 %t8, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t9 = load i32, ptr @g-line, align 4
  %t10 = add nsw i32 %t9, 1
  store i32 %t10, ptr @g-line, align 4
  br label %cond.end1
cond.end1:
  %t11 = load i32, ptr %c.addr.0, align 4
  ret i32 %t11
}

define void @skip-ws() {
entry:
  %c.addr.1 = alloca i32, align 4
  %and.val5 = alloca i1, align 1
  br label %while.cond0
while.cond0:
  %t0 = icmp ne i32 0, 1
  br i1 %t0, label %while.body0, label %while.end0
while.body0:
  %t2 = call i32 @peek-char()
  store i32 %t2, ptr %c.addr.1, align 4
  %t3 = load i32, ptr %c.addr.1, align 4
  %t4 = icmp eq i32 %t3, 0
  br i1 %t4, label %cond.then1.0, label %cond.end1
cond.then1.0:
  ret void
cond.end1:
  %t5 = load i32, ptr %c.addr.1, align 4
  %t6 = call i32 @isspace(i32 %t5)
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %cond.then2.0, label %cond.test2.1
cond.then2.0:
  %t8 = call i32 @next-char()
  br label %cond.end2
cond.test2.1:
  br i1 1, label %cond.then2.1, label %cond.end2
cond.then2.1:
  %t9 = load i32, ptr %c.addr.1, align 4
  %t10 = icmp eq i32 %t9, 59
  br i1 %t10, label %cond.then3.0, label %cond.test3.1
cond.then3.0:
  br label %while.cond4
while.cond4:
  %t11 = call i32 @peek-char()
  %t12 = icmp ne i32 %t11, 0
  store i1 %t12, ptr %and.val5, align 1
  br i1 %t12, label %and.rhs5, label %and.end5
and.rhs5:
  %t13 = call i32 @peek-char()
  %t14 = icmp ne i32 %t13, 10
  store i1 %t14, ptr %and.val5, align 1
  br label %and.end5
and.end5:
  %t15 = load i1, ptr %and.val5, align 1
  br i1 %t15, label %while.body4, label %while.end4
while.body4:
  %t16 = call i32 @next-char()
  br label %while.cond4
while.end4:
  br label %cond.end3
cond.test3.1:
  br i1 1, label %cond.then3.1, label %cond.end3
cond.then3.1:
  ret void
cond.end3:
  br label %cond.end2
cond.end2:
  br label %while.cond0
while.end0:
  ret void
}

define i32 @is-sym-char(i32 %c.arg) {
entry:
  %c.addr = alloca i32, align 4
  store i32 %c.arg, ptr %c.addr, align 4
  %t0 = load i32, ptr %c.addr, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %cond.then0.0, label %cond.end0
cond.then0.0:
  ret i32 0
cond.end0:
  %t2 = load i32, ptr %c.addr, align 4
  %t3 = call i32 @isspace(i32 %t2)
  %t4 = icmp ne i32 %t3, 0
  br i1 %t4, label %cond.then1.0, label %cond.end1
cond.then1.0:
  ret i32 0
cond.end1:
  %t5 = load i32, ptr %c.addr, align 4
  %t6 = icmp eq i32 %t5, 40
  br i1 %t6, label %cond.then2.0, label %cond.end2
cond.then2.0:
  ret i32 0
cond.end2:
  %t7 = load i32, ptr %c.addr, align 4
  %t8 = icmp eq i32 %t7, 41
  br i1 %t8, label %cond.then3.0, label %cond.end3
cond.then3.0:
  ret i32 0
cond.end3:
  %t9 = load i32, ptr %c.addr, align 4
  %t10 = icmp eq i32 %t9, 34
  br i1 %t10, label %cond.then4.0, label %cond.end4
cond.then4.0:
  ret i32 0
cond.end4:
  %t11 = load i32, ptr %c.addr, align 4
  %t12 = icmp eq i32 %t11, 59
  br i1 %t12, label %cond.then5.0, label %cond.end5
cond.then5.0:
  ret i32 0
cond.end5:
  ret i32 1
}

define ptr @lex-string(i32 %open-line.arg) {
entry:
  %open-line.addr = alloca i32, align 4
  store i32 %open-line.arg, ptr %open-line.addr, align 4
  %buf.addr.0 = alloca ptr, align 8
  %n.addr.2 = alloca i64, align 8
  %done.addr.4 = alloca i32, align 4
  %c.addr.7 = alloca i32, align 4
  %e.addr.17 = alloca i32, align 4
  %handled.addr.19 = alloca i32, align 4
  %t.addr.51 = alloca ptr, align 8
  %t1 = alloca i8, i32 4096, align 1
  store ptr %t1, ptr %buf.addr.0, align 8
  %t3 = sext i32 0 to i64
  store i64 %t3, ptr %n.addr.2, align 8
  store i32 0, ptr %done.addr.4, align 4
  br label %while.cond0
while.cond0:
  %t5 = load i32, ptr %done.addr.4, align 4
  %t6 = icmp eq i32 %t5, 0
  br i1 %t6, label %while.body0, label %while.end0
while.body0:
  %t8 = call i32 @next-char()
  store i32 %t8, ptr %c.addr.7, align 4
  %t9 = load i32, ptr %c.addr.7, align 4
  %t10 = icmp eq i32 %t9, 0
  br i1 %t10, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t11 = load i32, ptr %open-line.addr, align 4
  %t12 = getelementptr inbounds [28 x i8], ptr @.str.3, i64 0, i64 0
  call void @die-at(i32 %t11, ptr %t12)
  br label %cond.end1
cond.end1:
  %t13 = load i32, ptr %c.addr.7, align 4
  %t14 = icmp eq i32 %t13, 34
  br i1 %t14, label %cond.then2.0, label %cond.test2.1
cond.then2.0:
  store i32 1, ptr %done.addr.4, align 4
  br label %cond.end2
cond.test2.1:
  br i1 1, label %cond.then2.1, label %cond.end2
cond.then2.1:
  %t15 = load i32, ptr %c.addr.7, align 4
  %t16 = icmp eq i32 %t15, 92
  br i1 %t16, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t18 = call i32 @next-char()
  store i32 %t18, ptr %e.addr.17, align 4
  store i32 0, ptr %handled.addr.19, align 4
  %t20 = load i32, ptr %e.addr.17, align 4
  %t21 = icmp eq i32 %t20, 110
  br i1 %t21, label %cond.then4.0, label %cond.end4
cond.then4.0:
  store i32 10, ptr %c.addr.7, align 4
  store i32 1, ptr %handled.addr.19, align 4
  br label %cond.end4
cond.end4:
  %t22 = load i32, ptr %e.addr.17, align 4
  %t23 = icmp eq i32 %t22, 116
  br i1 %t23, label %cond.then5.0, label %cond.end5
cond.then5.0:
  store i32 9, ptr %c.addr.7, align 4
  store i32 1, ptr %handled.addr.19, align 4
  br label %cond.end5
cond.end5:
  %t24 = load i32, ptr %e.addr.17, align 4
  %t25 = icmp eq i32 %t24, 114
  br i1 %t25, label %cond.then6.0, label %cond.end6
cond.then6.0:
  store i32 13, ptr %c.addr.7, align 4
  store i32 1, ptr %handled.addr.19, align 4
  br label %cond.end6
cond.end6:
  %t26 = load i32, ptr %e.addr.17, align 4
  %t27 = icmp eq i32 %t26, 48
  br i1 %t27, label %cond.then7.0, label %cond.end7
cond.then7.0:
  store i32 0, ptr %c.addr.7, align 4
  store i32 1, ptr %handled.addr.19, align 4
  br label %cond.end7
cond.end7:
  %t28 = load i32, ptr %e.addr.17, align 4
  %t29 = icmp eq i32 %t28, 92
  br i1 %t29, label %cond.then8.0, label %cond.end8
cond.then8.0:
  store i32 92, ptr %c.addr.7, align 4
  store i32 1, ptr %handled.addr.19, align 4
  br label %cond.end8
cond.end8:
  %t30 = load i32, ptr %e.addr.17, align 4
  %t31 = icmp eq i32 %t30, 34
  br i1 %t31, label %cond.then9.0, label %cond.end9
cond.then9.0:
  store i32 34, ptr %c.addr.7, align 4
  store i32 1, ptr %handled.addr.19, align 4
  br label %cond.end9
cond.end9:
  %t32 = load i32, ptr %handled.addr.19, align 4
  %t33 = icmp eq i32 %t32, 0
  br i1 %t33, label %cond.then10.0, label %cond.end10
cond.then10.0:
  %t34 = load i32, ptr @g-line, align 4
  %t35 = getelementptr inbounds [19 x i8], ptr @.str.4, i64 0, i64 0
  %t36 = load i32, ptr %e.addr.17, align 4
  %t37 = call ptr @fmt-i32(ptr %t35, i32 %t36)
  call void @die-at(i32 %t34, ptr %t37)
  br label %cond.end10
cond.end10:
  br label %cond.end3
cond.end3:
  %t38 = load i64, ptr %n.addr.2, align 8
  %t39 = sext i32 4095 to i64
  %t40 = icmp sge i64 %t38, %t39
  br i1 %t40, label %cond.then11.0, label %cond.end11
cond.then11.0:
  %t41 = load i32, ptr %open-line.addr, align 4
  %t42 = getelementptr inbounds [24 x i8], ptr @.str.5, i64 0, i64 0
  call void @die-at(i32 %t41, ptr %t42)
  br label %cond.end11
cond.end11:
  %t43 = load ptr, ptr %buf.addr.0, align 8
  %t44 = load i64, ptr %n.addr.2, align 8
  %t45 = load i32, ptr %c.addr.7, align 4
  %t46 = trunc i32 %t45 to i8
  %t47 = getelementptr inbounds i8, ptr %t43, i64 %t44
  store i8 %t46, ptr %t47, align 1
  %t48 = load i64, ptr %n.addr.2, align 8
  %t49 = sext i32 1 to i64
  %t50 = add nsw i64 %t48, %t49
  store i64 %t50, ptr %n.addr.2, align 8
  br label %cond.end2
cond.end2:
  br label %while.cond0
while.end0:
  %t52 = call ptr @alloc-tok()
  store ptr %t52, ptr %t.addr.51, align 8
  %t53 = load ptr, ptr %t.addr.51, align 8
  %t54 = getelementptr inbounds %Tok, ptr %t53, i32 0, i32 0
  store i32 3, ptr %t54, align 4
  %t55 = load ptr, ptr %t.addr.51, align 8
  %t56 = load i32, ptr %open-line.addr, align 4
  %t57 = getelementptr inbounds %Tok, ptr %t55, i32 0, i32 1
  store i32 %t56, ptr %t57, align 4
  %t58 = load ptr, ptr %t.addr.51, align 8
  %t59 = load ptr, ptr %buf.addr.0, align 8
  %t60 = load i64, ptr %n.addr.2, align 8
  %t61 = call ptr @arena-strndup(ptr %t59, i64 %t60)
  %t62 = getelementptr inbounds %Tok, ptr %t58, i32 0, i32 3
  store ptr %t61, ptr %t62, align 8
  %t63 = load ptr, ptr %t.addr.51, align 8
  ret ptr %t63
}

define ptr @lex-atom() {
entry:
  %start-line.addr.0 = alloca i32, align 4
  %start.addr.2 = alloca i64, align 8
  %len.addr.8 = alloca i64, align 8
  %text.addr.12 = alloca ptr, align 8
  %is-int.addr.16 = alloca i32, align 4
  %i0.addr.17 = alloca i64, align 8
  %and.val3 = alloca i1, align 1
  %or.val4 = alloca i1, align 1
  %i.addr.39 = alloca i64, align 8
  %buf.addr.55 = alloca ptr, align 8
  %t.addr.70 = alloca ptr, align 8
  %ts.addr.82 = alloca ptr, align 8
  %t1 = load i32, ptr @g-line, align 4
  store i32 %t1, ptr %start-line.addr.0, align 4
  %t3 = load i64, ptr @g-pos, align 8
  store i64 %t3, ptr %start.addr.2, align 8
  br label %while.cond0
while.cond0:
  %t4 = call i32 @peek-char()
  %t5 = call i32 @is-sym-char(i32 %t4)
  %t6 = icmp ne i32 %t5, 0
  br i1 %t6, label %while.body0, label %while.end0
while.body0:
  %t7 = call i32 @next-char()
  br label %while.cond0
while.end0:
  %t9 = load i64, ptr @g-pos, align 8
  %t10 = load i64, ptr %start.addr.2, align 8
  %t11 = sub nsw i64 %t9, %t10
  store i64 %t11, ptr %len.addr.8, align 8
  %t13 = load ptr, ptr @g-src, align 8
  %t14 = load i64, ptr %start.addr.2, align 8
  %t15 = getelementptr inbounds i8, ptr %t13, i64 %t14
  store ptr %t15, ptr %text.addr.12, align 8
  store i32 1, ptr %is-int.addr.16, align 4
  %t18 = sext i32 0 to i64
  store i64 %t18, ptr %i0.addr.17, align 8
  %t19 = load i64, ptr %len.addr.8, align 8
  %t20 = sext i32 0 to i64
  %t21 = icmp eq i64 %t19, %t20
  br i1 %t21, label %cond.then1.0, label %cond.end1
cond.then1.0:
  store i32 0, ptr %is-int.addr.16, align 4
  br label %cond.end1
cond.end1:
  %t22 = load i64, ptr %len.addr.8, align 8
  %t23 = sext i32 0 to i64
  %t24 = icmp sgt i64 %t22, %t23
  store i1 %t24, ptr %and.val3, align 1
  br i1 %t24, label %and.rhs3, label %and.end3
and.rhs3:
  %t25 = load ptr, ptr %text.addr.12, align 8
  %t26 = sext i32 0 to i64
  %t27 = call i32 @char-at(ptr %t25, i64 %t26)
  %t28 = icmp eq i32 %t27, 45
  store i1 %t28, ptr %or.val4, align 1
  br i1 %t28, label %or.end4, label %or.rhs4
or.rhs4:
  %t29 = load ptr, ptr %text.addr.12, align 8
  %t30 = sext i32 0 to i64
  %t31 = call i32 @char-at(ptr %t29, i64 %t30)
  %t32 = icmp eq i32 %t31, 43
  store i1 %t32, ptr %or.val4, align 1
  br label %or.end4
or.end4:
  %t33 = load i1, ptr %or.val4, align 1
  store i1 %t33, ptr %and.val3, align 1
  br label %and.end3
and.end3:
  %t34 = load i1, ptr %and.val3, align 1
  br i1 %t34, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t35 = sext i32 1 to i64
  store i64 %t35, ptr %i0.addr.17, align 8
  br label %cond.end2
cond.end2:
  %t36 = load i64, ptr %i0.addr.17, align 8
  %t37 = load i64, ptr %len.addr.8, align 8
  %t38 = icmp eq i64 %t36, %t37
  br i1 %t38, label %cond.then5.0, label %cond.end5
cond.then5.0:
  store i32 0, ptr %is-int.addr.16, align 4
  br label %cond.end5
cond.end5:
  %t40 = load i64, ptr %i0.addr.17, align 8
  store i64 %t40, ptr %i.addr.39, align 8
  br label %while.cond6
while.cond6:
  %t41 = load i64, ptr %i.addr.39, align 8
  %t42 = load i64, ptr %len.addr.8, align 8
  %t43 = icmp slt i64 %t41, %t42
  br i1 %t43, label %while.body6, label %while.end6
while.body6:
  %t44 = load ptr, ptr %text.addr.12, align 8
  %t45 = load i64, ptr %i.addr.39, align 8
  %t46 = call i32 @char-at(ptr %t44, i64 %t45)
  %t47 = call i32 @isdigit(i32 %t46)
  %t48 = icmp eq i32 %t47, 0
  br i1 %t48, label %cond.then7.0, label %cond.test7.1
cond.then7.0:
  store i32 0, ptr %is-int.addr.16, align 4
  %t49 = load i64, ptr %len.addr.8, align 8
  store i64 %t49, ptr %i.addr.39, align 8
  br label %cond.end7
cond.test7.1:
  br i1 1, label %cond.then7.1, label %cond.end7
cond.then7.1:
  %t50 = load i64, ptr %i.addr.39, align 8
  %t51 = sext i32 1 to i64
  %t52 = add nsw i64 %t50, %t51
  store i64 %t52, ptr %i.addr.39, align 8
  br label %cond.end7
cond.end7:
  br label %while.cond6
while.end6:
  %t53 = load i32, ptr %is-int.addr.16, align 4
  %t54 = icmp ne i32 %t53, 0
  br i1 %t54, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t56 = alloca i8, i32 64, align 1
  store ptr %t56, ptr %buf.addr.55, align 8
  %t57 = load i64, ptr %len.addr.8, align 8
  %t58 = sext i32 64 to i64
  %t59 = icmp sge i64 %t57, %t58
  br i1 %t59, label %cond.then9.0, label %cond.end9
cond.then9.0:
  %t60 = load i32, ptr %start-line.addr.0, align 4
  %t61 = getelementptr inbounds [25 x i8], ptr @.str.6, i64 0, i64 0
  call void @die-at(i32 %t60, ptr %t61)
  br label %cond.end9
cond.end9:
  %t62 = load ptr, ptr %buf.addr.55, align 8
  %t63 = load ptr, ptr %text.addr.12, align 8
  %t64 = load i64, ptr %len.addr.8, align 8
  %t65 = call ptr @memcpy(ptr %t62, ptr %t63, i64 %t64)
  %t66 = load ptr, ptr %buf.addr.55, align 8
  %t67 = load i64, ptr %len.addr.8, align 8
  %t68 = trunc i32 0 to i8
  %t69 = getelementptr inbounds i8, ptr %t66, i64 %t67
  store i8 %t68, ptr %t69, align 1
  %t71 = call ptr @alloc-tok()
  store ptr %t71, ptr %t.addr.70, align 8
  %t72 = load ptr, ptr %t.addr.70, align 8
  %t73 = getelementptr inbounds %Tok, ptr %t72, i32 0, i32 0
  store i32 2, ptr %t73, align 4
  %t74 = load ptr, ptr %t.addr.70, align 8
  %t75 = load i32, ptr %start-line.addr.0, align 4
  %t76 = getelementptr inbounds %Tok, ptr %t74, i32 0, i32 1
  store i32 %t75, ptr %t76, align 4
  %t77 = load ptr, ptr %t.addr.70, align 8
  %t78 = load ptr, ptr %buf.addr.55, align 8
  %t79 = call i64 @strtol(ptr %t78, ptr null, i32 10)
  %t80 = getelementptr inbounds %Tok, ptr %t77, i32 0, i32 2
  store i64 %t79, ptr %t80, align 8
  %t81 = load ptr, ptr %t.addr.70, align 8
  ret ptr %t81
cond.end8:
  %t83 = call ptr @alloc-tok()
  store ptr %t83, ptr %ts.addr.82, align 8
  %t84 = load ptr, ptr %ts.addr.82, align 8
  %t85 = getelementptr inbounds %Tok, ptr %t84, i32 0, i32 0
  store i32 4, ptr %t85, align 4
  %t86 = load ptr, ptr %ts.addr.82, align 8
  %t87 = load i32, ptr %start-line.addr.0, align 4
  %t88 = getelementptr inbounds %Tok, ptr %t86, i32 0, i32 1
  store i32 %t87, ptr %t88, align 4
  %t89 = load ptr, ptr %ts.addr.82, align 8
  %t90 = load ptr, ptr %text.addr.12, align 8
  %t91 = load i64, ptr %len.addr.8, align 8
  %t92 = call ptr @arena-strndup(ptr %t90, i64 %t91)
  %t93 = getelementptr inbounds %Tok, ptr %t89, i32 0, i32 3
  store ptr %t92, ptr %t93, align 8
  %t94 = load ptr, ptr %ts.addr.82, align 8
  ret ptr %t94
}

define ptr @next-tok() {
entry:
  %c.addr.0 = alloca i32, align 4
  %line.addr.2 = alloca i32, align 4
  %te.addr.6 = alloca ptr, align 8
  %tl.addr.17 = alloca ptr, align 8
  %tr.addr.28 = alloca ptr, align 8
  call void @skip-ws()
  %t1 = call i32 @peek-char()
  store i32 %t1, ptr %c.addr.0, align 4
  %t3 = load i32, ptr @g-line, align 4
  store i32 %t3, ptr %line.addr.2, align 4
  %t4 = load i32, ptr %c.addr.0, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t7 = call ptr @alloc-tok()
  store ptr %t7, ptr %te.addr.6, align 8
  %t8 = load ptr, ptr %te.addr.6, align 8
  %t9 = getelementptr inbounds %Tok, ptr %t8, i32 0, i32 0
  store i32 5, ptr %t9, align 4
  %t10 = load ptr, ptr %te.addr.6, align 8
  %t11 = load i32, ptr %line.addr.2, align 4
  %t12 = getelementptr inbounds %Tok, ptr %t10, i32 0, i32 1
  store i32 %t11, ptr %t12, align 4
  %t13 = load ptr, ptr %te.addr.6, align 8
  ret ptr %t13
cond.end0:
  %t14 = load i32, ptr %c.addr.0, align 4
  %t15 = icmp eq i32 %t14, 40
  br i1 %t15, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t16 = call i32 @next-char()
  %t18 = call ptr @alloc-tok()
  store ptr %t18, ptr %tl.addr.17, align 8
  %t19 = load ptr, ptr %tl.addr.17, align 8
  %t20 = getelementptr inbounds %Tok, ptr %t19, i32 0, i32 0
  store i32 0, ptr %t20, align 4
  %t21 = load ptr, ptr %tl.addr.17, align 8
  %t22 = load i32, ptr %line.addr.2, align 4
  %t23 = getelementptr inbounds %Tok, ptr %t21, i32 0, i32 1
  store i32 %t22, ptr %t23, align 4
  %t24 = load ptr, ptr %tl.addr.17, align 8
  ret ptr %t24
cond.end1:
  %t25 = load i32, ptr %c.addr.0, align 4
  %t26 = icmp eq i32 %t25, 41
  br i1 %t26, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t27 = call i32 @next-char()
  %t29 = call ptr @alloc-tok()
  store ptr %t29, ptr %tr.addr.28, align 8
  %t30 = load ptr, ptr %tr.addr.28, align 8
  %t31 = getelementptr inbounds %Tok, ptr %t30, i32 0, i32 0
  store i32 1, ptr %t31, align 4
  %t32 = load ptr, ptr %tr.addr.28, align 8
  %t33 = load i32, ptr %line.addr.2, align 4
  %t34 = getelementptr inbounds %Tok, ptr %t32, i32 0, i32 1
  store i32 %t33, ptr %t34, align 4
  %t35 = load ptr, ptr %tr.addr.28, align 8
  ret ptr %t35
cond.end2:
  %t36 = load i32, ptr %c.addr.0, align 4
  %t37 = icmp eq i32 %t36, 34
  br i1 %t37, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t38 = call i32 @next-char()
  %t39 = load i32, ptr %line.addr.2, align 4
  %t40 = call ptr @lex-string(i32 %t39)
  ret ptr %t40
cond.end3:
  %t41 = call ptr @lex-atom()
  ret ptr %t41
}

define ptr @peek-tok() {
entry:
  %t0 = load i32, ptr @g-peek-valid, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t2 = call ptr @next-tok()
  store ptr %t2, ptr @g-peek, align 8
  store i32 1, ptr @g-peek-valid, align 4
  br label %cond.end0
cond.end0:
  %t3 = load ptr, ptr @g-peek, align 8
  ret ptr %t3
}

define ptr @eat-tok() {
entry:
  %t.addr.0 = alloca ptr, align 8
  %t1 = call ptr @peek-tok()
  store ptr %t1, ptr %t.addr.0, align 8
  store i32 0, ptr @g-peek-valid, align 4
  %t2 = load ptr, ptr %t.addr.0, align 8
  ret ptr %t2
}

define ptr @read-form() {
entry:
  %t.addr.0 = alloca ptr, align 8
  %n.addr.22 = alloca ptr, align 8
  %n.addr.41 = alloca ptr, align 8
  %n.addr.60 = alloca ptr, align 8
  %t1 = call ptr @eat-tok()
  store ptr %t1, ptr %t.addr.0, align 8
  %t2 = load ptr, ptr %t.addr.0, align 8
  %t3 = getelementptr inbounds %Tok, ptr %t2, i32 0, i32 0
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %t.addr.0, align 8
  %t7 = getelementptr inbounds %Tok, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = call ptr @read-list(i32 %t8)
  ret ptr %t9
cond.end0:
  %t10 = load ptr, ptr %t.addr.0, align 8
  %t11 = getelementptr inbounds %Tok, ptr %t10, i32 0, i32 0
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp eq i32 %t12, 1
  br i1 %t13, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t14 = load ptr, ptr %t.addr.0, align 8
  %t15 = getelementptr inbounds %Tok, ptr %t14, i32 0, i32 1
  %t16 = load i32, ptr %t15, align 4
  %t17 = getelementptr inbounds [13 x i8], ptr @.str.7, i64 0, i64 0
  call void @die-at(i32 %t16, ptr %t17)
  br label %cond.end1
cond.end1:
  %t18 = load ptr, ptr %t.addr.0, align 8
  %t19 = getelementptr inbounds %Tok, ptr %t18, i32 0, i32 0
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp eq i32 %t20, 2
  br i1 %t21, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t23 = call ptr @alloc-node()
  store ptr %t23, ptr %n.addr.22, align 8
  %t24 = load ptr, ptr %n.addr.22, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 0
  store i32 0, ptr %t25, align 4
  %t26 = load ptr, ptr %n.addr.22, align 8
  %t27 = load ptr, ptr %t.addr.0, align 8
  %t28 = getelementptr inbounds %Tok, ptr %t27, i32 0, i32 1
  %t29 = load i32, ptr %t28, align 4
  %t30 = getelementptr inbounds %Node, ptr %t26, i32 0, i32 1
  store i32 %t29, ptr %t30, align 4
  %t31 = load ptr, ptr %n.addr.22, align 8
  %t32 = load ptr, ptr %t.addr.0, align 8
  %t33 = getelementptr inbounds %Tok, ptr %t32, i32 0, i32 2
  %t34 = load i64, ptr %t33, align 8
  %t35 = getelementptr inbounds %Node, ptr %t31, i32 0, i32 2
  store i64 %t34, ptr %t35, align 8
  %t36 = load ptr, ptr %n.addr.22, align 8
  ret ptr %t36
cond.end2:
  %t37 = load ptr, ptr %t.addr.0, align 8
  %t38 = getelementptr inbounds %Tok, ptr %t37, i32 0, i32 0
  %t39 = load i32, ptr %t38, align 4
  %t40 = icmp eq i32 %t39, 3
  br i1 %t40, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t42 = call ptr @alloc-node()
  store ptr %t42, ptr %n.addr.41, align 8
  %t43 = load ptr, ptr %n.addr.41, align 8
  %t44 = getelementptr inbounds %Node, ptr %t43, i32 0, i32 0
  store i32 1, ptr %t44, align 4
  %t45 = load ptr, ptr %n.addr.41, align 8
  %t46 = load ptr, ptr %t.addr.0, align 8
  %t47 = getelementptr inbounds %Tok, ptr %t46, i32 0, i32 1
  %t48 = load i32, ptr %t47, align 4
  %t49 = getelementptr inbounds %Node, ptr %t45, i32 0, i32 1
  store i32 %t48, ptr %t49, align 4
  %t50 = load ptr, ptr %n.addr.41, align 8
  %t51 = load ptr, ptr %t.addr.0, align 8
  %t52 = getelementptr inbounds %Tok, ptr %t51, i32 0, i32 3
  %t53 = load ptr, ptr %t52, align 8
  %t54 = getelementptr inbounds %Node, ptr %t50, i32 0, i32 3
  store ptr %t53, ptr %t54, align 8
  %t55 = load ptr, ptr %n.addr.41, align 8
  ret ptr %t55
cond.end3:
  %t56 = load ptr, ptr %t.addr.0, align 8
  %t57 = getelementptr inbounds %Tok, ptr %t56, i32 0, i32 0
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp eq i32 %t58, 4
  br i1 %t59, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t61 = call ptr @alloc-node()
  store ptr %t61, ptr %n.addr.60, align 8
  %t62 = load ptr, ptr %n.addr.60, align 8
  %t63 = getelementptr inbounds %Node, ptr %t62, i32 0, i32 0
  store i32 2, ptr %t63, align 4
  %t64 = load ptr, ptr %n.addr.60, align 8
  %t65 = load ptr, ptr %t.addr.0, align 8
  %t66 = getelementptr inbounds %Tok, ptr %t65, i32 0, i32 1
  %t67 = load i32, ptr %t66, align 4
  %t68 = getelementptr inbounds %Node, ptr %t64, i32 0, i32 1
  store i32 %t67, ptr %t68, align 4
  %t69 = load ptr, ptr %n.addr.60, align 8
  %t70 = load ptr, ptr %t.addr.0, align 8
  %t71 = getelementptr inbounds %Tok, ptr %t70, i32 0, i32 3
  %t72 = load ptr, ptr %t71, align 8
  %t73 = getelementptr inbounds %Node, ptr %t69, i32 0, i32 3
  store ptr %t72, ptr %t73, align 8
  %t74 = load ptr, ptr %n.addr.60, align 8
  ret ptr %t74
cond.end4:
  %t75 = load ptr, ptr %t.addr.0, align 8
  %t76 = getelementptr inbounds %Tok, ptr %t75, i32 0, i32 1
  %t77 = load i32, ptr %t76, align 4
  %t78 = getelementptr inbounds [24 x i8], ptr @.str.8, i64 0, i64 0
  call void @die-at(i32 %t77, ptr %t78)
  ret ptr null
}

define ptr @read-list(i32 %line.arg) {
entry:
  %line.addr = alloca i32, align 4
  store i32 %line.arg, ptr %line.addr, align 4
  %v.addr.0 = alloca ptr, align 8
  %t.addr.3 = alloca ptr, align 8
  %n.addr.16 = alloca ptr, align 8
  %t1 = call ptr @make-vec()
  store ptr %t1, ptr %v.addr.0, align 8
  br label %while.cond0
while.cond0:
  %t2 = icmp ne i32 0, 1
  br i1 %t2, label %while.body0, label %while.end0
while.body0:
  %t4 = call ptr @peek-tok()
  store ptr %t4, ptr %t.addr.3, align 8
  %t5 = load ptr, ptr %t.addr.3, align 8
  %t6 = getelementptr inbounds %Tok, ptr %t5, i32 0, i32 0
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t7, 5
  br i1 %t8, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t9 = load i32, ptr %line.addr, align 4
  %t10 = getelementptr inbounds [18 x i8], ptr @.str.9, i64 0, i64 0
  call void @die-at(i32 %t9, ptr %t10)
  br label %cond.end1
cond.end1:
  %t11 = load ptr, ptr %t.addr.3, align 8
  %t12 = getelementptr inbounds %Tok, ptr %t11, i32 0, i32 0
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp eq i32 %t13, 1
  br i1 %t14, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t15 = call ptr @eat-tok()
  %t17 = call ptr @alloc-node()
  store ptr %t17, ptr %n.addr.16, align 8
  %t18 = load ptr, ptr %n.addr.16, align 8
  %t19 = getelementptr inbounds %Node, ptr %t18, i32 0, i32 0
  store i32 3, ptr %t19, align 4
  %t20 = load ptr, ptr %n.addr.16, align 8
  %t21 = load i32, ptr %line.addr, align 4
  %t22 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 1
  store i32 %t21, ptr %t22, align 4
  %t23 = load ptr, ptr %n.addr.16, align 8
  %t24 = load ptr, ptr %v.addr.0, align 8
  %t25 = getelementptr inbounds %Vec, ptr %t24, i32 0, i32 0
  %t26 = load ptr, ptr %t25, align 8
  %t27 = getelementptr inbounds %Node, ptr %t23, i32 0, i32 4
  store ptr %t26, ptr %t27, align 8
  %t28 = load ptr, ptr %n.addr.16, align 8
  %t29 = load ptr, ptr %v.addr.0, align 8
  %t30 = getelementptr inbounds %Vec, ptr %t29, i32 0, i32 1
  %t31 = load i32, ptr %t30, align 4
  %t32 = getelementptr inbounds %Node, ptr %t28, i32 0, i32 5
  store i32 %t31, ptr %t32, align 4
  %t33 = load ptr, ptr %n.addr.16, align 8
  ret ptr %t33
cond.end2:
  %t34 = load ptr, ptr %v.addr.0, align 8
  %t35 = call ptr @read-form()
  call void @vec-push(ptr %t34, ptr %t35)
  br label %while.cond0
while.end0:
  ret ptr null
}

define ptr @read-program(ptr %out-len.arg) {
entry:
  %out-len.addr = alloca ptr, align 8
  store ptr %out-len.arg, ptr %out-len.addr, align 8
  %v.addr.0 = alloca ptr, align 8
  %t1 = call ptr @make-vec()
  store ptr %t1, ptr %v.addr.0, align 8
  br label %while.cond0
while.cond0:
  %t2 = call ptr @peek-tok()
  %t3 = getelementptr inbounds %Tok, ptr %t2, i32 0, i32 0
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 5
  br i1 %t5, label %while.body0, label %while.end0
while.body0:
  %t6 = load ptr, ptr %v.addr.0, align 8
  %t7 = call ptr @read-form()
  call void @vec-push(ptr %t6, ptr %t7)
  br label %while.cond0
while.end0:
  %t8 = load ptr, ptr %out-len.addr, align 8
  %t9 = load ptr, ptr %v.addr.0, align 8
  %t10 = getelementptr inbounds %Vec, ptr %t9, i32 0, i32 1
  %t11 = load i32, ptr %t10, align 4
  store i32 %t11, ptr %t8, align 4
  %t12 = load ptr, ptr %v.addr.0, align 8
  %t13 = getelementptr inbounds %Vec, ptr %t12, i32 0, i32 0
  %t14 = load ptr, ptr %t13, align 8
  ret ptr %t14
}

define ptr @make-type(i32 %k.arg) {
entry:
  %k.addr = alloca i32, align 4
  store i32 %k.arg, ptr %k.addr, align 4
  %t.addr.0 = alloca ptr, align 8
  %t1 = call ptr @alloc-type()
  store ptr %t1, ptr %t.addr.0, align 8
  %t2 = load ptr, ptr %t.addr.0, align 8
  %t3 = load i32, ptr %k.addr, align 4
  %t4 = getelementptr inbounds %Type, ptr %t2, i32 0, i32 0
  store i32 %t3, ptr %t4, align 4
  %t5 = load ptr, ptr %t.addr.0, align 8
  ret ptr %t5
}

define void @types-init() {
entry:
  %t0 = call ptr @make-type(i32 0)
  store ptr %t0, ptr @ty-void, align 8
  %t1 = call ptr @make-type(i32 1)
  store ptr %t1, ptr @ty-i1, align 8
  %t2 = call ptr @make-type(i32 2)
  store ptr %t2, ptr @ty-i8, align 8
  %t3 = call ptr @make-type(i32 3)
  store ptr %t3, ptr @ty-i16, align 8
  %t4 = call ptr @make-type(i32 4)
  store ptr %t4, ptr @ty-i32, align 8
  %t5 = call ptr @make-type(i32 5)
  store ptr %t5, ptr @ty-i64, align 8
  %t6 = call ptr @make-type(i32 6)
  store ptr %t6, ptr @ty-ptr, align 8
  ret void
}

define ptr @type-to-ir(ptr %t.arg) {
entry:
  %t.addr = alloca ptr, align 8
  store ptr %t.arg, ptr %t.addr, align 8
  %tt.addr.0 = alloca ptr, align 8
  %t1 = load ptr, ptr %t.addr, align 8
  store ptr %t1, ptr %tt.addr.0, align 8
  %t2 = load ptr, ptr %tt.addr.0, align 8
  %t3 = getelementptr inbounds %Type, ptr %t2, i32 0, i32 0
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = getelementptr inbounds [5 x i8], ptr @.str.10, i64 0, i64 0
  ret ptr %t6
cond.end0:
  %t7 = load ptr, ptr %tt.addr.0, align 8
  %t8 = getelementptr inbounds %Type, ptr %t7, i32 0, i32 0
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp eq i32 %t9, 1
  br i1 %t10, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t11 = getelementptr inbounds [3 x i8], ptr @.str.11, i64 0, i64 0
  ret ptr %t11
cond.end1:
  %t12 = load ptr, ptr %tt.addr.0, align 8
  %t13 = getelementptr inbounds %Type, ptr %t12, i32 0, i32 0
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp eq i32 %t14, 2
  br i1 %t15, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t16 = getelementptr inbounds [3 x i8], ptr @.str.12, i64 0, i64 0
  ret ptr %t16
cond.end2:
  %t17 = load ptr, ptr %tt.addr.0, align 8
  %t18 = getelementptr inbounds %Type, ptr %t17, i32 0, i32 0
  %t19 = load i32, ptr %t18, align 4
  %t20 = icmp eq i32 %t19, 3
  br i1 %t20, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t21 = getelementptr inbounds [4 x i8], ptr @.str.13, i64 0, i64 0
  ret ptr %t21
cond.end3:
  %t22 = load ptr, ptr %tt.addr.0, align 8
  %t23 = getelementptr inbounds %Type, ptr %t22, i32 0, i32 0
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp eq i32 %t24, 4
  br i1 %t25, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t26 = getelementptr inbounds [4 x i8], ptr @.str.14, i64 0, i64 0
  ret ptr %t26
cond.end4:
  %t27 = load ptr, ptr %tt.addr.0, align 8
  %t28 = getelementptr inbounds %Type, ptr %t27, i32 0, i32 0
  %t29 = load i32, ptr %t28, align 4
  %t30 = icmp eq i32 %t29, 5
  br i1 %t30, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t31 = getelementptr inbounds [4 x i8], ptr @.str.15, i64 0, i64 0
  ret ptr %t31
cond.end5:
  %t32 = load ptr, ptr %tt.addr.0, align 8
  %t33 = getelementptr inbounds %Type, ptr %t32, i32 0, i32 0
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp eq i32 %t34, 6
  br i1 %t35, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t36 = getelementptr inbounds [4 x i8], ptr @.str.16, i64 0, i64 0
  ret ptr %t36
cond.end6:
  %t37 = load ptr, ptr %tt.addr.0, align 8
  %t38 = getelementptr inbounds %Type, ptr %t37, i32 0, i32 0
  %t39 = load i32, ptr %t38, align 4
  %t40 = icmp eq i32 %t39, 7
  br i1 %t40, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t41 = getelementptr inbounds [5 x i8], ptr @.str.17, i64 0, i64 0
  ret ptr %t41
cond.end7:
  %t42 = load ptr, ptr %tt.addr.0, align 8
  %t43 = getelementptr inbounds %Type, ptr %t42, i32 0, i32 0
  %t44 = load i32, ptr %t43, align 4
  %t45 = icmp eq i32 %t44, 8
  br i1 %t45, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t46 = getelementptr inbounds [5 x i8], ptr @.str.18, i64 0, i64 0
  %t47 = load ptr, ptr %tt.addr.0, align 8
  %t48 = getelementptr inbounds %Type, ptr %t47, i32 0, i32 6
  %t49 = load ptr, ptr %t48, align 8
  %t50 = getelementptr inbounds %StructDef, ptr %t49, i32 0, i32 0
  %t51 = load ptr, ptr %t50, align 8
  %t52 = call ptr @fmt-s(ptr %t46, ptr %t51)
  ret ptr %t52
cond.end8:
  %t53 = getelementptr inbounds [2 x i8], ptr @.str.19, i64 0, i64 0
  ret ptr %t53
}

define i32 @type-size(ptr %t.arg) {
entry:
  %t.addr = alloca ptr, align 8
  store ptr %t.arg, ptr %t.addr, align 8
  %tt.addr.0 = alloca ptr, align 8
  %t1 = load ptr, ptr %t.addr, align 8
  store ptr %t1, ptr %tt.addr.0, align 8
  %t2 = load ptr, ptr %tt.addr.0, align 8
  %t3 = getelementptr inbounds %Type, ptr %t2, i32 0, i32 0
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  ret i32 1
cond.end0:
  %t6 = load ptr, ptr %tt.addr.0, align 8
  %t7 = getelementptr inbounds %Type, ptr %t6, i32 0, i32 0
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp eq i32 %t8, 2
  br i1 %t9, label %cond.then1.0, label %cond.end1
cond.then1.0:
  ret i32 1
cond.end1:
  %t10 = load ptr, ptr %tt.addr.0, align 8
  %t11 = getelementptr inbounds %Type, ptr %t10, i32 0, i32 0
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp eq i32 %t12, 3
  br i1 %t13, label %cond.then2.0, label %cond.end2
cond.then2.0:
  ret i32 2
cond.end2:
  %t14 = load ptr, ptr %tt.addr.0, align 8
  %t15 = getelementptr inbounds %Type, ptr %t14, i32 0, i32 0
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp eq i32 %t16, 4
  br i1 %t17, label %cond.then3.0, label %cond.end3
cond.then3.0:
  ret i32 4
cond.end3:
  %t18 = load ptr, ptr %tt.addr.0, align 8
  %t19 = getelementptr inbounds %Type, ptr %t18, i32 0, i32 0
  %t20 = load i32, ptr %t19, align 4
  %t21 = icmp eq i32 %t20, 5
  br i1 %t21, label %cond.then4.0, label %cond.end4
cond.then4.0:
  ret i32 8
cond.end4:
  %t22 = load ptr, ptr %tt.addr.0, align 8
  %t23 = getelementptr inbounds %Type, ptr %t22, i32 0, i32 0
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp eq i32 %t24, 6
  br i1 %t25, label %cond.then5.0, label %cond.end5
cond.then5.0:
  ret i32 8
cond.end5:
  %t26 = load ptr, ptr %tt.addr.0, align 8
  %t27 = getelementptr inbounds %Type, ptr %t26, i32 0, i32 0
  %t28 = load i32, ptr %t27, align 4
  %t29 = icmp eq i32 %t28, 8
  br i1 %t29, label %cond.then6.0, label %cond.end6
cond.then6.0:
  ret i32 8
cond.end6:
  ret i32 1
}

define i32 @is-int-type(ptr %t.arg) {
entry:
  %t.addr = alloca ptr, align 8
  store ptr %t.arg, ptr %t.addr, align 8
  %k.addr.0 = alloca i32, align 4
  %t1 = load ptr, ptr %t.addr, align 8
  %t2 = getelementptr inbounds %Type, ptr %t1, i32 0, i32 0
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %k.addr.0, align 4
  %t4 = load i32, ptr %k.addr.0, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  ret i32 1
cond.end0:
  %t6 = load i32, ptr %k.addr.0, align 4
  %t7 = icmp eq i32 %t6, 2
  br i1 %t7, label %cond.then1.0, label %cond.end1
cond.then1.0:
  ret i32 1
cond.end1:
  %t8 = load i32, ptr %k.addr.0, align 4
  %t9 = icmp eq i32 %t8, 3
  br i1 %t9, label %cond.then2.0, label %cond.end2
cond.then2.0:
  ret i32 1
cond.end2:
  %t10 = load i32, ptr %k.addr.0, align 4
  %t11 = icmp eq i32 %t10, 4
  br i1 %t11, label %cond.then3.0, label %cond.end3
cond.then3.0:
  ret i32 1
cond.end3:
  %t12 = load i32, ptr %k.addr.0, align 4
  %t13 = icmp eq i32 %t12, 5
  br i1 %t13, label %cond.then4.0, label %cond.end4
cond.then4.0:
  ret i32 1
cond.end4:
  ret i32 0
}

define i32 @int-width(ptr %t.arg) {
entry:
  %t.addr = alloca ptr, align 8
  store ptr %t.arg, ptr %t.addr, align 8
  %k.addr.0 = alloca i32, align 4
  %t1 = load ptr, ptr %t.addr, align 8
  %t2 = getelementptr inbounds %Type, ptr %t1, i32 0, i32 0
  %t3 = load i32, ptr %t2, align 4
  store i32 %t3, ptr %k.addr.0, align 4
  %t4 = load i32, ptr %k.addr.0, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  ret i32 1
cond.end0:
  %t6 = load i32, ptr %k.addr.0, align 4
  %t7 = icmp eq i32 %t6, 2
  br i1 %t7, label %cond.then1.0, label %cond.end1
cond.then1.0:
  ret i32 8
cond.end1:
  %t8 = load i32, ptr %k.addr.0, align 4
  %t9 = icmp eq i32 %t8, 3
  br i1 %t9, label %cond.then2.0, label %cond.end2
cond.then2.0:
  ret i32 16
cond.end2:
  %t10 = load i32, ptr %k.addr.0, align 4
  %t11 = icmp eq i32 %t10, 4
  br i1 %t11, label %cond.then3.0, label %cond.end3
cond.then3.0:
  ret i32 32
cond.end3:
  %t12 = load i32, ptr %k.addr.0, align 4
  %t13 = icmp eq i32 %t12, 5
  br i1 %t13, label %cond.then4.0, label %cond.end4
cond.then4.0:
  ret i32 64
cond.end4:
  ret i32 0
}

define ptr @register-struct(ptr %name.arg) {
entry:
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %sd.addr.5 = alloca ptr, align 8
  %t0 = load i32, ptr @g-structs-len, align 4
  %t1 = icmp sge i32 %t0, 64
  br i1 %t1, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t2 = load ptr, ptr @stderr, align 8
  %t3 = getelementptr inbounds [28 x i8], ptr @.str.20, i64 0, i64 0
  %t4 = call i32 (ptr, ptr, ...) @fprintf(ptr %t2, ptr %t3)
  call void @exit(i32 1)
  br label %cond.end0
cond.end0:
  %t6 = load ptr, ptr @g-structs, align 8
  %t7 = load i32, ptr @g-structs-len, align 4
  %t8 = sext i32 %t7 to i64
  %t9 = getelementptr inbounds %StructDef, ptr %t6, i64 %t8
  store ptr %t9, ptr %sd.addr.5, align 8
  %t10 = load ptr, ptr %sd.addr.5, align 8
  %t11 = load ptr, ptr %name.addr, align 8
  %t12 = getelementptr inbounds %StructDef, ptr %t10, i32 0, i32 0
  store ptr %t11, ptr %t12, align 8
  %t13 = load i32, ptr @g-structs-len, align 4
  %t14 = add nsw i32 %t13, 1
  store i32 %t14, ptr @g-structs-len, align 4
  %t15 = load ptr, ptr %sd.addr.5, align 8
  ret ptr %t15
}

define ptr @lookup-struct(ptr %name.arg) {
entry:
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %i.addr.0 = alloca i32, align 4
  %sd.addr.4 = alloca ptr, align 8
  store i32 0, ptr %i.addr.0, align 4
  br label %while.cond0
while.cond0:
  %t1 = load i32, ptr %i.addr.0, align 4
  %t2 = load i32, ptr @g-structs-len, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %while.body0, label %while.end0
while.body0:
  %t5 = load ptr, ptr @g-structs, align 8
  %t6 = load i32, ptr %i.addr.0, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds %StructDef, ptr %t5, i64 %t7
  store ptr %t8, ptr %sd.addr.4, align 8
  %t9 = load ptr, ptr %sd.addr.4, align 8
  %t10 = getelementptr inbounds %StructDef, ptr %t9, i32 0, i32 0
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %name.addr, align 8
  %t13 = call i32 @strcmp(ptr %t11, ptr %t12)
  %t14 = icmp eq i32 %t13, 0
  br i1 %t14, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t15 = load ptr, ptr %sd.addr.4, align 8
  ret ptr %t15
cond.end1:
  %t16 = load i32, ptr %i.addr.0, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %i.addr.0, align 4
  br label %while.cond0
while.end0:
  ret ptr null
}

define ptr @parse-type-name(ptr %name.arg, i32 %line.arg) {
entry:
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %line.addr = alloca i32, align 4
  store i32 %line.arg, ptr %line.addr, align 4
  %inner.addr.4 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %sd.addr.61 = alloca ptr, align 8
  %t.addr.66 = alloca ptr, align 8
  %t0 = load ptr, ptr %name.addr, align 8
  %t1 = sext i32 0 to i64
  %t2 = call i32 @char-at(ptr %t0, i64 %t1)
  %t3 = icmp eq i32 %t2, 42
  br i1 %t3, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t5 = load ptr, ptr %name.addr, align 8
  %t6 = sext i32 1 to i64
  %t7 = getelementptr inbounds i8, ptr %t5, i64 %t6
  %t8 = load i32, ptr %line.addr, align 4
  %t9 = call ptr @parse-type-name(ptr %t7, i32 %t8)
  store ptr %t9, ptr %inner.addr.4, align 8
  %t11 = call ptr @make-type(i32 6)
  store ptr %t11, ptr %p.addr.10, align 8
  %t12 = load ptr, ptr %p.addr.10, align 8
  %t13 = load ptr, ptr %inner.addr.4, align 8
  %t14 = getelementptr inbounds %Type, ptr %t12, i32 0, i32 5
  store ptr %t13, ptr %t14, align 8
  %t15 = load ptr, ptr %p.addr.10, align 8
  ret ptr %t15
cond.end0:
  %t16 = load ptr, ptr %name.addr, align 8
  %t17 = getelementptr inbounds [4 x i8], ptr @.str.21, i64 0, i64 0
  %t18 = call i32 @strcmp(ptr %t16, ptr %t17)
  %t19 = icmp eq i32 %t18, 0
  br i1 %t19, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t20 = load ptr, ptr @ty-i32, align 8
  ret ptr %t20
cond.end1:
  %t21 = load ptr, ptr %name.addr, align 8
  %t22 = getelementptr inbounds [3 x i8], ptr @.str.22, i64 0, i64 0
  %t23 = call i32 @strcmp(ptr %t21, ptr %t22)
  %t24 = icmp eq i32 %t23, 0
  br i1 %t24, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t25 = load ptr, ptr @ty-i1, align 8
  ret ptr %t25
cond.end2:
  %t26 = load ptr, ptr %name.addr, align 8
  %t27 = getelementptr inbounds [3 x i8], ptr @.str.23, i64 0, i64 0
  %t28 = call i32 @strcmp(ptr %t26, ptr %t27)
  %t29 = icmp eq i32 %t28, 0
  br i1 %t29, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t30 = load ptr, ptr @ty-i8, align 8
  ret ptr %t30
cond.end3:
  %t31 = load ptr, ptr %name.addr, align 8
  %t32 = getelementptr inbounds [4 x i8], ptr @.str.24, i64 0, i64 0
  %t33 = call i32 @strcmp(ptr %t31, ptr %t32)
  %t34 = icmp eq i32 %t33, 0
  br i1 %t34, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t35 = load ptr, ptr @ty-i16, align 8
  ret ptr %t35
cond.end4:
  %t36 = load ptr, ptr %name.addr, align 8
  %t37 = getelementptr inbounds [4 x i8], ptr @.str.25, i64 0, i64 0
  %t38 = call i32 @strcmp(ptr %t36, ptr %t37)
  %t39 = icmp eq i32 %t38, 0
  br i1 %t39, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t40 = load ptr, ptr @ty-i32, align 8
  ret ptr %t40
cond.end5:
  %t41 = load ptr, ptr %name.addr, align 8
  %t42 = getelementptr inbounds [4 x i8], ptr @.str.26, i64 0, i64 0
  %t43 = call i32 @strcmp(ptr %t41, ptr %t42)
  %t44 = icmp eq i32 %t43, 0
  br i1 %t44, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t45 = load ptr, ptr @ty-i64, align 8
  ret ptr %t45
cond.end6:
  %t46 = load ptr, ptr %name.addr, align 8
  %t47 = getelementptr inbounds [5 x i8], ptr @.str.27, i64 0, i64 0
  %t48 = call i32 @strcmp(ptr %t46, ptr %t47)
  %t49 = icmp eq i32 %t48, 0
  br i1 %t49, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t50 = load ptr, ptr @ty-i1, align 8
  ret ptr %t50
cond.end7:
  %t51 = load ptr, ptr %name.addr, align 8
  %t52 = getelementptr inbounds [4 x i8], ptr @.str.28, i64 0, i64 0
  %t53 = call i32 @strcmp(ptr %t51, ptr %t52)
  %t54 = icmp eq i32 %t53, 0
  br i1 %t54, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t55 = load ptr, ptr @ty-ptr, align 8
  ret ptr %t55
cond.end8:
  %t56 = load ptr, ptr %name.addr, align 8
  %t57 = getelementptr inbounds [5 x i8], ptr @.str.29, i64 0, i64 0
  %t58 = call i32 @strcmp(ptr %t56, ptr %t57)
  %t59 = icmp eq i32 %t58, 0
  br i1 %t59, label %cond.then9.0, label %cond.end9
cond.then9.0:
  %t60 = load ptr, ptr @ty-void, align 8
  ret ptr %t60
cond.end9:
  %t62 = load ptr, ptr %name.addr, align 8
  %t63 = call ptr @lookup-struct(ptr %t62)
  store ptr %t63, ptr %sd.addr.61, align 8
  %t64 = load ptr, ptr %sd.addr.61, align 8
  %t65 = icmp ne ptr %t64, null
  br i1 %t65, label %cond.then10.0, label %cond.end10
cond.then10.0:
  %t67 = call ptr @make-type(i32 8)
  store ptr %t67, ptr %t.addr.66, align 8
  %t68 = load ptr, ptr %t.addr.66, align 8
  %t69 = load ptr, ptr %sd.addr.61, align 8
  %t70 = getelementptr inbounds %Type, ptr %t68, i32 0, i32 6
  store ptr %t69, ptr %t70, align 8
  %t71 = load ptr, ptr %t.addr.66, align 8
  ret ptr %t71
cond.end10:
  %t72 = load i32, ptr %line.addr, align 4
  %t73 = getelementptr inbounds [17 x i8], ptr @.str.30, i64 0, i64 0
  %t74 = load ptr, ptr %name.addr, align 8
  %t75 = call ptr @fmt-s(ptr %t73, ptr %t74)
  call void @die-at(i32 %t72, ptr %t75)
  ret ptr null
}

define void @split-typed(ptr %sym.arg, ptr %out-name.arg, ptr %out-type-name.arg) {
entry:
  %sym.addr = alloca ptr, align 8
  store ptr %sym.arg, ptr %sym.addr, align 8
  %out-name.addr = alloca ptr, align 8
  store ptr %out-name.arg, ptr %out-name.addr, align 8
  %out-type-name.addr = alloca ptr, align 8
  store ptr %out-type-name.arg, ptr %out-type-name.addr, align 8
  %colon.addr.0 = alloca ptr, align 8
  %name-len.addr.9 = alloca i64, align 8
  %t1 = load ptr, ptr %sym.addr, align 8
  %t2 = call ptr @strchr(ptr %t1, i32 58)
  store ptr %t2, ptr %colon.addr.0, align 8
  %t3 = load ptr, ptr %colon.addr.0, align 8
  %t4 = icmp eq ptr %t3, null
  br i1 %t4, label %cond.then0.0, label %cond.test0.1
cond.then0.0:
  %t5 = load ptr, ptr %out-name.addr, align 8
  %t6 = load ptr, ptr %sym.addr, align 8
  %t7 = call ptr @arena-strdup(ptr %t6)
  store ptr %t7, ptr %t5, align 8
  %t8 = load ptr, ptr %out-type-name.addr, align 8
  store ptr null, ptr %t8, align 8
  br label %cond.end0
cond.test0.1:
  br i1 1, label %cond.then0.1, label %cond.end0
cond.then0.1:
  %t10 = load ptr, ptr %colon.addr.0, align 8
  %t11 = ptrtoint ptr %t10 to i64
  %t12 = load ptr, ptr %sym.addr, align 8
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = sub nsw i64 %t11, %t13
  store i64 %t14, ptr %name-len.addr.9, align 8
  %t15 = load ptr, ptr %out-name.addr, align 8
  %t16 = load ptr, ptr %sym.addr, align 8
  %t17 = load i64, ptr %name-len.addr.9, align 8
  %t18 = call ptr @arena-strndup(ptr %t16, i64 %t17)
  store ptr %t18, ptr %t15, align 8
  %t19 = load ptr, ptr %out-type-name.addr, align 8
  %t20 = load ptr, ptr %colon.addr.0, align 8
  %t21 = sext i32 1 to i64
  %t22 = getelementptr inbounds i8, ptr %t20, i64 %t21
  %t23 = call ptr @arena-strdup(ptr %t22)
  store ptr %t23, ptr %t19, align 8
  br label %cond.end0
cond.end0:
  ret void
}

define ptr @scope-new(ptr %parent.arg) {
entry:
  %parent.addr = alloca ptr, align 8
  store ptr %parent.arg, ptr %parent.addr, align 8
  %s.addr.0 = alloca ptr, align 8
  %t1 = getelementptr %Scope, ptr null, i32 1
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = call ptr @arena-alloc(i64 %t2)
  store ptr %t3, ptr %s.addr.0, align 8
  %t4 = load ptr, ptr %s.addr.0, align 8
  %t5 = load ptr, ptr %parent.addr, align 8
  %t6 = getelementptr inbounds %Scope, ptr %t4, i32 0, i32 0
  store ptr %t5, ptr %t6, align 8
  %t7 = load ptr, ptr %s.addr.0, align 8
  ret ptr %t7
}

define ptr @scope-define(ptr %s.arg, ptr %name.arg, ptr %type.arg, ptr %ir-name.arg, i32 %is-local.arg) {
entry:
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %type.addr = alloca ptr, align 8
  store ptr %type.arg, ptr %type.addr, align 8
  %ir-name.addr = alloca ptr, align 8
  store ptr %ir-name.arg, ptr %ir-name.addr, align 8
  %is-local.addr = alloca i32, align 4
  store i32 %is-local.arg, ptr %is-local.addr, align 4
  %sc.addr.0 = alloca ptr, align 8
  %nc.addr.9 = alloca i32, align 4
  %ns.addr.18 = alloca ptr, align 8
  %sym.addr.47 = alloca ptr, align 8
  %t1 = load ptr, ptr %s.addr, align 8
  store ptr %t1, ptr %sc.addr.0, align 8
  %t2 = load ptr, ptr %sc.addr.0, align 8
  %t3 = getelementptr inbounds %Scope, ptr %t2, i32 0, i32 2
  %t4 = load i32, ptr %t3, align 4
  %t5 = load ptr, ptr %sc.addr.0, align 8
  %t6 = getelementptr inbounds %Scope, ptr %t5, i32 0, i32 3
  %t7 = load i32, ptr %t6, align 4
  %t8 = icmp eq i32 %t4, %t7
  br i1 %t8, label %cond.then0.0, label %cond.end0
cond.then0.0:
  store i32 8, ptr %nc.addr.9, align 4
  %t10 = load ptr, ptr %sc.addr.0, align 8
  %t11 = getelementptr inbounds %Scope, ptr %t10, i32 0, i32 3
  %t12 = load i32, ptr %t11, align 4
  %t13 = icmp ne i32 %t12, 0
  br i1 %t13, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t14 = load ptr, ptr %sc.addr.0, align 8
  %t15 = getelementptr inbounds %Scope, ptr %t14, i32 0, i32 3
  %t16 = load i32, ptr %t15, align 4
  %t17 = mul nsw i32 %t16, 2
  store i32 %t17, ptr %nc.addr.9, align 4
  br label %cond.end1
cond.end1:
  %t19 = load i32, ptr %nc.addr.9, align 4
  %t20 = call i64 @i64(i32 %t19)
  %t21 = getelementptr %Sym, ptr null, i32 1
  %t22 = ptrtoint ptr %t21 to i64
  %t23 = mul nsw i64 %t20, %t22
  %t24 = call ptr @arena-alloc(i64 %t23)
  store ptr %t24, ptr %ns.addr.18, align 8
  %t25 = load ptr, ptr %sc.addr.0, align 8
  %t26 = getelementptr inbounds %Scope, ptr %t25, i32 0, i32 2
  %t27 = load i32, ptr %t26, align 4
  %t28 = icmp ne i32 %t27, 0
  br i1 %t28, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t29 = load ptr, ptr %ns.addr.18, align 8
  %t30 = load ptr, ptr %sc.addr.0, align 8
  %t31 = getelementptr inbounds %Scope, ptr %t30, i32 0, i32 1
  %t32 = load ptr, ptr %t31, align 8
  %t33 = load ptr, ptr %sc.addr.0, align 8
  %t34 = getelementptr inbounds %Scope, ptr %t33, i32 0, i32 2
  %t35 = load i32, ptr %t34, align 4
  %t36 = call i64 @i64(i32 %t35)
  %t37 = getelementptr %Sym, ptr null, i32 1
  %t38 = ptrtoint ptr %t37 to i64
  %t39 = mul nsw i64 %t36, %t38
  %t40 = call ptr @memcpy(ptr %t29, ptr %t32, i64 %t39)
  br label %cond.end2
cond.end2:
  %t41 = load ptr, ptr %sc.addr.0, align 8
  %t42 = load ptr, ptr %ns.addr.18, align 8
  %t43 = getelementptr inbounds %Scope, ptr %t41, i32 0, i32 1
  store ptr %t42, ptr %t43, align 8
  %t44 = load ptr, ptr %sc.addr.0, align 8
  %t45 = load i32, ptr %nc.addr.9, align 4
  %t46 = getelementptr inbounds %Scope, ptr %t44, i32 0, i32 3
  store i32 %t45, ptr %t46, align 4
  br label %cond.end0
cond.end0:
  %t48 = load ptr, ptr %sc.addr.0, align 8
  %t49 = getelementptr inbounds %Scope, ptr %t48, i32 0, i32 1
  %t50 = load ptr, ptr %t49, align 8
  %t51 = load ptr, ptr %sc.addr.0, align 8
  %t52 = getelementptr inbounds %Scope, ptr %t51, i32 0, i32 2
  %t53 = load i32, ptr %t52, align 4
  %t54 = sext i32 %t53 to i64
  %t55 = getelementptr inbounds %Sym, ptr %t50, i64 %t54
  store ptr %t55, ptr %sym.addr.47, align 8
  %t56 = load ptr, ptr %sym.addr.47, align 8
  %t57 = load ptr, ptr %name.addr, align 8
  %t58 = getelementptr inbounds %Sym, ptr %t56, i32 0, i32 0
  store ptr %t57, ptr %t58, align 8
  %t59 = load ptr, ptr %sym.addr.47, align 8
  %t60 = load ptr, ptr %type.addr, align 8
  %t61 = getelementptr inbounds %Sym, ptr %t59, i32 0, i32 1
  store ptr %t60, ptr %t61, align 8
  %t62 = load ptr, ptr %sym.addr.47, align 8
  %t63 = load ptr, ptr %ir-name.addr, align 8
  %t64 = getelementptr inbounds %Sym, ptr %t62, i32 0, i32 2
  store ptr %t63, ptr %t64, align 8
  %t65 = load ptr, ptr %sym.addr.47, align 8
  %t66 = load i32, ptr %is-local.addr, align 4
  %t67 = getelementptr inbounds %Sym, ptr %t65, i32 0, i32 3
  store i32 %t66, ptr %t67, align 4
  %t68 = load ptr, ptr %sc.addr.0, align 8
  %t69 = load ptr, ptr %sc.addr.0, align 8
  %t70 = getelementptr inbounds %Scope, ptr %t69, i32 0, i32 2
  %t71 = load i32, ptr %t70, align 4
  %t72 = add nsw i32 %t71, 1
  %t73 = getelementptr inbounds %Scope, ptr %t68, i32 0, i32 2
  store i32 %t72, ptr %t73, align 4
  %t74 = load ptr, ptr %sym.addr.47, align 8
  ret ptr %t74
}

define ptr @scope-lookup(ptr %s.arg, ptr %name.arg) {
entry:
  %s.addr = alloca ptr, align 8
  store ptr %s.arg, ptr %s.addr, align 8
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %cur.addr.0 = alloca ptr, align 8
  %sc.addr.4 = alloca ptr, align 8
  %i.addr.6 = alloca i32, align 4
  %sym.addr.13 = alloca ptr, align 8
  %t1 = load ptr, ptr %s.addr, align 8
  store ptr %t1, ptr %cur.addr.0, align 8
  br label %while.cond0
while.cond0:
  %t2 = load ptr, ptr %cur.addr.0, align 8
  %t3 = icmp ne ptr %t2, null
  br i1 %t3, label %while.body0, label %while.end0
while.body0:
  %t5 = load ptr, ptr %cur.addr.0, align 8
  store ptr %t5, ptr %sc.addr.4, align 8
  %t7 = load ptr, ptr %sc.addr.4, align 8
  %t8 = getelementptr inbounds %Scope, ptr %t7, i32 0, i32 2
  %t9 = load i32, ptr %t8, align 4
  %t10 = sub nsw i32 %t9, 1
  store i32 %t10, ptr %i.addr.6, align 4
  br label %while.cond1
while.cond1:
  %t11 = load i32, ptr %i.addr.6, align 4
  %t12 = icmp sge i32 %t11, 0
  br i1 %t12, label %while.body1, label %while.end1
while.body1:
  %t14 = load ptr, ptr %sc.addr.4, align 8
  %t15 = getelementptr inbounds %Scope, ptr %t14, i32 0, i32 1
  %t16 = load ptr, ptr %t15, align 8
  %t17 = load i32, ptr %i.addr.6, align 4
  %t18 = sext i32 %t17 to i64
  %t19 = getelementptr inbounds %Sym, ptr %t16, i64 %t18
  store ptr %t19, ptr %sym.addr.13, align 8
  %t20 = load ptr, ptr %sym.addr.13, align 8
  %t21 = getelementptr inbounds %Sym, ptr %t20, i32 0, i32 0
  %t22 = load ptr, ptr %t21, align 8
  %t23 = load ptr, ptr %name.addr, align 8
  %t24 = call i32 @strcmp(ptr %t22, ptr %t23)
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t26 = load ptr, ptr %sym.addr.13, align 8
  ret ptr %t26
cond.end2:
  %t27 = load i32, ptr %i.addr.6, align 4
  %t28 = sub nsw i32 %t27, 1
  store i32 %t28, ptr %i.addr.6, align 4
  br label %while.cond1
while.end1:
  %t29 = load ptr, ptr %sc.addr.4, align 8
  %t30 = getelementptr inbounds %Scope, ptr %t29, i32 0, i32 0
  %t31 = load ptr, ptr %t30, align 8
  store ptr %t31, ptr %cur.addr.0, align 8
  br label %while.cond0
while.end0:
  ret ptr null
}

define i32 @intern-string(ptr %bytes.arg, i32 %len.arg) {
entry:
  %bytes.addr = alloca ptr, align 8
  store ptr %bytes.arg, ptr %bytes.addr, align 8
  %len.addr = alloca i32, align 4
  store i32 %len.arg, ptr %len.addr, align 4
  %id.addr.0 = alloca i32, align 4
  %nc.addr.5 = alloca i32, align 4
  %ns.addr.10 = alloca ptr, align 8
  %sl.addr.33 = alloca ptr, align 8
  %t1 = load i32, ptr @g-strs-len, align 4
  store i32 %t1, ptr %id.addr.0, align 4
  %t2 = load i32, ptr @g-strs-len, align 4
  %t3 = load i32, ptr @g-strs-cap, align 4
  %t4 = icmp eq i32 %t2, %t3
  br i1 %t4, label %cond.then0.0, label %cond.end0
cond.then0.0:
  store i32 8, ptr %nc.addr.5, align 4
  %t6 = load i32, ptr @g-strs-cap, align 4
  %t7 = icmp ne i32 %t6, 0
  br i1 %t7, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t8 = load i32, ptr @g-strs-cap, align 4
  %t9 = mul nsw i32 %t8, 2
  store i32 %t9, ptr %nc.addr.5, align 4
  br label %cond.end1
cond.end1:
  %t11 = load i32, ptr %nc.addr.5, align 4
  %t12 = call i64 @i64(i32 %t11)
  %t13 = getelementptr %StrLit, ptr null, i32 1
  %t14 = ptrtoint ptr %t13 to i64
  %t15 = mul nsw i64 %t12, %t14
  %t16 = call ptr @malloc(i64 %t15)
  store ptr %t16, ptr %ns.addr.10, align 8
  %t17 = load ptr, ptr %ns.addr.10, align 8
  %t18 = icmp eq ptr %t17, null
  br i1 %t18, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t19 = getelementptr inbounds [7 x i8], ptr @.str.31, i64 0, i64 0
  call void @perror(ptr %t19)
  call void @exit(i32 1)
  br label %cond.end2
cond.end2:
  %t20 = load ptr, ptr @g-strs, align 8
  %t21 = icmp ne ptr %t20, null
  br i1 %t21, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t22 = load ptr, ptr %ns.addr.10, align 8
  %t23 = load ptr, ptr @g-strs, align 8
  %t24 = load i32, ptr @g-strs-len, align 4
  %t25 = call i64 @i64(i32 %t24)
  %t26 = getelementptr %StrLit, ptr null, i32 1
  %t27 = ptrtoint ptr %t26 to i64
  %t28 = mul nsw i64 %t25, %t27
  %t29 = call ptr @memcpy(ptr %t22, ptr %t23, i64 %t28)
  %t30 = load ptr, ptr @g-strs, align 8
  call void @free(ptr %t30)
  br label %cond.end3
cond.end3:
  %t31 = load ptr, ptr %ns.addr.10, align 8
  store ptr %t31, ptr @g-strs, align 8
  %t32 = load i32, ptr %nc.addr.5, align 4
  store i32 %t32, ptr @g-strs-cap, align 4
  br label %cond.end0
cond.end0:
  %t34 = load ptr, ptr @g-strs, align 8
  %t35 = load i32, ptr @g-strs-len, align 4
  %t36 = sext i32 %t35 to i64
  %t37 = getelementptr inbounds %StrLit, ptr %t34, i64 %t36
  store ptr %t37, ptr %sl.addr.33, align 8
  %t38 = load ptr, ptr %sl.addr.33, align 8
  %t39 = load ptr, ptr %bytes.addr, align 8
  %t40 = load i32, ptr %len.addr, align 4
  %t41 = call i64 @i64(i32 %t40)
  %t42 = call ptr @arena-strndup(ptr %t39, i64 %t41)
  %t43 = getelementptr inbounds %StrLit, ptr %t38, i32 0, i32 0
  store ptr %t42, ptr %t43, align 8
  %t44 = load ptr, ptr %sl.addr.33, align 8
  %t45 = load i32, ptr %len.addr, align 4
  %t46 = getelementptr inbounds %StrLit, ptr %t44, i32 0, i32 1
  store i32 %t45, ptr %t46, align 4
  %t47 = load ptr, ptr %sl.addr.33, align 8
  %t48 = load i32, ptr %id.addr.0, align 4
  %t49 = getelementptr inbounds %StrLit, ptr %t47, i32 0, i32 2
  store i32 %t48, ptr %t49, align 4
  %t50 = load i32, ptr @g-strs-len, align 4
  %t51 = add nsw i32 %t50, 1
  store i32 %t51, ptr @g-strs-len, align 4
  %t52 = load i32, ptr %id.addr.0, align 4
  ret i32 %t52
}

define ptr @new-tmp() {
entry:
  %r.addr.0 = alloca ptr, align 8
  %t1 = getelementptr inbounds [6 x i8], ptr @.str.32, i64 0, i64 0
  %t2 = load i32, ptr @g-tmp, align 4
  %t3 = call ptr @fmt-i32(ptr %t1, i32 %t2)
  store ptr %t3, ptr %r.addr.0, align 8
  %t4 = load i32, ptr @g-tmp, align 4
  %t5 = add nsw i32 %t4, 1
  store i32 %t5, ptr @g-tmp, align 4
  %t6 = load ptr, ptr %r.addr.0, align 8
  ret ptr %t6
}

define i32 @new-label-id() {
entry:
  %r.addr.0 = alloca i32, align 4
  %t1 = load i32, ptr @g-label, align 4
  store i32 %t1, ptr %r.addr.0, align 4
  %t2 = load i32, ptr @g-label, align 4
  %t3 = add nsw i32 %t2, 1
  store i32 %t3, ptr @g-label, align 4
  %t4 = load i32, ptr %r.addr.0, align 4
  ret i32 %t4
}

define void @reset-function-state() {
entry:
  store i32 0, ptr @g-tmp, align 4
  store i32 0, ptr @g-label, align 4
  store i32 0, ptr @g-block-term, align 4
  %t0 = call ptr @open_memstream(ptr @g-entry-bufp, ptr @g-entry-sizep)
  store ptr %t0, ptr @g-entry-stream, align 8
  %t1 = call ptr @open_memstream(ptr @g-body-bufp, ptr @g-body-sizep)
  store ptr %t1, ptr @g-body-stream, align 8
  ret void
}

define ptr @emit-node(ptr %n.arg, ptr %scope.arg) {
entry:
  %n.addr = alloca ptr, align 8
  store ptr %n.arg, ptr %n.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %nn.addr.0 = alloca ptr, align 8
  %t1 = load ptr, ptr %n.addr, align 8
  store ptr %t1, ptr %nn.addr.0, align 8
  %t2 = load ptr, ptr %nn.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 0
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %n.addr, align 8
  %t7 = call ptr @emit-int(ptr %t6)
  ret ptr %t7
cond.end0:
  %t8 = load ptr, ptr %nn.addr.0, align 8
  %t9 = getelementptr inbounds %Node, ptr %t8, i32 0, i32 0
  %t10 = load i32, ptr %t9, align 4
  %t11 = icmp eq i32 %t10, 1
  br i1 %t11, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t12 = load ptr, ptr %n.addr, align 8
  %t13 = call ptr @emit-string(ptr %t12)
  ret ptr %t13
cond.end1:
  %t14 = load ptr, ptr %nn.addr.0, align 8
  %t15 = getelementptr inbounds %Node, ptr %t14, i32 0, i32 0
  %t16 = load i32, ptr %t15, align 4
  %t17 = icmp eq i32 %t16, 2
  br i1 %t17, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t18 = load ptr, ptr %n.addr, align 8
  %t19 = load ptr, ptr %scope.addr, align 8
  %t20 = call ptr @emit-symbol-ref(ptr %t18, ptr %t19)
  ret ptr %t20
cond.end2:
  %t21 = load ptr, ptr %nn.addr.0, align 8
  %t22 = getelementptr inbounds %Node, ptr %t21, i32 0, i32 0
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp eq i32 %t23, 3
  br i1 %t24, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t25 = load ptr, ptr %n.addr, align 8
  %t26 = load ptr, ptr %scope.addr, align 8
  %t27 = call ptr @emit-list(ptr %t25, ptr %t26)
  ret ptr %t27
cond.end3:
  %t28 = load ptr, ptr @ty-void, align 8
  %t29 = call ptr @alloc-val(ptr %t28, ptr null)
  ret ptr %t29
}

define ptr @emit-int(ptr %n.arg) {
entry:
  %n.addr = alloca ptr, align 8
  store ptr %n.arg, ptr %n.addr, align 8
  %t0 = load ptr, ptr @ty-i32, align 8
  %t1 = getelementptr inbounds [4 x i8], ptr @.str.33, i64 0, i64 0
  %t2 = load ptr, ptr %n.addr, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 2
  %t4 = load i64, ptr %t3, align 8
  %t5 = call ptr @fmt-i64(ptr %t1, i64 %t4)
  %t6 = call ptr @alloc-val(ptr %t0, ptr %t5)
  ret ptr %t6
}

define ptr @emit-string(ptr %n.arg) {
entry:
  %n.addr = alloca ptr, align 8
  store ptr %n.arg, ptr %n.addr, align 8
  %nn.addr.0 = alloca ptr, align 8
  %id.addr.2 = alloca i32, align 4
  %ir-len.addr.12 = alloca i32, align 4
  %tmp.addr.20 = alloca ptr, align 8
  %t1 = load ptr, ptr %n.addr, align 8
  store ptr %t1, ptr %nn.addr.0, align 8
  %t3 = load ptr, ptr %nn.addr.0, align 8
  %t4 = getelementptr inbounds %Node, ptr %t3, i32 0, i32 3
  %t5 = load ptr, ptr %t4, align 8
  %t6 = load ptr, ptr %nn.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 3
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call i64 @strlen(ptr %t8)
  %t10 = trunc i64 %t9 to i32
  %t11 = call i32 @intern-string(ptr %t5, i32 %t10)
  store i32 %t11, ptr %id.addr.2, align 4
  %t13 = load ptr, ptr @g-strs, align 8
  %t14 = load i32, ptr %id.addr.2, align 4
  %t15 = sext i32 %t14 to i64
  %t16 = getelementptr inbounds %StrLit, ptr %t13, i64 %t15
  %t17 = getelementptr inbounds %StrLit, ptr %t16, i32 0, i32 1
  %t18 = load i32, ptr %t17, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %ir-len.addr.12, align 4
  %t21 = call ptr @new-tmp()
  store ptr %t21, ptr %tmp.addr.20, align 8
  %t22 = load ptr, ptr @g-body-stream, align 8
  %t23 = getelementptr inbounds [69 x i8], ptr @.str.34, i64 0, i64 0
  %t24 = load ptr, ptr %tmp.addr.20, align 8
  %t25 = load i32, ptr %ir-len.addr.12, align 4
  %t26 = load i32, ptr %id.addr.2, align 4
  %t27 = call i32 (ptr, ptr, ...) @fprintf(ptr %t22, ptr %t23, ptr %t24, i32 %t25, i32 %t26)
  %t28 = load ptr, ptr @ty-ptr, align 8
  %t29 = load ptr, ptr %tmp.addr.20, align 8
  %t30 = call ptr @alloc-val(ptr %t28, ptr %t29)
  ret ptr %t30
}

define ptr @emit-symbol-ref(ptr %n.arg, ptr %scope.arg) {
entry:
  %n.addr = alloca ptr, align 8
  store ptr %n.arg, ptr %n.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %nn.addr.0 = alloca ptr, align 8
  %sym.addr.29 = alloca ptr, align 8
  %tmp.addr.68 = alloca ptr, align 8
  %t1 = load ptr, ptr %n.addr, align 8
  store ptr %t1, ptr %nn.addr.0, align 8
  %t2 = load ptr, ptr %nn.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 3
  %t4 = load ptr, ptr %t3, align 8
  %t5 = getelementptr inbounds [5 x i8], ptr @.str.35, i64 0, i64 0
  %t6 = call i32 @strcmp(ptr %t4, ptr %t5)
  %t7 = icmp eq i32 %t6, 0
  br i1 %t7, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t8 = load ptr, ptr @ty-ptr, align 8
  %t9 = getelementptr inbounds [5 x i8], ptr @.str.36, i64 0, i64 0
  %t10 = call ptr @alloc-val(ptr %t8, ptr %t9)
  ret ptr %t10
cond.end0:
  %t11 = load ptr, ptr %nn.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 3
  %t13 = load ptr, ptr %t12, align 8
  %t14 = getelementptr inbounds [5 x i8], ptr @.str.37, i64 0, i64 0
  %t15 = call i32 @strcmp(ptr %t13, ptr %t14)
  %t16 = icmp eq i32 %t15, 0
  br i1 %t16, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t17 = load ptr, ptr @ty-i1, align 8
  %t18 = getelementptr inbounds [2 x i8], ptr @.str.38, i64 0, i64 0
  %t19 = call ptr @alloc-val(ptr %t17, ptr %t18)
  ret ptr %t19
cond.end1:
  %t20 = load ptr, ptr %nn.addr.0, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 3
  %t22 = load ptr, ptr %t21, align 8
  %t23 = getelementptr inbounds [6 x i8], ptr @.str.39, i64 0, i64 0
  %t24 = call i32 @strcmp(ptr %t22, ptr %t23)
  %t25 = icmp eq i32 %t24, 0
  br i1 %t25, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t26 = load ptr, ptr @ty-i1, align 8
  %t27 = getelementptr inbounds [2 x i8], ptr @.str.40, i64 0, i64 0
  %t28 = call ptr @alloc-val(ptr %t26, ptr %t27)
  ret ptr %t28
cond.end2:
  %t30 = load ptr, ptr %scope.addr, align 8
  %t31 = load ptr, ptr %nn.addr.0, align 8
  %t32 = getelementptr inbounds %Node, ptr %t31, i32 0, i32 3
  %t33 = load ptr, ptr %t32, align 8
  %t34 = call ptr @scope-lookup(ptr %t30, ptr %t33)
  store ptr %t34, ptr %sym.addr.29, align 8
  %t35 = load ptr, ptr %sym.addr.29, align 8
  %t36 = icmp eq ptr %t35, null
  br i1 %t36, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t37 = load ptr, ptr %nn.addr.0, align 8
  %t38 = getelementptr inbounds %Node, ptr %t37, i32 0, i32 1
  %t39 = load i32, ptr %t38, align 4
  %t40 = getelementptr inbounds [14 x i8], ptr @.str.41, i64 0, i64 0
  %t41 = load ptr, ptr %nn.addr.0, align 8
  %t42 = getelementptr inbounds %Node, ptr %t41, i32 0, i32 3
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call ptr @fmt-s(ptr %t40, ptr %t43)
  call void @die-at(i32 %t39, ptr %t44)
  br label %cond.end3
cond.end3:
  %t45 = load ptr, ptr %sym.addr.29, align 8
  %t46 = getelementptr inbounds %Sym, ptr %t45, i32 0, i32 4
  %t47 = load i32, ptr %t46, align 4
  %t48 = icmp ne i32 %t47, 0
  br i1 %t48, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t49 = load ptr, ptr %sym.addr.29, align 8
  %t50 = getelementptr inbounds %Sym, ptr %t49, i32 0, i32 1
  %t51 = load ptr, ptr %t50, align 8
  %t52 = load ptr, ptr %sym.addr.29, align 8
  %t53 = getelementptr inbounds %Sym, ptr %t52, i32 0, i32 5
  %t54 = load ptr, ptr %t53, align 8
  %t55 = call ptr @alloc-val(ptr %t51, ptr %t54)
  ret ptr %t55
cond.end4:
  %t56 = load ptr, ptr %sym.addr.29, align 8
  %t57 = getelementptr inbounds %Sym, ptr %t56, i32 0, i32 3
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp eq i32 %t58, 0
  br i1 %t59, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t60 = load ptr, ptr %nn.addr.0, align 8
  %t61 = getelementptr inbounds %Node, ptr %t60, i32 0, i32 1
  %t62 = load i32, ptr %t61, align 4
  %t63 = getelementptr inbounds [34 x i8], ptr @.str.42, i64 0, i64 0
  %t64 = load ptr, ptr %nn.addr.0, align 8
  %t65 = getelementptr inbounds %Node, ptr %t64, i32 0, i32 3
  %t66 = load ptr, ptr %t65, align 8
  %t67 = call ptr @fmt-s(ptr %t63, ptr %t66)
  call void @die-at(i32 %t62, ptr %t67)
  br label %cond.end5
cond.end5:
  %t69 = call ptr @new-tmp()
  store ptr %t69, ptr %tmp.addr.68, align 8
  %t70 = load ptr, ptr @g-body-stream, align 8
  %t71 = getelementptr inbounds [34 x i8], ptr @.str.43, i64 0, i64 0
  %t72 = load ptr, ptr %tmp.addr.68, align 8
  %t73 = load ptr, ptr %sym.addr.29, align 8
  %t74 = getelementptr inbounds %Sym, ptr %t73, i32 0, i32 1
  %t75 = load ptr, ptr %t74, align 8
  %t76 = call ptr @type-to-ir(ptr %t75)
  %t77 = load ptr, ptr %sym.addr.29, align 8
  %t78 = getelementptr inbounds %Sym, ptr %t77, i32 0, i32 2
  %t79 = load ptr, ptr %t78, align 8
  %t80 = load ptr, ptr %sym.addr.29, align 8
  %t81 = getelementptr inbounds %Sym, ptr %t80, i32 0, i32 1
  %t82 = load ptr, ptr %t81, align 8
  %t83 = call i32 @type-size(ptr %t82)
  %t84 = call i32 (ptr, ptr, ...) @fprintf(ptr %t70, ptr %t71, ptr %t72, ptr %t76, ptr %t79, i32 %t83)
  %t85 = load ptr, ptr %sym.addr.29, align 8
  %t86 = getelementptr inbounds %Sym, ptr %t85, i32 0, i32 1
  %t87 = load ptr, ptr %t86, align 8
  %t88 = load ptr, ptr %tmp.addr.68, align 8
  %t89 = call ptr @alloc-val(ptr %t87, ptr %t88)
  ret ptr %t89
}

define void @add-binop(ptr %name.arg, ptr %instr.arg, i32 %is-cmp.arg) {
entry:
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %instr.addr = alloca ptr, align 8
  store ptr %instr.arg, ptr %instr.addr, align 8
  %is-cmp.addr = alloca i32, align 4
  store i32 %is-cmp.arg, ptr %is-cmp.addr, align 4
  %op.addr.0 = alloca ptr, align 8
  %t1 = load ptr, ptr @g-binops, align 8
  %t2 = load i32, ptr @g-num-binops, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds %BinOp, ptr %t1, i64 %t3
  store ptr %t4, ptr %op.addr.0, align 8
  %t5 = load ptr, ptr %op.addr.0, align 8
  %t6 = load ptr, ptr %name.addr, align 8
  %t7 = getelementptr inbounds %BinOp, ptr %t5, i32 0, i32 0
  store ptr %t6, ptr %t7, align 8
  %t8 = load ptr, ptr %op.addr.0, align 8
  %t9 = load ptr, ptr %instr.addr, align 8
  %t10 = getelementptr inbounds %BinOp, ptr %t8, i32 0, i32 1
  store ptr %t9, ptr %t10, align 8
  %t11 = load ptr, ptr %op.addr.0, align 8
  %t12 = load i32, ptr %is-cmp.addr, align 4
  %t13 = getelementptr inbounds %BinOp, ptr %t11, i32 0, i32 2
  store i32 %t12, ptr %t13, align 4
  %t14 = load i32, ptr @g-num-binops, align 4
  %t15 = add nsw i32 %t14, 1
  store i32 %t15, ptr @g-num-binops, align 4
  ret void
}

define void @init-binops() {
entry:
  %t0 = sext i32 16 to i64
  %t1 = getelementptr %BinOp, ptr null, i32 1
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = mul nsw i64 %t0, %t2
  %t4 = call ptr @arena-alloc(i64 %t3)
  store ptr %t4, ptr @g-binops, align 8
  %t5 = getelementptr inbounds [2 x i8], ptr @.str.44, i64 0, i64 0
  %t6 = getelementptr inbounds [8 x i8], ptr @.str.45, i64 0, i64 0
  call void @add-binop(ptr %t5, ptr %t6, i32 0)
  %t7 = getelementptr inbounds [2 x i8], ptr @.str.46, i64 0, i64 0
  %t8 = getelementptr inbounds [8 x i8], ptr @.str.47, i64 0, i64 0
  call void @add-binop(ptr %t7, ptr %t8, i32 0)
  %t9 = getelementptr inbounds [2 x i8], ptr @.str.48, i64 0, i64 0
  %t10 = getelementptr inbounds [8 x i8], ptr @.str.49, i64 0, i64 0
  call void @add-binop(ptr %t9, ptr %t10, i32 0)
  %t11 = getelementptr inbounds [2 x i8], ptr @.str.50, i64 0, i64 0
  %t12 = getelementptr inbounds [5 x i8], ptr @.str.51, i64 0, i64 0
  call void @add-binop(ptr %t11, ptr %t12, i32 0)
  %t13 = getelementptr inbounds [2 x i8], ptr @.str.52, i64 0, i64 0
  %t14 = getelementptr inbounds [5 x i8], ptr @.str.53, i64 0, i64 0
  call void @add-binop(ptr %t13, ptr %t14, i32 0)
  %t15 = getelementptr inbounds [8 x i8], ptr @.str.54, i64 0, i64 0
  %t16 = getelementptr inbounds [4 x i8], ptr @.str.55, i64 0, i64 0
  call void @add-binop(ptr %t15, ptr %t16, i32 0)
  %t17 = getelementptr inbounds [7 x i8], ptr @.str.56, i64 0, i64 0
  %t18 = getelementptr inbounds [3 x i8], ptr @.str.57, i64 0, i64 0
  call void @add-binop(ptr %t17, ptr %t18, i32 0)
  %t19 = getelementptr inbounds [8 x i8], ptr @.str.58, i64 0, i64 0
  %t20 = getelementptr inbounds [4 x i8], ptr @.str.59, i64 0, i64 0
  call void @add-binop(ptr %t19, ptr %t20, i32 0)
  %t21 = getelementptr inbounds [8 x i8], ptr @.str.60, i64 0, i64 0
  %t22 = getelementptr inbounds [4 x i8], ptr @.str.61, i64 0, i64 0
  call void @add-binop(ptr %t21, ptr %t22, i32 0)
  %t23 = getelementptr inbounds [8 x i8], ptr @.str.62, i64 0, i64 0
  %t24 = getelementptr inbounds [5 x i8], ptr @.str.63, i64 0, i64 0
  call void @add-binop(ptr %t23, ptr %t24, i32 0)
  %t25 = getelementptr inbounds [2 x i8], ptr @.str.64, i64 0, i64 0
  %t26 = getelementptr inbounds [8 x i8], ptr @.str.65, i64 0, i64 0
  call void @add-binop(ptr %t25, ptr %t26, i32 1)
  %t27 = getelementptr inbounds [3 x i8], ptr @.str.66, i64 0, i64 0
  %t28 = getelementptr inbounds [8 x i8], ptr @.str.67, i64 0, i64 0
  call void @add-binop(ptr %t27, ptr %t28, i32 1)
  %t29 = getelementptr inbounds [2 x i8], ptr @.str.68, i64 0, i64 0
  %t30 = getelementptr inbounds [9 x i8], ptr @.str.69, i64 0, i64 0
  call void @add-binop(ptr %t29, ptr %t30, i32 1)
  %t31 = getelementptr inbounds [3 x i8], ptr @.str.70, i64 0, i64 0
  %t32 = getelementptr inbounds [9 x i8], ptr @.str.71, i64 0, i64 0
  call void @add-binop(ptr %t31, ptr %t32, i32 1)
  %t33 = getelementptr inbounds [2 x i8], ptr @.str.72, i64 0, i64 0
  %t34 = getelementptr inbounds [9 x i8], ptr @.str.73, i64 0, i64 0
  call void @add-binop(ptr %t33, ptr %t34, i32 1)
  %t35 = getelementptr inbounds [3 x i8], ptr @.str.74, i64 0, i64 0
  %t36 = getelementptr inbounds [9 x i8], ptr @.str.75, i64 0, i64 0
  call void @add-binop(ptr %t35, ptr %t36, i32 1)
  ret void
}

define ptr @lookup-binop(ptr %name.arg) {
entry:
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %i.addr.0 = alloca i32, align 4
  %op.addr.4 = alloca ptr, align 8
  store i32 0, ptr %i.addr.0, align 4
  br label %while.cond0
while.cond0:
  %t1 = load i32, ptr %i.addr.0, align 4
  %t2 = load i32, ptr @g-num-binops, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %while.body0, label %while.end0
while.body0:
  %t5 = load ptr, ptr @g-binops, align 8
  %t6 = load i32, ptr %i.addr.0, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds %BinOp, ptr %t5, i64 %t7
  store ptr %t8, ptr %op.addr.4, align 8
  %t9 = load ptr, ptr %op.addr.4, align 8
  %t10 = getelementptr inbounds %BinOp, ptr %t9, i32 0, i32 0
  %t11 = load ptr, ptr %t10, align 8
  %t12 = load ptr, ptr %name.addr, align 8
  %t13 = call i32 @strcmp(ptr %t11, ptr %t12)
  %t14 = icmp eq i32 %t13, 0
  br i1 %t14, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t15 = load ptr, ptr %op.addr.4, align 8
  ret ptr %t15
cond.end1:
  %t16 = load i32, ptr %i.addr.0, align 4
  %t17 = add nsw i32 %t16, 1
  store i32 %t17, ptr %i.addr.0, align 4
  br label %while.cond0
while.end0:
  ret ptr null
}

define ptr @emit-binop(ptr %call.arg, ptr %scope.arg, ptr %op.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %op.addr = alloca ptr, align 8
  store ptr %op.arg, ptr %op.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %bop.addr.2 = alloca ptr, align 8
  %a.addr.16 = alloca ptr, align 8
  %b.addr.23 = alloca ptr, align 8
  %and.val2 = alloca i1, align 1
  %tmp.addr.47 = alloca ptr, align 8
  %or.val5 = alloca i1, align 1
  %tmp.addr.103 = alloca ptr, align 8
  %rtype.addr.122 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t3 = load ptr, ptr %op.addr, align 8
  store ptr %t3, ptr %bop.addr.2, align 8
  %t4 = load ptr, ptr %cc.addr.0, align 8
  %t5 = getelementptr inbounds %Node, ptr %t4, i32 0, i32 5
  %t6 = load i32, ptr %t5, align 4
  %t7 = icmp ne i32 %t6, 3
  br i1 %t7, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t8 = load ptr, ptr %cc.addr.0, align 8
  %t9 = getelementptr inbounds %Node, ptr %t8, i32 0, i32 1
  %t10 = load i32, ptr %t9, align 4
  %t11 = getelementptr inbounds [18 x i8], ptr @.str.76, i64 0, i64 0
  %t12 = load ptr, ptr %bop.addr.2, align 8
  %t13 = getelementptr inbounds %BinOp, ptr %t12, i32 0, i32 0
  %t14 = load ptr, ptr %t13, align 8
  %t15 = call ptr @fmt-s(ptr %t11, ptr %t14)
  call void @die-at(i32 %t10, ptr %t15)
  br label %cond.end0
cond.end0:
  %t17 = load ptr, ptr %cc.addr.0, align 8
  %t18 = getelementptr inbounds %Node, ptr %t17, i32 0, i32 4
  %t19 = load ptr, ptr %t18, align 8
  %t20 = call ptr @node-at(ptr %t19, i32 1)
  %t21 = load ptr, ptr %scope.addr, align 8
  %t22 = call ptr @emit-node(ptr %t20, ptr %t21)
  store ptr %t22, ptr %a.addr.16, align 8
  %t24 = load ptr, ptr %cc.addr.0, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 4
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call ptr @node-at(ptr %t26, i32 2)
  %t28 = load ptr, ptr %scope.addr, align 8
  %t29 = call ptr @emit-node(ptr %t27, ptr %t28)
  store ptr %t29, ptr %b.addr.23, align 8
  %t30 = load ptr, ptr %a.addr.16, align 8
  %t31 = getelementptr inbounds %Val, ptr %t30, i32 0, i32 0
  %t32 = load ptr, ptr %t31, align 8
  %t33 = getelementptr inbounds %Type, ptr %t32, i32 0, i32 0
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp eq i32 %t34, 6
  store i1 %t35, ptr %and.val2, align 1
  br i1 %t35, label %and.rhs2, label %and.end2
and.rhs2:
  %t36 = load ptr, ptr %b.addr.23, align 8
  %t37 = getelementptr inbounds %Val, ptr %t36, i32 0, i32 0
  %t38 = load ptr, ptr %t37, align 8
  %t39 = getelementptr inbounds %Type, ptr %t38, i32 0, i32 0
  %t40 = load i32, ptr %t39, align 4
  %t41 = icmp eq i32 %t40, 6
  store i1 %t41, ptr %and.val2, align 1
  br label %and.end2
and.end2:
  %t42 = load i1, ptr %and.val2, align 1
  br i1 %t42, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t43 = load ptr, ptr %bop.addr.2, align 8
  %t44 = getelementptr inbounds %BinOp, ptr %t43, i32 0, i32 2
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp ne i32 %t45, 0
  br i1 %t46, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t48 = call ptr @new-tmp()
  store ptr %t48, ptr %tmp.addr.47, align 8
  %t49 = load ptr, ptr @g-body-stream, align 8
  %t50 = getelementptr inbounds [22 x i8], ptr @.str.77, i64 0, i64 0
  %t51 = load ptr, ptr %tmp.addr.47, align 8
  %t52 = load ptr, ptr %bop.addr.2, align 8
  %t53 = getelementptr inbounds %BinOp, ptr %t52, i32 0, i32 1
  %t54 = load ptr, ptr %t53, align 8
  %t55 = load ptr, ptr %a.addr.16, align 8
  %t56 = getelementptr inbounds %Val, ptr %t55, i32 0, i32 1
  %t57 = load ptr, ptr %t56, align 8
  %t58 = load ptr, ptr %b.addr.23, align 8
  %t59 = getelementptr inbounds %Val, ptr %t58, i32 0, i32 1
  %t60 = load ptr, ptr %t59, align 8
  %t61 = call i32 (ptr, ptr, ...) @fprintf(ptr %t49, ptr %t50, ptr %t51, ptr %t54, ptr %t57, ptr %t60)
  %t62 = load ptr, ptr @ty-i1, align 8
  %t63 = load ptr, ptr %tmp.addr.47, align 8
  %t64 = call ptr @alloc-val(ptr %t62, ptr %t63)
  ret ptr %t64
cond.end3:
  br label %cond.end1
cond.end1:
  %t65 = load ptr, ptr %a.addr.16, align 8
  %t66 = getelementptr inbounds %Val, ptr %t65, i32 0, i32 0
  %t67 = load ptr, ptr %t66, align 8
  %t68 = call i32 @is-int-type(ptr %t67)
  %t69 = icmp eq i32 %t68, 0
  store i1 %t69, ptr %or.val5, align 1
  br i1 %t69, label %or.end5, label %or.rhs5
or.rhs5:
  %t70 = load ptr, ptr %b.addr.23, align 8
  %t71 = getelementptr inbounds %Val, ptr %t70, i32 0, i32 0
  %t72 = load ptr, ptr %t71, align 8
  %t73 = call i32 @is-int-type(ptr %t72)
  %t74 = icmp eq i32 %t73, 0
  store i1 %t74, ptr %or.val5, align 1
  br label %or.end5
or.end5:
  %t75 = load i1, ptr %or.val5, align 1
  br i1 %t75, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t76 = load ptr, ptr %cc.addr.0, align 8
  %t77 = getelementptr inbounds %Node, ptr %t76, i32 0, i32 1
  %t78 = load i32, ptr %t77, align 4
  %t79 = getelementptr inbounds [28 x i8], ptr @.str.78, i64 0, i64 0
  %t80 = load ptr, ptr %bop.addr.2, align 8
  %t81 = getelementptr inbounds %BinOp, ptr %t80, i32 0, i32 0
  %t82 = load ptr, ptr %t81, align 8
  %t83 = call ptr @fmt-s(ptr %t79, ptr %t82)
  call void @die-at(i32 %t78, ptr %t83)
  br label %cond.end4
cond.end4:
  %t84 = load ptr, ptr %a.addr.16, align 8
  %t85 = getelementptr inbounds %Val, ptr %t84, i32 0, i32 0
  %t86 = load ptr, ptr %t85, align 8
  %t87 = getelementptr inbounds %Type, ptr %t86, i32 0, i32 0
  %t88 = load i32, ptr %t87, align 4
  %t89 = load ptr, ptr %b.addr.23, align 8
  %t90 = getelementptr inbounds %Val, ptr %t89, i32 0, i32 0
  %t91 = load ptr, ptr %t90, align 8
  %t92 = getelementptr inbounds %Type, ptr %t91, i32 0, i32 0
  %t93 = load i32, ptr %t92, align 4
  %t94 = icmp ne i32 %t88, %t93
  br i1 %t94, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t95 = load ptr, ptr %cc.addr.0, align 8
  %t96 = getelementptr inbounds %Node, ptr %t95, i32 0, i32 1
  %t97 = load i32, ptr %t96, align 4
  %t98 = getelementptr inbounds [25 x i8], ptr @.str.79, i64 0, i64 0
  %t99 = load ptr, ptr %bop.addr.2, align 8
  %t100 = getelementptr inbounds %BinOp, ptr %t99, i32 0, i32 0
  %t101 = load ptr, ptr %t100, align 8
  %t102 = call ptr @fmt-s(ptr %t98, ptr %t101)
  call void @die-at(i32 %t97, ptr %t102)
  br label %cond.end6
cond.end6:
  %t104 = call ptr @new-tmp()
  store ptr %t104, ptr %tmp.addr.103, align 8
  %t105 = load ptr, ptr @g-body-stream, align 8
  %t106 = getelementptr inbounds [21 x i8], ptr @.str.80, i64 0, i64 0
  %t107 = load ptr, ptr %tmp.addr.103, align 8
  %t108 = load ptr, ptr %bop.addr.2, align 8
  %t109 = getelementptr inbounds %BinOp, ptr %t108, i32 0, i32 1
  %t110 = load ptr, ptr %t109, align 8
  %t111 = load ptr, ptr %a.addr.16, align 8
  %t112 = getelementptr inbounds %Val, ptr %t111, i32 0, i32 0
  %t113 = load ptr, ptr %t112, align 8
  %t114 = call ptr @type-to-ir(ptr %t113)
  %t115 = load ptr, ptr %a.addr.16, align 8
  %t116 = getelementptr inbounds %Val, ptr %t115, i32 0, i32 1
  %t117 = load ptr, ptr %t116, align 8
  %t118 = load ptr, ptr %b.addr.23, align 8
  %t119 = getelementptr inbounds %Val, ptr %t118, i32 0, i32 1
  %t120 = load ptr, ptr %t119, align 8
  %t121 = call i32 (ptr, ptr, ...) @fprintf(ptr %t105, ptr %t106, ptr %t107, ptr %t110, ptr %t114, ptr %t117, ptr %t120)
  %t123 = load ptr, ptr %a.addr.16, align 8
  %t124 = getelementptr inbounds %Val, ptr %t123, i32 0, i32 0
  %t125 = load ptr, ptr %t124, align 8
  store ptr %t125, ptr %rtype.addr.122, align 8
  %t126 = load ptr, ptr %bop.addr.2, align 8
  %t127 = getelementptr inbounds %BinOp, ptr %t126, i32 0, i32 2
  %t128 = load i32, ptr %t127, align 4
  %t129 = icmp ne i32 %t128, 0
  br i1 %t129, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t130 = load ptr, ptr @ty-i1, align 8
  store ptr %t130, ptr %rtype.addr.122, align 8
  br label %cond.end7
cond.end7:
  %t131 = load ptr, ptr %rtype.addr.122, align 8
  %t132 = load ptr, ptr %tmp.addr.103, align 8
  %t133 = call ptr @alloc-val(ptr %t131, ptr %t132)
  ret ptr %t133
}

define ptr @emit-cast(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %type-node.addr.10 = alloca ptr, align 8
  %dst.addr.23 = alloca ptr, align 8
  %v.addr.31 = alloca ptr, align 8
  %src.addr.38 = alloca ptr, align 8
  %instr.addr.54 = alloca ptr, align 8
  %and.val4 = alloca i1, align 1
  %sw.addr.62 = alloca i32, align 4
  %dw.addr.65 = alloca i32, align 4
  %and.val7 = alloca i1, align 1
  %and.val9 = alloca i1, align 1
  %tmp.addr.97 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [20 x i8], ptr @.str.81, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %type-node.addr.10, align 8
  %t15 = load ptr, ptr %type-node.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %type-node.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [35 x i8], ptr @.str.82, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %type-node.addr.10, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 3
  %t26 = load ptr, ptr %t25, align 8
  %t27 = load ptr, ptr %type-node.addr.10, align 8
  %t28 = getelementptr inbounds %Node, ptr %t27, i32 0, i32 1
  %t29 = load i32, ptr %t28, align 4
  %t30 = call ptr @parse-type-name(ptr %t26, i32 %t29)
  store ptr %t30, ptr %dst.addr.23, align 8
  %t32 = load ptr, ptr %cc.addr.0, align 8
  %t33 = getelementptr inbounds %Node, ptr %t32, i32 0, i32 4
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call ptr @node-at(ptr %t34, i32 2)
  %t36 = load ptr, ptr %scope.addr, align 8
  %t37 = call ptr @emit-node(ptr %t35, ptr %t36)
  store ptr %t37, ptr %v.addr.31, align 8
  %t39 = load ptr, ptr %v.addr.31, align 8
  %t40 = getelementptr inbounds %Val, ptr %t39, i32 0, i32 0
  %t41 = load ptr, ptr %t40, align 8
  store ptr %t41, ptr %src.addr.38, align 8
  %t42 = load ptr, ptr %src.addr.38, align 8
  %t43 = getelementptr inbounds %Type, ptr %t42, i32 0, i32 0
  %t44 = load i32, ptr %t43, align 4
  %t45 = load ptr, ptr %dst.addr.23, align 8
  %t46 = getelementptr inbounds %Type, ptr %t45, i32 0, i32 0
  %t47 = load i32, ptr %t46, align 4
  %t48 = icmp eq i32 %t44, %t47
  br i1 %t48, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t49 = load ptr, ptr %dst.addr.23, align 8
  %t50 = load ptr, ptr %v.addr.31, align 8
  %t51 = getelementptr inbounds %Val, ptr %t50, i32 0, i32 1
  %t52 = load ptr, ptr %t51, align 8
  %t53 = call ptr @alloc-val(ptr %t49, ptr %t52)
  ret ptr %t53
cond.end2:
  store ptr null, ptr %instr.addr.54, align 8
  %t55 = load ptr, ptr %src.addr.38, align 8
  %t56 = call i32 @is-int-type(ptr %t55)
  %t57 = icmp ne i32 %t56, 0
  store i1 %t57, ptr %and.val4, align 1
  br i1 %t57, label %and.rhs4, label %and.end4
and.rhs4:
  %t58 = load ptr, ptr %dst.addr.23, align 8
  %t59 = call i32 @is-int-type(ptr %t58)
  %t60 = icmp ne i32 %t59, 0
  store i1 %t60, ptr %and.val4, align 1
  br label %and.end4
and.end4:
  %t61 = load i1, ptr %and.val4, align 1
  br i1 %t61, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t63 = load ptr, ptr %src.addr.38, align 8
  %t64 = call i32 @int-width(ptr %t63)
  store i32 %t64, ptr %sw.addr.62, align 4
  %t66 = load ptr, ptr %dst.addr.23, align 8
  %t67 = call i32 @int-width(ptr %t66)
  store i32 %t67, ptr %dw.addr.65, align 4
  %t68 = load i32, ptr %dw.addr.65, align 4
  %t69 = load i32, ptr %sw.addr.62, align 4
  %t70 = icmp slt i32 %t68, %t69
  br i1 %t70, label %cond.then5.0, label %cond.test5.1
cond.then5.0:
  %t71 = getelementptr inbounds [6 x i8], ptr @.str.83, i64 0, i64 0
  store ptr %t71, ptr %instr.addr.54, align 8
  br label %cond.end5
cond.test5.1:
  br i1 1, label %cond.then5.1, label %cond.end5
cond.then5.1:
  %t72 = getelementptr inbounds [5 x i8], ptr @.str.84, i64 0, i64 0
  store ptr %t72, ptr %instr.addr.54, align 8
  br label %cond.end5
cond.end5:
  br label %cond.end3
cond.end3:
  %t73 = load ptr, ptr %src.addr.38, align 8
  %t74 = call i32 @is-int-type(ptr %t73)
  %t75 = icmp ne i32 %t74, 0
  store i1 %t75, ptr %and.val7, align 1
  br i1 %t75, label %and.rhs7, label %and.end7
and.rhs7:
  %t76 = load ptr, ptr %dst.addr.23, align 8
  %t77 = getelementptr inbounds %Type, ptr %t76, i32 0, i32 0
  %t78 = load i32, ptr %t77, align 4
  %t79 = icmp eq i32 %t78, 6
  store i1 %t79, ptr %and.val7, align 1
  br label %and.end7
and.end7:
  %t80 = load i1, ptr %and.val7, align 1
  br i1 %t80, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t81 = getelementptr inbounds [9 x i8], ptr @.str.85, i64 0, i64 0
  store ptr %t81, ptr %instr.addr.54, align 8
  br label %cond.end6
cond.end6:
  %t82 = load ptr, ptr %src.addr.38, align 8
  %t83 = getelementptr inbounds %Type, ptr %t82, i32 0, i32 0
  %t84 = load i32, ptr %t83, align 4
  %t85 = icmp eq i32 %t84, 6
  store i1 %t85, ptr %and.val9, align 1
  br i1 %t85, label %and.rhs9, label %and.end9
and.rhs9:
  %t86 = load ptr, ptr %dst.addr.23, align 8
  %t87 = call i32 @is-int-type(ptr %t86)
  %t88 = icmp ne i32 %t87, 0
  store i1 %t88, ptr %and.val9, align 1
  br label %and.end9
and.end9:
  %t89 = load i1, ptr %and.val9, align 1
  br i1 %t89, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t90 = getelementptr inbounds [9 x i8], ptr @.str.86, i64 0, i64 0
  store ptr %t90, ptr %instr.addr.54, align 8
  br label %cond.end8
cond.end8:
  %t91 = load ptr, ptr %instr.addr.54, align 8
  %t92 = icmp eq ptr %t91, null
  br i1 %t92, label %cond.then10.0, label %cond.end10
cond.then10.0:
  %t93 = load ptr, ptr %cc.addr.0, align 8
  %t94 = getelementptr inbounds %Node, ptr %t93, i32 0, i32 1
  %t95 = load i32, ptr %t94, align 4
  %t96 = getelementptr inbounds [29 x i8], ptr @.str.87, i64 0, i64 0
  call void @die-at(i32 %t95, ptr %t96)
  br label %cond.end10
cond.end10:
  %t98 = call ptr @new-tmp()
  store ptr %t98, ptr %tmp.addr.97, align 8
  %t99 = load ptr, ptr @g-body-stream, align 8
  %t100 = getelementptr inbounds [23 x i8], ptr @.str.88, i64 0, i64 0
  %t101 = load ptr, ptr %tmp.addr.97, align 8
  %t102 = load ptr, ptr %instr.addr.54, align 8
  %t103 = load ptr, ptr %src.addr.38, align 8
  %t104 = call ptr @type-to-ir(ptr %t103)
  %t105 = load ptr, ptr %v.addr.31, align 8
  %t106 = getelementptr inbounds %Val, ptr %t105, i32 0, i32 1
  %t107 = load ptr, ptr %t106, align 8
  %t108 = load ptr, ptr %dst.addr.23, align 8
  %t109 = call ptr @type-to-ir(ptr %t108)
  %t110 = call i32 (ptr, ptr, ...) @fprintf(ptr %t99, ptr %t100, ptr %t101, ptr %t102, ptr %t104, ptr %t107, ptr %t109)
  %t111 = load ptr, ptr %dst.addr.23, align 8
  %t112 = load ptr, ptr %tmp.addr.97, align 8
  %t113 = call ptr @alloc-val(ptr %t111, ptr %t112)
  ret ptr %t113
}

define ptr @emit-field-get(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %pt.addr.17 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %or.val3 = alloca i1, align 1
  %fn-node.addr.41 = alloca ptr, align 8
  %sd.addr.54 = alloca ptr, align 8
  %idx.addr.60 = alloca i32, align 4
  %i.addr.61 = alloca i32, align 4
  %ftype.addr.98 = alloca ptr, align 8
  %gep.addr.106 = alloca ptr, align 8
  %val.addr.119 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [17 x i8], ptr @.str.89, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t18 = load ptr, ptr %p.addr.10, align 8
  %t19 = getelementptr inbounds %Val, ptr %t18, i32 0, i32 0
  %t20 = load ptr, ptr %t19, align 8
  store ptr %t20, ptr %pt.addr.17, align 8
  %t21 = load ptr, ptr %pt.addr.17, align 8
  %t22 = getelementptr inbounds %Type, ptr %t21, i32 0, i32 0
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp ne i32 %t23, 6
  store i1 %t24, ptr %or.val3, align 1
  br i1 %t24, label %or.end3, label %or.rhs3
or.rhs3:
  %t25 = load ptr, ptr %pt.addr.17, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val3, align 1
  br label %or.end3
or.end3:
  %t29 = load i1, ptr %or.val3, align 1
  store i1 %t29, ptr %or.val2, align 1
  br i1 %t29, label %or.end2, label %or.rhs2
or.rhs2:
  %t30 = load ptr, ptr %pt.addr.17, align 8
  %t31 = getelementptr inbounds %Type, ptr %t30, i32 0, i32 5
  %t32 = load ptr, ptr %t31, align 8
  %t33 = getelementptr inbounds %Type, ptr %t32, i32 0, i32 0
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp ne i32 %t34, 8
  store i1 %t35, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t36 = load i1, ptr %or.val2, align 1
  br i1 %t36, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t37 = load ptr, ptr %cc.addr.0, align 8
  %t38 = getelementptr inbounds %Node, ptr %t37, i32 0, i32 1
  %t39 = load i32, ptr %t38, align 4
  %t40 = getelementptr inbounds [37 x i8], ptr @.str.90, i64 0, i64 0
  call void @die-at(i32 %t39, ptr %t40)
  br label %cond.end1
cond.end1:
  %t42 = load ptr, ptr %cc.addr.0, align 8
  %t43 = getelementptr inbounds %Node, ptr %t42, i32 0, i32 4
  %t44 = load ptr, ptr %t43, align 8
  %t45 = call ptr @node-at(ptr %t44, i32 2)
  store ptr %t45, ptr %fn-node.addr.41, align 8
  %t46 = load ptr, ptr %fn-node.addr.41, align 8
  %t47 = getelementptr inbounds %Node, ptr %t46, i32 0, i32 0
  %t48 = load i32, ptr %t47, align 4
  %t49 = icmp ne i32 %t48, 2
  br i1 %t49, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t50 = load ptr, ptr %fn-node.addr.41, align 8
  %t51 = getelementptr inbounds %Node, ptr %t50, i32 0, i32 1
  %t52 = load i32, ptr %t51, align 4
  %t53 = getelementptr inbounds [29 x i8], ptr @.str.91, i64 0, i64 0
  call void @die-at(i32 %t52, ptr %t53)
  br label %cond.end4
cond.end4:
  %t55 = load ptr, ptr %pt.addr.17, align 8
  %t56 = getelementptr inbounds %Type, ptr %t55, i32 0, i32 5
  %t57 = load ptr, ptr %t56, align 8
  %t58 = getelementptr inbounds %Type, ptr %t57, i32 0, i32 6
  %t59 = load ptr, ptr %t58, align 8
  store ptr %t59, ptr %sd.addr.54, align 8
  store i32 -1, ptr %idx.addr.60, align 4
  store i32 0, ptr %i.addr.61, align 4
  br label %while.cond5
while.cond5:
  %t62 = load i32, ptr %i.addr.61, align 4
  %t63 = load ptr, ptr %sd.addr.54, align 8
  %t64 = getelementptr inbounds %StructDef, ptr %t63, i32 0, i32 3
  %t65 = load i32, ptr %t64, align 4
  %t66 = icmp slt i32 %t62, %t65
  br i1 %t66, label %while.body5, label %while.end5
while.body5:
  %t67 = load ptr, ptr %sd.addr.54, align 8
  %t68 = getelementptr inbounds %StructDef, ptr %t67, i32 0, i32 1
  %t69 = load ptr, ptr %t68, align 8
  %t70 = load i32, ptr %i.addr.61, align 4
  %t71 = sext i32 %t70 to i64
  %t72 = getelementptr inbounds ptr, ptr %t69, i64 %t71
  %t73 = load ptr, ptr %t72, align 8
  %t74 = load ptr, ptr %fn-node.addr.41, align 8
  %t75 = getelementptr inbounds %Node, ptr %t74, i32 0, i32 3
  %t76 = load ptr, ptr %t75, align 8
  %t77 = call i32 @strcmp(ptr %t73, ptr %t76)
  %t78 = icmp eq i32 %t77, 0
  br i1 %t78, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t79 = load i32, ptr %i.addr.61, align 4
  store i32 %t79, ptr %idx.addr.60, align 4
  %t80 = load ptr, ptr %sd.addr.54, align 8
  %t81 = getelementptr inbounds %StructDef, ptr %t80, i32 0, i32 3
  %t82 = load i32, ptr %t81, align 4
  store i32 %t82, ptr %i.addr.61, align 4
  br label %cond.end6
cond.end6:
  %t83 = load i32, ptr %i.addr.61, align 4
  %t84 = add nsw i32 %t83, 1
  store i32 %t84, ptr %i.addr.61, align 4
  br label %while.cond5
while.end5:
  %t85 = load i32, ptr %idx.addr.60, align 4
  %t86 = icmp slt i32 %t85, 0
  br i1 %t86, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t87 = load ptr, ptr %fn-node.addr.41, align 8
  %t88 = getelementptr inbounds %Node, ptr %t87, i32 0, i32 1
  %t89 = load i32, ptr %t88, align 4
  %t90 = getelementptr inbounds [32 x i8], ptr @.str.92, i64 0, i64 0
  %t91 = load ptr, ptr %fn-node.addr.41, align 8
  %t92 = getelementptr inbounds %Node, ptr %t91, i32 0, i32 3
  %t93 = load ptr, ptr %t92, align 8
  %t94 = load ptr, ptr %sd.addr.54, align 8
  %t95 = getelementptr inbounds %StructDef, ptr %t94, i32 0, i32 0
  %t96 = load ptr, ptr %t95, align 8
  %t97 = call ptr @fmt-2s(ptr %t90, ptr %t93, ptr %t96)
  call void @die-at(i32 %t89, ptr %t97)
  br label %cond.end7
cond.end7:
  %t99 = load ptr, ptr %sd.addr.54, align 8
  %t100 = getelementptr inbounds %StructDef, ptr %t99, i32 0, i32 2
  %t101 = load ptr, ptr %t100, align 8
  %t102 = load i32, ptr %idx.addr.60, align 4
  %t103 = sext i32 %t102 to i64
  %t104 = getelementptr inbounds ptr, ptr %t101, i64 %t103
  %t105 = load ptr, ptr %t104, align 8
  store ptr %t105, ptr %ftype.addr.98, align 8
  %t107 = call ptr @new-tmp()
  store ptr %t107, ptr %gep.addr.106, align 8
  %t108 = load ptr, ptr @g-body-stream, align 8
  %t109 = getelementptr inbounds [59 x i8], ptr @.str.93, i64 0, i64 0
  %t110 = load ptr, ptr %gep.addr.106, align 8
  %t111 = load ptr, ptr %sd.addr.54, align 8
  %t112 = getelementptr inbounds %StructDef, ptr %t111, i32 0, i32 0
  %t113 = load ptr, ptr %t112, align 8
  %t114 = load ptr, ptr %p.addr.10, align 8
  %t115 = getelementptr inbounds %Val, ptr %t114, i32 0, i32 1
  %t116 = load ptr, ptr %t115, align 8
  %t117 = load i32, ptr %idx.addr.60, align 4
  %t118 = call i32 (ptr, ptr, ...) @fprintf(ptr %t108, ptr %t109, ptr %t110, ptr %t113, ptr %t116, i32 %t117)
  %t120 = call ptr @new-tmp()
  store ptr %t120, ptr %val.addr.119, align 8
  %t121 = load ptr, ptr @g-body-stream, align 8
  %t122 = getelementptr inbounds [34 x i8], ptr @.str.94, i64 0, i64 0
  %t123 = load ptr, ptr %val.addr.119, align 8
  %t124 = load ptr, ptr %ftype.addr.98, align 8
  %t125 = call ptr @type-to-ir(ptr %t124)
  %t126 = load ptr, ptr %gep.addr.106, align 8
  %t127 = load ptr, ptr %ftype.addr.98, align 8
  %t128 = call i32 @type-size(ptr %t127)
  %t129 = call i32 (ptr, ptr, ...) @fprintf(ptr %t121, ptr %t122, ptr %t123, ptr %t125, ptr %t126, i32 %t128)
  %t130 = load ptr, ptr %ftype.addr.98, align 8
  %t131 = load ptr, ptr %val.addr.119, align 8
  %t132 = call ptr @alloc-val(ptr %t130, ptr %t131)
  ret ptr %t132
}

define ptr @emit-field-set(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %pt.addr.17 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %or.val3 = alloca i1, align 1
  %fn-node.addr.41 = alloca ptr, align 8
  %sd.addr.54 = alloca ptr, align 8
  %idx.addr.60 = alloca i32, align 4
  %i.addr.61 = alloca i32, align 4
  %ftype.addr.98 = alloca ptr, align 8
  %v.addr.106 = alloca ptr, align 8
  %gep.addr.130 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 4
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [21 x i8], ptr @.str.95, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t18 = load ptr, ptr %p.addr.10, align 8
  %t19 = getelementptr inbounds %Val, ptr %t18, i32 0, i32 0
  %t20 = load ptr, ptr %t19, align 8
  store ptr %t20, ptr %pt.addr.17, align 8
  %t21 = load ptr, ptr %pt.addr.17, align 8
  %t22 = getelementptr inbounds %Type, ptr %t21, i32 0, i32 0
  %t23 = load i32, ptr %t22, align 4
  %t24 = icmp ne i32 %t23, 6
  store i1 %t24, ptr %or.val3, align 1
  br i1 %t24, label %or.end3, label %or.rhs3
or.rhs3:
  %t25 = load ptr, ptr %pt.addr.17, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val3, align 1
  br label %or.end3
or.end3:
  %t29 = load i1, ptr %or.val3, align 1
  store i1 %t29, ptr %or.val2, align 1
  br i1 %t29, label %or.end2, label %or.rhs2
or.rhs2:
  %t30 = load ptr, ptr %pt.addr.17, align 8
  %t31 = getelementptr inbounds %Type, ptr %t30, i32 0, i32 5
  %t32 = load ptr, ptr %t31, align 8
  %t33 = getelementptr inbounds %Type, ptr %t32, i32 0, i32 0
  %t34 = load i32, ptr %t33, align 4
  %t35 = icmp ne i32 %t34, 8
  store i1 %t35, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t36 = load i1, ptr %or.val2, align 1
  br i1 %t36, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t37 = load ptr, ptr %cc.addr.0, align 8
  %t38 = getelementptr inbounds %Node, ptr %t37, i32 0, i32 1
  %t39 = load i32, ptr %t38, align 4
  %t40 = getelementptr inbounds [41 x i8], ptr @.str.96, i64 0, i64 0
  call void @die-at(i32 %t39, ptr %t40)
  br label %cond.end1
cond.end1:
  %t42 = load ptr, ptr %cc.addr.0, align 8
  %t43 = getelementptr inbounds %Node, ptr %t42, i32 0, i32 4
  %t44 = load ptr, ptr %t43, align 8
  %t45 = call ptr @node-at(ptr %t44, i32 2)
  store ptr %t45, ptr %fn-node.addr.41, align 8
  %t46 = load ptr, ptr %fn-node.addr.41, align 8
  %t47 = getelementptr inbounds %Node, ptr %t46, i32 0, i32 0
  %t48 = load i32, ptr %t47, align 4
  %t49 = icmp ne i32 %t48, 2
  br i1 %t49, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t50 = load ptr, ptr %fn-node.addr.41, align 8
  %t51 = getelementptr inbounds %Node, ptr %t50, i32 0, i32 1
  %t52 = load i32, ptr %t51, align 4
  %t53 = getelementptr inbounds [33 x i8], ptr @.str.97, i64 0, i64 0
  call void @die-at(i32 %t52, ptr %t53)
  br label %cond.end4
cond.end4:
  %t55 = load ptr, ptr %pt.addr.17, align 8
  %t56 = getelementptr inbounds %Type, ptr %t55, i32 0, i32 5
  %t57 = load ptr, ptr %t56, align 8
  %t58 = getelementptr inbounds %Type, ptr %t57, i32 0, i32 6
  %t59 = load ptr, ptr %t58, align 8
  store ptr %t59, ptr %sd.addr.54, align 8
  store i32 -1, ptr %idx.addr.60, align 4
  store i32 0, ptr %i.addr.61, align 4
  br label %while.cond5
while.cond5:
  %t62 = load i32, ptr %i.addr.61, align 4
  %t63 = load ptr, ptr %sd.addr.54, align 8
  %t64 = getelementptr inbounds %StructDef, ptr %t63, i32 0, i32 3
  %t65 = load i32, ptr %t64, align 4
  %t66 = icmp slt i32 %t62, %t65
  br i1 %t66, label %while.body5, label %while.end5
while.body5:
  %t67 = load ptr, ptr %sd.addr.54, align 8
  %t68 = getelementptr inbounds %StructDef, ptr %t67, i32 0, i32 1
  %t69 = load ptr, ptr %t68, align 8
  %t70 = load i32, ptr %i.addr.61, align 4
  %t71 = sext i32 %t70 to i64
  %t72 = getelementptr inbounds ptr, ptr %t69, i64 %t71
  %t73 = load ptr, ptr %t72, align 8
  %t74 = load ptr, ptr %fn-node.addr.41, align 8
  %t75 = getelementptr inbounds %Node, ptr %t74, i32 0, i32 3
  %t76 = load ptr, ptr %t75, align 8
  %t77 = call i32 @strcmp(ptr %t73, ptr %t76)
  %t78 = icmp eq i32 %t77, 0
  br i1 %t78, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t79 = load i32, ptr %i.addr.61, align 4
  store i32 %t79, ptr %idx.addr.60, align 4
  %t80 = load ptr, ptr %sd.addr.54, align 8
  %t81 = getelementptr inbounds %StructDef, ptr %t80, i32 0, i32 3
  %t82 = load i32, ptr %t81, align 4
  store i32 %t82, ptr %i.addr.61, align 4
  br label %cond.end6
cond.end6:
  %t83 = load i32, ptr %i.addr.61, align 4
  %t84 = add nsw i32 %t83, 1
  store i32 %t84, ptr %i.addr.61, align 4
  br label %while.cond5
while.end5:
  %t85 = load i32, ptr %idx.addr.60, align 4
  %t86 = icmp slt i32 %t85, 0
  br i1 %t86, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t87 = load ptr, ptr %fn-node.addr.41, align 8
  %t88 = getelementptr inbounds %Node, ptr %t87, i32 0, i32 1
  %t89 = load i32, ptr %t88, align 4
  %t90 = getelementptr inbounds [36 x i8], ptr @.str.98, i64 0, i64 0
  %t91 = load ptr, ptr %fn-node.addr.41, align 8
  %t92 = getelementptr inbounds %Node, ptr %t91, i32 0, i32 3
  %t93 = load ptr, ptr %t92, align 8
  %t94 = load ptr, ptr %sd.addr.54, align 8
  %t95 = getelementptr inbounds %StructDef, ptr %t94, i32 0, i32 0
  %t96 = load ptr, ptr %t95, align 8
  %t97 = call ptr @fmt-2s(ptr %t90, ptr %t93, ptr %t96)
  call void @die-at(i32 %t89, ptr %t97)
  br label %cond.end7
cond.end7:
  %t99 = load ptr, ptr %sd.addr.54, align 8
  %t100 = getelementptr inbounds %StructDef, ptr %t99, i32 0, i32 2
  %t101 = load ptr, ptr %t100, align 8
  %t102 = load i32, ptr %idx.addr.60, align 4
  %t103 = sext i32 %t102 to i64
  %t104 = getelementptr inbounds ptr, ptr %t101, i64 %t103
  %t105 = load ptr, ptr %t104, align 8
  store ptr %t105, ptr %ftype.addr.98, align 8
  %t107 = load ptr, ptr %cc.addr.0, align 8
  %t108 = getelementptr inbounds %Node, ptr %t107, i32 0, i32 4
  %t109 = load ptr, ptr %t108, align 8
  %t110 = call ptr @node-at(ptr %t109, i32 3)
  %t111 = load ptr, ptr %scope.addr, align 8
  %t112 = call ptr @emit-node(ptr %t110, ptr %t111)
  store ptr %t112, ptr %v.addr.106, align 8
  %t113 = load ptr, ptr %v.addr.106, align 8
  %t114 = getelementptr inbounds %Val, ptr %t113, i32 0, i32 0
  %t115 = load ptr, ptr %t114, align 8
  %t116 = getelementptr inbounds %Type, ptr %t115, i32 0, i32 0
  %t117 = load i32, ptr %t116, align 4
  %t118 = load ptr, ptr %ftype.addr.98, align 8
  %t119 = getelementptr inbounds %Type, ptr %t118, i32 0, i32 0
  %t120 = load i32, ptr %t119, align 4
  %t121 = icmp ne i32 %t117, %t120
  br i1 %t121, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t122 = load ptr, ptr %cc.addr.0, align 8
  %t123 = getelementptr inbounds %Node, ptr %t122, i32 0, i32 1
  %t124 = load i32, ptr %t123, align 4
  %t125 = getelementptr inbounds [36 x i8], ptr @.str.99, i64 0, i64 0
  %t126 = load ptr, ptr %fn-node.addr.41, align 8
  %t127 = getelementptr inbounds %Node, ptr %t126, i32 0, i32 3
  %t128 = load ptr, ptr %t127, align 8
  %t129 = call ptr @fmt-s(ptr %t125, ptr %t128)
  call void @die-at(i32 %t124, ptr %t129)
  br label %cond.end8
cond.end8:
  %t131 = call ptr @new-tmp()
  store ptr %t131, ptr %gep.addr.130, align 8
  %t132 = load ptr, ptr @g-body-stream, align 8
  %t133 = getelementptr inbounds [59 x i8], ptr @.str.100, i64 0, i64 0
  %t134 = load ptr, ptr %gep.addr.130, align 8
  %t135 = load ptr, ptr %sd.addr.54, align 8
  %t136 = getelementptr inbounds %StructDef, ptr %t135, i32 0, i32 0
  %t137 = load ptr, ptr %t136, align 8
  %t138 = load ptr, ptr %p.addr.10, align 8
  %t139 = getelementptr inbounds %Val, ptr %t138, i32 0, i32 1
  %t140 = load ptr, ptr %t139, align 8
  %t141 = load i32, ptr %idx.addr.60, align 4
  %t142 = call i32 (ptr, ptr, ...) @fprintf(ptr %t132, ptr %t133, ptr %t134, ptr %t137, ptr %t140, i32 %t141)
  %t143 = load ptr, ptr @g-body-stream, align 8
  %t144 = getelementptr inbounds [33 x i8], ptr @.str.101, i64 0, i64 0
  %t145 = load ptr, ptr %ftype.addr.98, align 8
  %t146 = call ptr @type-to-ir(ptr %t145)
  %t147 = load ptr, ptr %v.addr.106, align 8
  %t148 = getelementptr inbounds %Val, ptr %t147, i32 0, i32 1
  %t149 = load ptr, ptr %t148, align 8
  %t150 = load ptr, ptr %gep.addr.130, align 8
  %t151 = load ptr, ptr %ftype.addr.98, align 8
  %t152 = call i32 @type-size(ptr %t151)
  %t153 = call i32 (ptr, ptr, ...) @fprintf(ptr %t143, ptr %t144, ptr %t146, ptr %t149, ptr %t150, i32 %t152)
  %t154 = load ptr, ptr @ty-void, align 8
  %t155 = call ptr @alloc-val(ptr %t154, ptr null)
  ret ptr %t155
}

define ptr @emit-sizeof(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %tn.addr.10 = alloca ptr, align 8
  %ty.addr.23 = alloca ptr, align 8
  %gep.addr.31 = alloca ptr, align 8
  %sz.addr.39 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [21 x i8], ptr @.str.102, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %tn.addr.10, align 8
  %t15 = load ptr, ptr %tn.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %tn.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [30 x i8], ptr @.str.103, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %tn.addr.10, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 3
  %t26 = load ptr, ptr %t25, align 8
  %t27 = load ptr, ptr %tn.addr.10, align 8
  %t28 = getelementptr inbounds %Node, ptr %t27, i32 0, i32 1
  %t29 = load i32, ptr %t28, align 4
  %t30 = call ptr @parse-type-name(ptr %t26, i32 %t29)
  store ptr %t30, ptr %ty.addr.23, align 8
  %t32 = call ptr @new-tmp()
  store ptr %t32, ptr %gep.addr.31, align 8
  %t33 = load ptr, ptr @g-body-stream, align 8
  %t34 = getelementptr inbounds [42 x i8], ptr @.str.104, i64 0, i64 0
  %t35 = load ptr, ptr %gep.addr.31, align 8
  %t36 = load ptr, ptr %ty.addr.23, align 8
  %t37 = call ptr @type-to-ir(ptr %t36)
  %t38 = call i32 (ptr, ptr, ...) @fprintf(ptr %t33, ptr %t34, ptr %t35, ptr %t37)
  %t40 = call ptr @new-tmp()
  store ptr %t40, ptr %sz.addr.39, align 8
  %t41 = load ptr, ptr @g-body-stream, align 8
  %t42 = getelementptr inbounds [31 x i8], ptr @.str.105, i64 0, i64 0
  %t43 = load ptr, ptr %sz.addr.39, align 8
  %t44 = load ptr, ptr %gep.addr.31, align 8
  %t45 = call i32 (ptr, ptr, ...) @fprintf(ptr %t41, ptr %t42, ptr %t43, ptr %t44)
  %t46 = load ptr, ptr @ty-i64, align 8
  %t47 = load ptr, ptr %sz.addr.39, align 8
  %t48 = call ptr @alloc-val(ptr %t46, ptr %t47)
  ret ptr %t48
}

define ptr @emit-alloca-form(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %and.val1 = alloca i1, align 1
  %tn.addr.15 = alloca ptr, align 8
  %ty.addr.28 = alloca ptr, align 8
  %slot.addr.36 = alloca ptr, align 8
  %pt.addr.38 = alloca ptr, align 8
  %nv.addr.47 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  store i1 %t5, ptr %and.val1, align 1
  br i1 %t5, label %and.rhs1, label %and.end1
and.rhs1:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 5
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp ne i32 %t8, 3
  store i1 %t9, ptr %and.val1, align 1
  br label %and.end1
and.end1:
  %t10 = load i1, ptr %and.val1, align 1
  br i1 %t10, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 1
  %t13 = load i32, ptr %t12, align 4
  %t14 = getelementptr inbounds [27 x i8], ptr @.str.106, i64 0, i64 0
  call void @die-at(i32 %t13, ptr %t14)
  br label %cond.end0
cond.end0:
  %t16 = load ptr, ptr %cc.addr.0, align 8
  %t17 = getelementptr inbounds %Node, ptr %t16, i32 0, i32 4
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call ptr @node-at(ptr %t18, i32 1)
  store ptr %t19, ptr %tn.addr.15, align 8
  %t20 = load ptr, ptr %tn.addr.15, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 0
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t22, 2
  br i1 %t23, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t24 = load ptr, ptr %tn.addr.15, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 1
  %t26 = load i32, ptr %t25, align 4
  %t27 = getelementptr inbounds [36 x i8], ptr @.str.107, i64 0, i64 0
  call void @die-at(i32 %t26, ptr %t27)
  br label %cond.end2
cond.end2:
  %t29 = load ptr, ptr %tn.addr.15, align 8
  %t30 = getelementptr inbounds %Node, ptr %t29, i32 0, i32 3
  %t31 = load ptr, ptr %t30, align 8
  %t32 = load ptr, ptr %tn.addr.15, align 8
  %t33 = getelementptr inbounds %Node, ptr %t32, i32 0, i32 1
  %t34 = load i32, ptr %t33, align 4
  %t35 = call ptr @parse-type-name(ptr %t31, i32 %t34)
  store ptr %t35, ptr %ty.addr.28, align 8
  %t37 = call ptr @new-tmp()
  store ptr %t37, ptr %slot.addr.36, align 8
  %t39 = call ptr @make-type(i32 6)
  store ptr %t39, ptr %pt.addr.38, align 8
  %t40 = load ptr, ptr %pt.addr.38, align 8
  %t41 = load ptr, ptr %ty.addr.28, align 8
  %t42 = getelementptr inbounds %Type, ptr %t40, i32 0, i32 5
  store ptr %t41, ptr %t42, align 8
  %t43 = load ptr, ptr %cc.addr.0, align 8
  %t44 = getelementptr inbounds %Node, ptr %t43, i32 0, i32 5
  %t45 = load i32, ptr %t44, align 4
  %t46 = icmp eq i32 %t45, 3
  br i1 %t46, label %cond.then3.0, label %cond.test3.1
cond.then3.0:
  %t48 = load ptr, ptr %cc.addr.0, align 8
  %t49 = getelementptr inbounds %Node, ptr %t48, i32 0, i32 4
  %t50 = load ptr, ptr %t49, align 8
  %t51 = call ptr @node-at(ptr %t50, i32 2)
  %t52 = load ptr, ptr %scope.addr, align 8
  %t53 = call ptr @emit-node(ptr %t51, ptr %t52)
  store ptr %t53, ptr %nv.addr.47, align 8
  %t54 = load ptr, ptr @g-body-stream, align 8
  %t55 = getelementptr inbounds [36 x i8], ptr @.str.108, i64 0, i64 0
  %t56 = load ptr, ptr %slot.addr.36, align 8
  %t57 = load ptr, ptr %ty.addr.28, align 8
  %t58 = call ptr @type-to-ir(ptr %t57)
  %t59 = load ptr, ptr %nv.addr.47, align 8
  %t60 = getelementptr inbounds %Val, ptr %t59, i32 0, i32 1
  %t61 = load ptr, ptr %t60, align 8
  %t62 = load ptr, ptr %ty.addr.28, align 8
  %t63 = call i32 @type-size(ptr %t62)
  %t64 = call i32 (ptr, ptr, ...) @fprintf(ptr %t54, ptr %t55, ptr %t56, ptr %t58, ptr %t61, i32 %t63)
  br label %cond.end3
cond.test3.1:
  br i1 1, label %cond.then3.1, label %cond.end3
cond.then3.1:
  %t65 = load ptr, ptr @g-entry-stream, align 8
  %t66 = getelementptr inbounds [28 x i8], ptr @.str.109, i64 0, i64 0
  %t67 = load ptr, ptr %slot.addr.36, align 8
  %t68 = load ptr, ptr %ty.addr.28, align 8
  %t69 = call ptr @type-to-ir(ptr %t68)
  %t70 = load ptr, ptr %ty.addr.28, align 8
  %t71 = call i32 @type-size(ptr %t70)
  %t72 = call i32 (ptr, ptr, ...) @fprintf(ptr %t65, ptr %t66, ptr %t67, ptr %t69, i32 %t71)
  br label %cond.end3
cond.end3:
  %t73 = load ptr, ptr %pt.addr.38, align 8
  %t74 = load ptr, ptr %slot.addr.36, align 8
  %t75 = call ptr @alloc-val(ptr %t73, ptr %t74)
  ret ptr %t75
}

define ptr @emit-aref(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %idx.addr.34 = alloca ptr, align 8
  %idx64.addr.50 = alloca ptr, align 8
  %t.addr.60 = alloca ptr, align 8
  %elem.addr.74 = alloca ptr, align 8
  %gep.addr.80 = alloca ptr, align 8
  %val.addr.92 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [20 x i8], ptr @.str.110, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t17 = load ptr, ptr %p.addr.10, align 8
  %t18 = getelementptr inbounds %Val, ptr %t17, i32 0, i32 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds %Type, ptr %t19, i32 0, i32 0
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 6
  store i1 %t22, ptr %or.val2, align 1
  br i1 %t22, label %or.end2, label %or.rhs2
or.rhs2:
  %t23 = load ptr, ptr %p.addr.10, align 8
  %t24 = getelementptr inbounds %Val, ptr %t23, i32 0, i32 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t29 = load i1, ptr %or.val2, align 1
  br i1 %t29, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t30 = load ptr, ptr %cc.addr.0, align 8
  %t31 = getelementptr inbounds %Node, ptr %t30, i32 0, i32 1
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds [36 x i8], ptr @.str.111, i64 0, i64 0
  call void @die-at(i32 %t32, ptr %t33)
  br label %cond.end1
cond.end1:
  %t35 = load ptr, ptr %cc.addr.0, align 8
  %t36 = getelementptr inbounds %Node, ptr %t35, i32 0, i32 4
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call ptr @node-at(ptr %t37, i32 2)
  %t39 = load ptr, ptr %scope.addr, align 8
  %t40 = call ptr @emit-node(ptr %t38, ptr %t39)
  store ptr %t40, ptr %idx.addr.34, align 8
  %t41 = load ptr, ptr %idx.addr.34, align 8
  %t42 = getelementptr inbounds %Val, ptr %t41, i32 0, i32 0
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call i32 @is-int-type(ptr %t43)
  %t45 = icmp eq i32 %t44, 0
  br i1 %t45, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t46 = load ptr, ptr %cc.addr.0, align 8
  %t47 = getelementptr inbounds %Node, ptr %t46, i32 0, i32 1
  %t48 = load i32, ptr %t47, align 4
  %t49 = getelementptr inbounds [28 x i8], ptr @.str.112, i64 0, i64 0
  call void @die-at(i32 %t48, ptr %t49)
  br label %cond.end3
cond.end3:
  %t51 = load ptr, ptr %idx.addr.34, align 8
  %t52 = getelementptr inbounds %Val, ptr %t51, i32 0, i32 1
  %t53 = load ptr, ptr %t52, align 8
  store ptr %t53, ptr %idx64.addr.50, align 8
  %t54 = load ptr, ptr %idx.addr.34, align 8
  %t55 = getelementptr inbounds %Val, ptr %t54, i32 0, i32 0
  %t56 = load ptr, ptr %t55, align 8
  %t57 = getelementptr inbounds %Type, ptr %t56, i32 0, i32 0
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, 5
  br i1 %t59, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t61 = call ptr @new-tmp()
  store ptr %t61, ptr %t.addr.60, align 8
  %t62 = load ptr, ptr @g-body-stream, align 8
  %t63 = getelementptr inbounds [26 x i8], ptr @.str.113, i64 0, i64 0
  %t64 = load ptr, ptr %t.addr.60, align 8
  %t65 = load ptr, ptr %idx.addr.34, align 8
  %t66 = getelementptr inbounds %Val, ptr %t65, i32 0, i32 0
  %t67 = load ptr, ptr %t66, align 8
  %t68 = call ptr @type-to-ir(ptr %t67)
  %t69 = load ptr, ptr %idx.addr.34, align 8
  %t70 = getelementptr inbounds %Val, ptr %t69, i32 0, i32 1
  %t71 = load ptr, ptr %t70, align 8
  %t72 = call i32 (ptr, ptr, ...) @fprintf(ptr %t62, ptr %t63, ptr %t64, ptr %t68, ptr %t71)
  %t73 = load ptr, ptr %t.addr.60, align 8
  store ptr %t73, ptr %idx64.addr.50, align 8
  br label %cond.end4
cond.end4:
  %t75 = load ptr, ptr %p.addr.10, align 8
  %t76 = getelementptr inbounds %Val, ptr %t75, i32 0, i32 0
  %t77 = load ptr, ptr %t76, align 8
  %t78 = getelementptr inbounds %Type, ptr %t77, i32 0, i32 5
  %t79 = load ptr, ptr %t78, align 8
  store ptr %t79, ptr %elem.addr.74, align 8
  %t81 = call ptr @new-tmp()
  store ptr %t81, ptr %gep.addr.80, align 8
  %t82 = load ptr, ptr @g-body-stream, align 8
  %t83 = getelementptr inbounds [50 x i8], ptr @.str.114, i64 0, i64 0
  %t84 = load ptr, ptr %gep.addr.80, align 8
  %t85 = load ptr, ptr %elem.addr.74, align 8
  %t86 = call ptr @type-to-ir(ptr %t85)
  %t87 = load ptr, ptr %p.addr.10, align 8
  %t88 = getelementptr inbounds %Val, ptr %t87, i32 0, i32 1
  %t89 = load ptr, ptr %t88, align 8
  %t90 = load ptr, ptr %idx64.addr.50, align 8
  %t91 = call i32 (ptr, ptr, ...) @fprintf(ptr %t82, ptr %t83, ptr %t84, ptr %t86, ptr %t89, ptr %t90)
  %t93 = call ptr @new-tmp()
  store ptr %t93, ptr %val.addr.92, align 8
  %t94 = load ptr, ptr @g-body-stream, align 8
  %t95 = getelementptr inbounds [34 x i8], ptr @.str.115, i64 0, i64 0
  %t96 = load ptr, ptr %val.addr.92, align 8
  %t97 = load ptr, ptr %elem.addr.74, align 8
  %t98 = call ptr @type-to-ir(ptr %t97)
  %t99 = load ptr, ptr %gep.addr.80, align 8
  %t100 = load ptr, ptr %elem.addr.74, align 8
  %t101 = call i32 @type-size(ptr %t100)
  %t102 = call i32 (ptr, ptr, ...) @fprintf(ptr %t94, ptr %t95, ptr %t96, ptr %t98, ptr %t99, i32 %t101)
  %t103 = load ptr, ptr %elem.addr.74, align 8
  %t104 = load ptr, ptr %val.addr.92, align 8
  %t105 = call ptr @alloc-val(ptr %t103, ptr %t104)
  ret ptr %t105
}

define ptr @emit-aset(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %idx.addr.34 = alloca ptr, align 8
  %idx64.addr.50 = alloca ptr, align 8
  %t.addr.60 = alloca ptr, align 8
  %elem.addr.74 = alloca ptr, align 8
  %v.addr.80 = alloca ptr, align 8
  %gep.addr.100 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 4
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [21 x i8], ptr @.str.116, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t17 = load ptr, ptr %p.addr.10, align 8
  %t18 = getelementptr inbounds %Val, ptr %t17, i32 0, i32 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds %Type, ptr %t19, i32 0, i32 0
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 6
  store i1 %t22, ptr %or.val2, align 1
  br i1 %t22, label %or.end2, label %or.rhs2
or.rhs2:
  %t23 = load ptr, ptr %p.addr.10, align 8
  %t24 = getelementptr inbounds %Val, ptr %t23, i32 0, i32 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t29 = load i1, ptr %or.val2, align 1
  br i1 %t29, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t30 = load ptr, ptr %cc.addr.0, align 8
  %t31 = getelementptr inbounds %Node, ptr %t30, i32 0, i32 1
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds [37 x i8], ptr @.str.117, i64 0, i64 0
  call void @die-at(i32 %t32, ptr %t33)
  br label %cond.end1
cond.end1:
  %t35 = load ptr, ptr %cc.addr.0, align 8
  %t36 = getelementptr inbounds %Node, ptr %t35, i32 0, i32 4
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call ptr @node-at(ptr %t37, i32 2)
  %t39 = load ptr, ptr %scope.addr, align 8
  %t40 = call ptr @emit-node(ptr %t38, ptr %t39)
  store ptr %t40, ptr %idx.addr.34, align 8
  %t41 = load ptr, ptr %idx.addr.34, align 8
  %t42 = getelementptr inbounds %Val, ptr %t41, i32 0, i32 0
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call i32 @is-int-type(ptr %t43)
  %t45 = icmp eq i32 %t44, 0
  br i1 %t45, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t46 = load ptr, ptr %cc.addr.0, align 8
  %t47 = getelementptr inbounds %Node, ptr %t46, i32 0, i32 1
  %t48 = load i32, ptr %t47, align 4
  %t49 = getelementptr inbounds [29 x i8], ptr @.str.118, i64 0, i64 0
  call void @die-at(i32 %t48, ptr %t49)
  br label %cond.end3
cond.end3:
  %t51 = load ptr, ptr %idx.addr.34, align 8
  %t52 = getelementptr inbounds %Val, ptr %t51, i32 0, i32 1
  %t53 = load ptr, ptr %t52, align 8
  store ptr %t53, ptr %idx64.addr.50, align 8
  %t54 = load ptr, ptr %idx.addr.34, align 8
  %t55 = getelementptr inbounds %Val, ptr %t54, i32 0, i32 0
  %t56 = load ptr, ptr %t55, align 8
  %t57 = getelementptr inbounds %Type, ptr %t56, i32 0, i32 0
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, 5
  br i1 %t59, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t61 = call ptr @new-tmp()
  store ptr %t61, ptr %t.addr.60, align 8
  %t62 = load ptr, ptr @g-body-stream, align 8
  %t63 = getelementptr inbounds [26 x i8], ptr @.str.119, i64 0, i64 0
  %t64 = load ptr, ptr %t.addr.60, align 8
  %t65 = load ptr, ptr %idx.addr.34, align 8
  %t66 = getelementptr inbounds %Val, ptr %t65, i32 0, i32 0
  %t67 = load ptr, ptr %t66, align 8
  %t68 = call ptr @type-to-ir(ptr %t67)
  %t69 = load ptr, ptr %idx.addr.34, align 8
  %t70 = getelementptr inbounds %Val, ptr %t69, i32 0, i32 1
  %t71 = load ptr, ptr %t70, align 8
  %t72 = call i32 (ptr, ptr, ...) @fprintf(ptr %t62, ptr %t63, ptr %t64, ptr %t68, ptr %t71)
  %t73 = load ptr, ptr %t.addr.60, align 8
  store ptr %t73, ptr %idx64.addr.50, align 8
  br label %cond.end4
cond.end4:
  %t75 = load ptr, ptr %p.addr.10, align 8
  %t76 = getelementptr inbounds %Val, ptr %t75, i32 0, i32 0
  %t77 = load ptr, ptr %t76, align 8
  %t78 = getelementptr inbounds %Type, ptr %t77, i32 0, i32 5
  %t79 = load ptr, ptr %t78, align 8
  store ptr %t79, ptr %elem.addr.74, align 8
  %t81 = load ptr, ptr %cc.addr.0, align 8
  %t82 = getelementptr inbounds %Node, ptr %t81, i32 0, i32 4
  %t83 = load ptr, ptr %t82, align 8
  %t84 = call ptr @node-at(ptr %t83, i32 3)
  %t85 = load ptr, ptr %scope.addr, align 8
  %t86 = call ptr @emit-node(ptr %t84, ptr %t85)
  store ptr %t86, ptr %v.addr.80, align 8
  %t87 = load ptr, ptr %v.addr.80, align 8
  %t88 = getelementptr inbounds %Val, ptr %t87, i32 0, i32 0
  %t89 = load ptr, ptr %t88, align 8
  %t90 = getelementptr inbounds %Type, ptr %t89, i32 0, i32 0
  %t91 = load i32, ptr %t90, align 4
  %t92 = load ptr, ptr %elem.addr.74, align 8
  %t93 = getelementptr inbounds %Type, ptr %t92, i32 0, i32 0
  %t94 = load i32, ptr %t93, align 4
  %t95 = icmp ne i32 %t91, %t94
  br i1 %t95, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t96 = load ptr, ptr %cc.addr.0, align 8
  %t97 = getelementptr inbounds %Node, ptr %t96, i32 0, i32 1
  %t98 = load i32, ptr %t97, align 4
  %t99 = getelementptr inbounds [27 x i8], ptr @.str.120, i64 0, i64 0
  call void @die-at(i32 %t98, ptr %t99)
  br label %cond.end5
cond.end5:
  %t101 = call ptr @new-tmp()
  store ptr %t101, ptr %gep.addr.100, align 8
  %t102 = load ptr, ptr @g-body-stream, align 8
  %t103 = getelementptr inbounds [50 x i8], ptr @.str.121, i64 0, i64 0
  %t104 = load ptr, ptr %gep.addr.100, align 8
  %t105 = load ptr, ptr %elem.addr.74, align 8
  %t106 = call ptr @type-to-ir(ptr %t105)
  %t107 = load ptr, ptr %p.addr.10, align 8
  %t108 = getelementptr inbounds %Val, ptr %t107, i32 0, i32 1
  %t109 = load ptr, ptr %t108, align 8
  %t110 = load ptr, ptr %idx64.addr.50, align 8
  %t111 = call i32 (ptr, ptr, ...) @fprintf(ptr %t102, ptr %t103, ptr %t104, ptr %t106, ptr %t109, ptr %t110)
  %t112 = load ptr, ptr @g-body-stream, align 8
  %t113 = getelementptr inbounds [33 x i8], ptr @.str.122, i64 0, i64 0
  %t114 = load ptr, ptr %elem.addr.74, align 8
  %t115 = call ptr @type-to-ir(ptr %t114)
  %t116 = load ptr, ptr %v.addr.80, align 8
  %t117 = getelementptr inbounds %Val, ptr %t116, i32 0, i32 1
  %t118 = load ptr, ptr %t117, align 8
  %t119 = load ptr, ptr %gep.addr.100, align 8
  %t120 = load ptr, ptr %elem.addr.74, align 8
  %t121 = call i32 @type-size(ptr %t120)
  %t122 = call i32 (ptr, ptr, ...) @fprintf(ptr %t112, ptr %t113, ptr %t115, ptr %t118, ptr %t119, i32 %t121)
  %t123 = load ptr, ptr @ty-void, align 8
  %t124 = call ptr @alloc-val(ptr %t123, ptr null)
  ret ptr %t124
}

define ptr @emit-char(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %arg.addr.10 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [19 x i8], ptr @.str.123, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %arg.addr.10, align 8
  %t15 = load ptr, ptr %arg.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 1
  store i1 %t18, ptr %or.val2, align 1
  br i1 %t18, label %or.end2, label %or.rhs2
or.rhs2:
  %t19 = load ptr, ptr %arg.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 3
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call i64 @strlen(ptr %t21)
  %t23 = sext i32 1 to i64
  %t24 = icmp ne i64 %t22, %t23
  store i1 %t24, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t25 = load i1, ptr %or.val2, align 1
  br i1 %t25, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t26 = load ptr, ptr %arg.addr.10, align 8
  %t27 = getelementptr inbounds %Node, ptr %t26, i32 0, i32 1
  %t28 = load i32, ptr %t27, align 4
  %t29 = getelementptr inbounds [37 x i8], ptr @.str.124, i64 0, i64 0
  call void @die-at(i32 %t28, ptr %t29)
  br label %cond.end1
cond.end1:
  %t30 = load ptr, ptr @ty-i8, align 8
  %t31 = getelementptr inbounds [3 x i8], ptr @.str.125, i64 0, i64 0
  %t32 = load ptr, ptr %arg.addr.10, align 8
  %t33 = getelementptr inbounds %Node, ptr %t32, i32 0, i32 3
  %t34 = load ptr, ptr %t33, align 8
  %t35 = sext i32 0 to i64
  %t36 = call i32 @char-at(ptr %t34, i64 %t35)
  %t37 = call ptr @fmt-i32(ptr %t31, i32 %t36)
  %t38 = call ptr @alloc-val(ptr %t30, ptr %t37)
  ret ptr %t38
}

define ptr @emit-addr-of(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %target.addr.10 = alloca ptr, align 8
  %sym.addr.23 = alloca ptr, align 8
  %or.val3 = alloca i1, align 1
  %pt.addr.44 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [22 x i8], ptr @.str.126, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %target.addr.10, align 8
  %t15 = load ptr, ptr %target.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %target.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [31 x i8], ptr @.str.127, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %scope.addr, align 8
  %t25 = load ptr, ptr %target.addr.10, align 8
  %t26 = getelementptr inbounds %Node, ptr %t25, i32 0, i32 3
  %t27 = load ptr, ptr %t26, align 8
  %t28 = call ptr @scope-lookup(ptr %t24, ptr %t27)
  store ptr %t28, ptr %sym.addr.23, align 8
  %t29 = load ptr, ptr %sym.addr.23, align 8
  %t30 = icmp eq ptr %t29, null
  store i1 %t30, ptr %or.val3, align 1
  br i1 %t30, label %or.end3, label %or.rhs3
or.rhs3:
  %t31 = load ptr, ptr %sym.addr.23, align 8
  %t32 = getelementptr inbounds %Sym, ptr %t31, i32 0, i32 3
  %t33 = load i32, ptr %t32, align 4
  %t34 = icmp eq i32 %t33, 0
  store i1 %t34, ptr %or.val3, align 1
  br label %or.end3
or.end3:
  %t35 = load i1, ptr %or.val3, align 1
  br i1 %t35, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t36 = load ptr, ptr %target.addr.10, align 8
  %t37 = getelementptr inbounds %Node, ptr %t36, i32 0, i32 1
  %t38 = load i32, ptr %t37, align 4
  %t39 = getelementptr inbounds [30 x i8], ptr @.str.128, i64 0, i64 0
  %t40 = load ptr, ptr %target.addr.10, align 8
  %t41 = getelementptr inbounds %Node, ptr %t40, i32 0, i32 3
  %t42 = load ptr, ptr %t41, align 8
  %t43 = call ptr @fmt-s(ptr %t39, ptr %t42)
  call void @die-at(i32 %t38, ptr %t43)
  br label %cond.end2
cond.end2:
  %t45 = call ptr @make-type(i32 6)
  store ptr %t45, ptr %pt.addr.44, align 8
  %t46 = load ptr, ptr %pt.addr.44, align 8
  %t47 = load ptr, ptr %sym.addr.23, align 8
  %t48 = getelementptr inbounds %Sym, ptr %t47, i32 0, i32 1
  %t49 = load ptr, ptr %t48, align 8
  %t50 = getelementptr inbounds %Type, ptr %t46, i32 0, i32 5
  store ptr %t49, ptr %t50, align 8
  %t51 = load ptr, ptr %pt.addr.44, align 8
  %t52 = load ptr, ptr %sym.addr.23, align 8
  %t53 = getelementptr inbounds %Sym, ptr %t52, i32 0, i32 2
  %t54 = load ptr, ptr %t53, align 8
  %t55 = call ptr @alloc-val(ptr %t51, ptr %t54)
  ret ptr %t55
}

define ptr @emit-deref(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %elem.addr.34 = alloca ptr, align 8
  %tmp.addr.40 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [20 x i8], ptr @.str.129, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t17 = load ptr, ptr %p.addr.10, align 8
  %t18 = getelementptr inbounds %Val, ptr %t17, i32 0, i32 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds %Type, ptr %t19, i32 0, i32 0
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 6
  store i1 %t22, ptr %or.val2, align 1
  br i1 %t22, label %or.end2, label %or.rhs2
or.rhs2:
  %t23 = load ptr, ptr %p.addr.10, align 8
  %t24 = getelementptr inbounds %Val, ptr %t23, i32 0, i32 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t29 = load i1, ptr %or.val2, align 1
  br i1 %t29, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t30 = load ptr, ptr %cc.addr.0, align 8
  %t31 = getelementptr inbounds %Node, ptr %t30, i32 0, i32 1
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds [37 x i8], ptr @.str.130, i64 0, i64 0
  call void @die-at(i32 %t32, ptr %t33)
  br label %cond.end1
cond.end1:
  %t35 = load ptr, ptr %p.addr.10, align 8
  %t36 = getelementptr inbounds %Val, ptr %t35, i32 0, i32 0
  %t37 = load ptr, ptr %t36, align 8
  %t38 = getelementptr inbounds %Type, ptr %t37, i32 0, i32 5
  %t39 = load ptr, ptr %t38, align 8
  store ptr %t39, ptr %elem.addr.34, align 8
  %t41 = call ptr @new-tmp()
  store ptr %t41, ptr %tmp.addr.40, align 8
  %t42 = load ptr, ptr @g-body-stream, align 8
  %t43 = getelementptr inbounds [34 x i8], ptr @.str.131, i64 0, i64 0
  %t44 = load ptr, ptr %tmp.addr.40, align 8
  %t45 = load ptr, ptr %elem.addr.34, align 8
  %t46 = call ptr @type-to-ir(ptr %t45)
  %t47 = load ptr, ptr %p.addr.10, align 8
  %t48 = getelementptr inbounds %Val, ptr %t47, i32 0, i32 1
  %t49 = load ptr, ptr %t48, align 8
  %t50 = load ptr, ptr %elem.addr.34, align 8
  %t51 = call i32 @type-size(ptr %t50)
  %t52 = call i32 (ptr, ptr, ...) @fprintf(ptr %t42, ptr %t43, ptr %t44, ptr %t46, ptr %t49, i32 %t51)
  %t53 = load ptr, ptr %elem.addr.34, align 8
  %t54 = load ptr, ptr %tmp.addr.40, align 8
  %t55 = call ptr @alloc-val(ptr %t53, ptr %t54)
  ret ptr %t55
}

define ptr @emit-ptr-set(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %elem.addr.34 = alloca ptr, align 8
  %v.addr.40 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [24 x i8], ptr @.str.132, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t17 = load ptr, ptr %p.addr.10, align 8
  %t18 = getelementptr inbounds %Val, ptr %t17, i32 0, i32 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds %Type, ptr %t19, i32 0, i32 0
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 6
  store i1 %t22, ptr %or.val2, align 1
  br i1 %t22, label %or.end2, label %or.rhs2
or.rhs2:
  %t23 = load ptr, ptr %p.addr.10, align 8
  %t24 = getelementptr inbounds %Val, ptr %t23, i32 0, i32 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t29 = load i1, ptr %or.val2, align 1
  br i1 %t29, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t30 = load ptr, ptr %cc.addr.0, align 8
  %t31 = getelementptr inbounds %Node, ptr %t30, i32 0, i32 1
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds [40 x i8], ptr @.str.133, i64 0, i64 0
  call void @die-at(i32 %t32, ptr %t33)
  br label %cond.end1
cond.end1:
  %t35 = load ptr, ptr %p.addr.10, align 8
  %t36 = getelementptr inbounds %Val, ptr %t35, i32 0, i32 0
  %t37 = load ptr, ptr %t36, align 8
  %t38 = getelementptr inbounds %Type, ptr %t37, i32 0, i32 5
  %t39 = load ptr, ptr %t38, align 8
  store ptr %t39, ptr %elem.addr.34, align 8
  %t41 = load ptr, ptr %cc.addr.0, align 8
  %t42 = getelementptr inbounds %Node, ptr %t41, i32 0, i32 4
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call ptr @node-at(ptr %t43, i32 2)
  %t45 = load ptr, ptr %scope.addr, align 8
  %t46 = call ptr @emit-node(ptr %t44, ptr %t45)
  store ptr %t46, ptr %v.addr.40, align 8
  %t47 = load ptr, ptr %v.addr.40, align 8
  %t48 = getelementptr inbounds %Val, ptr %t47, i32 0, i32 0
  %t49 = load ptr, ptr %t48, align 8
  %t50 = getelementptr inbounds %Type, ptr %t49, i32 0, i32 0
  %t51 = load i32, ptr %t50, align 4
  %t52 = load ptr, ptr %elem.addr.34, align 8
  %t53 = getelementptr inbounds %Type, ptr %t52, i32 0, i32 0
  %t54 = load i32, ptr %t53, align 4
  %t55 = icmp ne i32 %t51, %t54
  br i1 %t55, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t56 = load ptr, ptr %cc.addr.0, align 8
  %t57 = getelementptr inbounds %Node, ptr %t56, i32 0, i32 1
  %t58 = load i32, ptr %t57, align 4
  %t59 = getelementptr inbounds [30 x i8], ptr @.str.134, i64 0, i64 0
  call void @die-at(i32 %t58, ptr %t59)
  br label %cond.end3
cond.end3:
  %t60 = load ptr, ptr @g-body-stream, align 8
  %t61 = getelementptr inbounds [33 x i8], ptr @.str.135, i64 0, i64 0
  %t62 = load ptr, ptr %elem.addr.34, align 8
  %t63 = call ptr @type-to-ir(ptr %t62)
  %t64 = load ptr, ptr %v.addr.40, align 8
  %t65 = getelementptr inbounds %Val, ptr %t64, i32 0, i32 1
  %t66 = load ptr, ptr %t65, align 8
  %t67 = load ptr, ptr %p.addr.10, align 8
  %t68 = getelementptr inbounds %Val, ptr %t67, i32 0, i32 1
  %t69 = load ptr, ptr %t68, align 8
  %t70 = load ptr, ptr %elem.addr.34, align 8
  %t71 = call i32 @type-size(ptr %t70)
  %t72 = call i32 (ptr, ptr, ...) @fprintf(ptr %t60, ptr %t61, ptr %t63, ptr %t66, ptr %t69, i32 %t71)
  %t73 = load ptr, ptr @ty-void, align 8
  %t74 = call ptr @alloc-val(ptr %t73, ptr null)
  ret ptr %t74
}

define ptr @emit-ptr-add(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %p.addr.10 = alloca ptr, align 8
  %or.val2 = alloca i1, align 1
  %nv.addr.34 = alloca ptr, align 8
  %idx.addr.50 = alloca ptr, align 8
  %t.addr.60 = alloca ptr, align 8
  %elem.addr.74 = alloca ptr, align 8
  %tmp.addr.80 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [20 x i8], ptr @.str.136, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %p.addr.10, align 8
  %t17 = load ptr, ptr %p.addr.10, align 8
  %t18 = getelementptr inbounds %Val, ptr %t17, i32 0, i32 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds %Type, ptr %t19, i32 0, i32 0
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 6
  store i1 %t22, ptr %or.val2, align 1
  br i1 %t22, label %or.end2, label %or.rhs2
or.rhs2:
  %t23 = load ptr, ptr %p.addr.10, align 8
  %t24 = getelementptr inbounds %Val, ptr %t23, i32 0, i32 0
  %t25 = load ptr, ptr %t24, align 8
  %t26 = getelementptr inbounds %Type, ptr %t25, i32 0, i32 5
  %t27 = load ptr, ptr %t26, align 8
  %t28 = icmp eq ptr %t27, null
  store i1 %t28, ptr %or.val2, align 1
  br label %or.end2
or.end2:
  %t29 = load i1, ptr %or.val2, align 1
  br i1 %t29, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t30 = load ptr, ptr %cc.addr.0, align 8
  %t31 = getelementptr inbounds %Node, ptr %t30, i32 0, i32 1
  %t32 = load i32, ptr %t31, align 4
  %t33 = getelementptr inbounds [36 x i8], ptr @.str.137, i64 0, i64 0
  call void @die-at(i32 %t32, ptr %t33)
  br label %cond.end1
cond.end1:
  %t35 = load ptr, ptr %cc.addr.0, align 8
  %t36 = getelementptr inbounds %Node, ptr %t35, i32 0, i32 4
  %t37 = load ptr, ptr %t36, align 8
  %t38 = call ptr @node-at(ptr %t37, i32 2)
  %t39 = load ptr, ptr %scope.addr, align 8
  %t40 = call ptr @emit-node(ptr %t38, ptr %t39)
  store ptr %t40, ptr %nv.addr.34, align 8
  %t41 = load ptr, ptr %nv.addr.34, align 8
  %t42 = getelementptr inbounds %Val, ptr %t41, i32 0, i32 0
  %t43 = load ptr, ptr %t42, align 8
  %t44 = call i32 @is-int-type(ptr %t43)
  %t45 = icmp eq i32 %t44, 0
  br i1 %t45, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t46 = load ptr, ptr %cc.addr.0, align 8
  %t47 = getelementptr inbounds %Node, ptr %t46, i32 0, i32 1
  %t48 = load i32, ptr %t47, align 4
  %t49 = getelementptr inbounds [29 x i8], ptr @.str.138, i64 0, i64 0
  call void @die-at(i32 %t48, ptr %t49)
  br label %cond.end3
cond.end3:
  %t51 = load ptr, ptr %nv.addr.34, align 8
  %t52 = getelementptr inbounds %Val, ptr %t51, i32 0, i32 1
  %t53 = load ptr, ptr %t52, align 8
  store ptr %t53, ptr %idx.addr.50, align 8
  %t54 = load ptr, ptr %nv.addr.34, align 8
  %t55 = getelementptr inbounds %Val, ptr %t54, i32 0, i32 0
  %t56 = load ptr, ptr %t55, align 8
  %t57 = getelementptr inbounds %Type, ptr %t56, i32 0, i32 0
  %t58 = load i32, ptr %t57, align 4
  %t59 = icmp ne i32 %t58, 5
  br i1 %t59, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t61 = call ptr @new-tmp()
  store ptr %t61, ptr %t.addr.60, align 8
  %t62 = load ptr, ptr @g-body-stream, align 8
  %t63 = getelementptr inbounds [26 x i8], ptr @.str.139, i64 0, i64 0
  %t64 = load ptr, ptr %t.addr.60, align 8
  %t65 = load ptr, ptr %nv.addr.34, align 8
  %t66 = getelementptr inbounds %Val, ptr %t65, i32 0, i32 0
  %t67 = load ptr, ptr %t66, align 8
  %t68 = call ptr @type-to-ir(ptr %t67)
  %t69 = load ptr, ptr %nv.addr.34, align 8
  %t70 = getelementptr inbounds %Val, ptr %t69, i32 0, i32 1
  %t71 = load ptr, ptr %t70, align 8
  %t72 = call i32 (ptr, ptr, ...) @fprintf(ptr %t62, ptr %t63, ptr %t64, ptr %t68, ptr %t71)
  %t73 = load ptr, ptr %t.addr.60, align 8
  store ptr %t73, ptr %idx.addr.50, align 8
  br label %cond.end4
cond.end4:
  %t75 = load ptr, ptr %p.addr.10, align 8
  %t76 = getelementptr inbounds %Val, ptr %t75, i32 0, i32 0
  %t77 = load ptr, ptr %t76, align 8
  %t78 = getelementptr inbounds %Type, ptr %t77, i32 0, i32 5
  %t79 = load ptr, ptr %t78, align 8
  store ptr %t79, ptr %elem.addr.74, align 8
  %t81 = call ptr @new-tmp()
  store ptr %t81, ptr %tmp.addr.80, align 8
  %t82 = load ptr, ptr @g-body-stream, align 8
  %t83 = getelementptr inbounds [50 x i8], ptr @.str.140, i64 0, i64 0
  %t84 = load ptr, ptr %tmp.addr.80, align 8
  %t85 = load ptr, ptr %elem.addr.74, align 8
  %t86 = call ptr @type-to-ir(ptr %t85)
  %t87 = load ptr, ptr %p.addr.10, align 8
  %t88 = getelementptr inbounds %Val, ptr %t87, i32 0, i32 1
  %t89 = load ptr, ptr %t88, align 8
  %t90 = load ptr, ptr %idx.addr.50, align 8
  %t91 = call i32 (ptr, ptr, ...) @fprintf(ptr %t82, ptr %t83, ptr %t84, ptr %t86, ptr %t89, ptr %t90)
  %t92 = load ptr, ptr %p.addr.10, align 8
  %t93 = getelementptr inbounds %Val, ptr %t92, i32 0, i32 0
  %t94 = load ptr, ptr %t93, align 8
  %t95 = load ptr, ptr %tmp.addr.80, align 8
  %t96 = call ptr @alloc-val(ptr %t94, ptr %t95)
  ret ptr %t96
}

define ptr @emit-not(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %a.addr.10 = alloca ptr, align 8
  %tmp.addr.27 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [18 x i8], ptr @.str.141, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  %t15 = load ptr, ptr %scope.addr, align 8
  %t16 = call ptr @emit-node(ptr %t14, ptr %t15)
  store ptr %t16, ptr %a.addr.10, align 8
  %t17 = load ptr, ptr %a.addr.10, align 8
  %t18 = getelementptr inbounds %Val, ptr %t17, i32 0, i32 0
  %t19 = load ptr, ptr %t18, align 8
  %t20 = getelementptr inbounds %Type, ptr %t19, i32 0, i32 0
  %t21 = load i32, ptr %t20, align 4
  %t22 = icmp ne i32 %t21, 1
  br i1 %t22, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t23 = load ptr, ptr %cc.addr.0, align 8
  %t24 = getelementptr inbounds %Node, ptr %t23, i32 0, i32 1
  %t25 = load i32, ptr %t24, align 4
  %t26 = getelementptr inbounds [23 x i8], ptr @.str.142, i64 0, i64 0
  call void @die-at(i32 %t25, ptr %t26)
  br label %cond.end1
cond.end1:
  %t28 = call ptr @new-tmp()
  store ptr %t28, ptr %tmp.addr.27, align 8
  %t29 = load ptr, ptr @g-body-stream, align 8
  %t30 = getelementptr inbounds [21 x i8], ptr @.str.143, i64 0, i64 0
  %t31 = load ptr, ptr %tmp.addr.27, align 8
  %t32 = load ptr, ptr %a.addr.10, align 8
  %t33 = getelementptr inbounds %Val, ptr %t32, i32 0, i32 1
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call i32 (ptr, ptr, ...) @fprintf(ptr %t29, ptr %t30, ptr %t31, ptr %t34)
  %t36 = load ptr, ptr @ty-i1, align 8
  %t37 = load ptr, ptr %tmp.addr.27, align 8
  %t38 = call ptr @alloc-val(ptr %t36, ptr %t37)
  ret ptr %t38
}

define ptr @emit-short-circuit(ptr %call.arg, ptr %scope.arg, i32 %is-and.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %is-and.addr = alloca i32, align 4
  store i32 %is-and.arg, ptr %is-and.addr, align 4
  %cc.addr.0 = alloca ptr, align 8
  %tag.addr.2 = alloca ptr, align 8
  %id.addr.17 = alloca i32, align 4
  %rhs-lbl.addr.19 = alloca ptr, align 8
  %end-lbl.addr.24 = alloca ptr, align 8
  %slot.addr.29 = alloca ptr, align 8
  %lhs.addr.38 = alloca ptr, align 8
  %rhs.addr.89 = alloca ptr, align 8
  %tmp.addr.126 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds [3 x i8], ptr @.str.144, i64 0, i64 0
  store ptr %t3, ptr %tag.addr.2, align 8
  %t4 = load i32, ptr %is-and.addr, align 4
  %t5 = icmp ne i32 %t4, 0
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = getelementptr inbounds [4 x i8], ptr @.str.145, i64 0, i64 0
  store ptr %t6, ptr %tag.addr.2, align 8
  br label %cond.end0
cond.end0:
  %t7 = load ptr, ptr %cc.addr.0, align 8
  %t8 = getelementptr inbounds %Node, ptr %t7, i32 0, i32 5
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp ne i32 %t9, 3
  br i1 %t10, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 1
  %t13 = load i32, ptr %t12, align 4
  %t14 = getelementptr inbounds [18 x i8], ptr @.str.146, i64 0, i64 0
  %t15 = load ptr, ptr %tag.addr.2, align 8
  %t16 = call ptr @fmt-s(ptr %t14, ptr %t15)
  call void @die-at(i32 %t13, ptr %t16)
  br label %cond.end1
cond.end1:
  %t18 = call i32 @new-label-id()
  store i32 %t18, ptr %id.addr.17, align 4
  %t20 = getelementptr inbounds [9 x i8], ptr @.str.147, i64 0, i64 0
  %t21 = load ptr, ptr %tag.addr.2, align 8
  %t22 = load i32, ptr %id.addr.17, align 4
  %t23 = call ptr @fmt-sd(ptr %t20, ptr %t21, i32 %t22)
  store ptr %t23, ptr %rhs-lbl.addr.19, align 8
  %t25 = getelementptr inbounds [9 x i8], ptr @.str.148, i64 0, i64 0
  %t26 = load ptr, ptr %tag.addr.2, align 8
  %t27 = load i32, ptr %id.addr.17, align 4
  %t28 = call ptr @fmt-sd(ptr %t25, ptr %t26, i32 %t27)
  store ptr %t28, ptr %end-lbl.addr.24, align 8
  %t30 = getelementptr inbounds [11 x i8], ptr @.str.149, i64 0, i64 0
  %t31 = load ptr, ptr %tag.addr.2, align 8
  %t32 = load i32, ptr %id.addr.17, align 4
  %t33 = call ptr @fmt-sd(ptr %t30, ptr %t31, i32 %t32)
  store ptr %t33, ptr %slot.addr.29, align 8
  %t34 = load ptr, ptr @g-entry-stream, align 8
  %t35 = getelementptr inbounds [27 x i8], ptr @.str.150, i64 0, i64 0
  %t36 = load ptr, ptr %slot.addr.29, align 8
  %t37 = call i32 (ptr, ptr, ...) @fprintf(ptr %t34, ptr %t35, ptr %t36)
  %t39 = load ptr, ptr %cc.addr.0, align 8
  %t40 = getelementptr inbounds %Node, ptr %t39, i32 0, i32 4
  %t41 = load ptr, ptr %t40, align 8
  %t42 = call ptr @node-at(ptr %t41, i32 1)
  %t43 = load ptr, ptr %scope.addr, align 8
  %t44 = call ptr @emit-node(ptr %t42, ptr %t43)
  store ptr %t44, ptr %lhs.addr.38, align 8
  %t45 = load ptr, ptr %lhs.addr.38, align 8
  %t46 = getelementptr inbounds %Val, ptr %t45, i32 0, i32 0
  %t47 = load ptr, ptr %t46, align 8
  %t48 = getelementptr inbounds %Type, ptr %t47, i32 0, i32 0
  %t49 = load i32, ptr %t48, align 4
  %t50 = icmp ne i32 %t49, 1
  br i1 %t50, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t51 = load ptr, ptr %cc.addr.0, align 8
  %t52 = getelementptr inbounds %Node, ptr %t51, i32 0, i32 4
  %t53 = load ptr, ptr %t52, align 8
  %t54 = call ptr @node-at(ptr %t53, i32 1)
  %t55 = getelementptr inbounds %Node, ptr %t54, i32 0, i32 1
  %t56 = load i32, ptr %t55, align 4
  %t57 = getelementptr inbounds [23 x i8], ptr @.str.151, i64 0, i64 0
  %t58 = load ptr, ptr %tag.addr.2, align 8
  %t59 = call ptr @fmt-s(ptr %t57, ptr %t58)
  call void @die-at(i32 %t56, ptr %t59)
  br label %cond.end2
cond.end2:
  %t60 = load ptr, ptr @g-body-stream, align 8
  %t61 = getelementptr inbounds [32 x i8], ptr @.str.152, i64 0, i64 0
  %t62 = load ptr, ptr %lhs.addr.38, align 8
  %t63 = getelementptr inbounds %Val, ptr %t62, i32 0, i32 1
  %t64 = load ptr, ptr %t63, align 8
  %t65 = load ptr, ptr %slot.addr.29, align 8
  %t66 = call i32 (ptr, ptr, ...) @fprintf(ptr %t60, ptr %t61, ptr %t64, ptr %t65)
  %t67 = load i32, ptr %is-and.addr, align 4
  %t68 = icmp ne i32 %t67, 0
  br i1 %t68, label %cond.then3.0, label %cond.test3.1
cond.then3.0:
  %t69 = load ptr, ptr @g-body-stream, align 8
  %t70 = getelementptr inbounds [36 x i8], ptr @.str.153, i64 0, i64 0
  %t71 = load ptr, ptr %lhs.addr.38, align 8
  %t72 = getelementptr inbounds %Val, ptr %t71, i32 0, i32 1
  %t73 = load ptr, ptr %t72, align 8
  %t74 = load ptr, ptr %rhs-lbl.addr.19, align 8
  %t75 = load ptr, ptr %end-lbl.addr.24, align 8
  %t76 = call i32 (ptr, ptr, ...) @fprintf(ptr %t69, ptr %t70, ptr %t73, ptr %t74, ptr %t75)
  br label %cond.end3
cond.test3.1:
  br i1 1, label %cond.then3.1, label %cond.end3
cond.then3.1:
  %t77 = load ptr, ptr @g-body-stream, align 8
  %t78 = getelementptr inbounds [36 x i8], ptr @.str.154, i64 0, i64 0
  %t79 = load ptr, ptr %lhs.addr.38, align 8
  %t80 = getelementptr inbounds %Val, ptr %t79, i32 0, i32 1
  %t81 = load ptr, ptr %t80, align 8
  %t82 = load ptr, ptr %end-lbl.addr.24, align 8
  %t83 = load ptr, ptr %rhs-lbl.addr.19, align 8
  %t84 = call i32 (ptr, ptr, ...) @fprintf(ptr %t77, ptr %t78, ptr %t81, ptr %t82, ptr %t83)
  br label %cond.end3
cond.end3:
  %t85 = load ptr, ptr @g-body-stream, align 8
  %t86 = getelementptr inbounds [5 x i8], ptr @.str.155, i64 0, i64 0
  %t87 = load ptr, ptr %rhs-lbl.addr.19, align 8
  %t88 = call i32 (ptr, ptr, ...) @fprintf(ptr %t85, ptr %t86, ptr %t87)
  store i32 0, ptr @g-block-term, align 4
  %t90 = load ptr, ptr %cc.addr.0, align 8
  %t91 = getelementptr inbounds %Node, ptr %t90, i32 0, i32 4
  %t92 = load ptr, ptr %t91, align 8
  %t93 = call ptr @node-at(ptr %t92, i32 2)
  %t94 = load ptr, ptr %scope.addr, align 8
  %t95 = call ptr @emit-node(ptr %t93, ptr %t94)
  store ptr %t95, ptr %rhs.addr.89, align 8
  %t96 = load ptr, ptr %rhs.addr.89, align 8
  %t97 = getelementptr inbounds %Val, ptr %t96, i32 0, i32 0
  %t98 = load ptr, ptr %t97, align 8
  %t99 = getelementptr inbounds %Type, ptr %t98, i32 0, i32 0
  %t100 = load i32, ptr %t99, align 4
  %t101 = icmp ne i32 %t100, 1
  br i1 %t101, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t102 = load ptr, ptr %cc.addr.0, align 8
  %t103 = getelementptr inbounds %Node, ptr %t102, i32 0, i32 4
  %t104 = load ptr, ptr %t103, align 8
  %t105 = call ptr @node-at(ptr %t104, i32 2)
  %t106 = getelementptr inbounds %Node, ptr %t105, i32 0, i32 1
  %t107 = load i32, ptr %t106, align 4
  %t108 = getelementptr inbounds [23 x i8], ptr @.str.156, i64 0, i64 0
  %t109 = load ptr, ptr %tag.addr.2, align 8
  %t110 = call ptr @fmt-s(ptr %t108, ptr %t109)
  call void @die-at(i32 %t107, ptr %t110)
  br label %cond.end4
cond.end4:
  %t111 = load ptr, ptr @g-body-stream, align 8
  %t112 = getelementptr inbounds [32 x i8], ptr @.str.157, i64 0, i64 0
  %t113 = load ptr, ptr %rhs.addr.89, align 8
  %t114 = getelementptr inbounds %Val, ptr %t113, i32 0, i32 1
  %t115 = load ptr, ptr %t114, align 8
  %t116 = load ptr, ptr %slot.addr.29, align 8
  %t117 = call i32 (ptr, ptr, ...) @fprintf(ptr %t111, ptr %t112, ptr %t115, ptr %t116)
  %t118 = load ptr, ptr @g-body-stream, align 8
  %t119 = getelementptr inbounds [17 x i8], ptr @.str.158, i64 0, i64 0
  %t120 = load ptr, ptr %end-lbl.addr.24, align 8
  %t121 = call i32 (ptr, ptr, ...) @fprintf(ptr %t118, ptr %t119, ptr %t120)
  %t122 = load ptr, ptr @g-body-stream, align 8
  %t123 = getelementptr inbounds [5 x i8], ptr @.str.159, i64 0, i64 0
  %t124 = load ptr, ptr %end-lbl.addr.24, align 8
  %t125 = call i32 (ptr, ptr, ...) @fprintf(ptr %t122, ptr %t123, ptr %t124)
  store i32 0, ptr @g-block-term, align 4
  %t127 = call ptr @new-tmp()
  store ptr %t127, ptr %tmp.addr.126, align 8
  %t128 = load ptr, ptr @g-body-stream, align 8
  %t129 = getelementptr inbounds [33 x i8], ptr @.str.160, i64 0, i64 0
  %t130 = load ptr, ptr %tmp.addr.126, align 8
  %t131 = load ptr, ptr %slot.addr.29, align 8
  %t132 = call i32 (ptr, ptr, ...) @fprintf(ptr %t128, ptr %t129, ptr %t130, ptr %t131)
  %t133 = load ptr, ptr @ty-i1, align 8
  %t134 = load ptr, ptr %tmp.addr.126, align 8
  %t135 = call ptr @alloc-val(ptr %t133, ptr %t134)
  ret ptr %t135
}

define ptr @emit-call(ptr %call.arg, ptr %scope.arg, ptr %sym.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %sym.addr = alloca ptr, align 8
  store ptr %sym.arg, ptr %sym.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %ss.addr.2 = alloca ptr, align 8
  %nargs.addr.4 = alloca i32, align 4
  %args.addr.9 = alloca ptr, align 8
  %i.addr.16 = alloca i32, align 4
  %v.addr.20 = alloca ptr, align 8
  %arglist.addr.39 = alloca ptr, align 8
  %apos.addr.41 = alloca i64, align 8
  %av.addr.50 = alloca ptr, align 8
  %sep.addr.55 = alloca ptr, align 8
  %w.addr.60 = alloca i32, align 4
  %ft.addr.83 = alloca ptr, align 8
  %sig.addr.103 = alloca ptr, align 8
  %sp.addr.105 = alloca i64, align 8
  %w.addr.107 = alloca i32, align 4
  %pt.addr.123 = alloca ptr, align 8
  %sep.addr.131 = alloca ptr, align 8
  %va-sep.addr.153 = alloca ptr, align 8
  %tmp.addr.183 = alloca ptr, align 8
  %tmp.addr.216 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t3 = load ptr, ptr %sym.addr, align 8
  store ptr %t3, ptr %ss.addr.2, align 8
  %t5 = load ptr, ptr %cc.addr.0, align 8
  %t6 = getelementptr inbounds %Node, ptr %t5, i32 0, i32 5
  %t7 = load i32, ptr %t6, align 4
  %t8 = sub nsw i32 %t7, 1
  store i32 %t8, ptr %nargs.addr.4, align 4
  %t10 = load i32, ptr %nargs.addr.4, align 4
  %t11 = call i64 @i64(i32 %t10)
  %t12 = getelementptr %Val, ptr null, i32 1
  %t13 = ptrtoint ptr %t12 to i64
  %t14 = mul nsw i64 %t11, %t13
  %t15 = call ptr @arena-alloc(i64 %t14)
  store ptr %t15, ptr %args.addr.9, align 8
  store i32 0, ptr %i.addr.16, align 4
  br label %while.cond0
while.cond0:
  %t17 = load i32, ptr %i.addr.16, align 4
  %t18 = load i32, ptr %nargs.addr.4, align 4
  %t19 = icmp slt i32 %t17, %t18
  br i1 %t19, label %while.body0, label %while.end0
while.body0:
  %t21 = load ptr, ptr %cc.addr.0, align 8
  %t22 = getelementptr inbounds %Node, ptr %t21, i32 0, i32 4
  %t23 = load ptr, ptr %t22, align 8
  %t24 = load i32, ptr %i.addr.16, align 4
  %t25 = add nsw i32 %t24, 1
  %t26 = call ptr @node-at(ptr %t23, i32 %t25)
  %t27 = load ptr, ptr %scope.addr, align 8
  %t28 = call ptr @emit-node(ptr %t26, ptr %t27)
  store ptr %t28, ptr %v.addr.20, align 8
  %t29 = load ptr, ptr %args.addr.9, align 8
  %t30 = load i32, ptr %i.addr.16, align 4
  %t31 = sext i32 %t30 to i64
  %t32 = getelementptr inbounds %Val, ptr %t29, i64 %t31
  %t33 = load ptr, ptr %v.addr.20, align 8
  %t34 = getelementptr %Val, ptr null, i32 1
  %t35 = ptrtoint ptr %t34 to i64
  %t36 = call ptr @memcpy(ptr %t32, ptr %t33, i64 %t35)
  %t37 = load i32, ptr %i.addr.16, align 4
  %t38 = add nsw i32 %t37, 1
  store i32 %t38, ptr %i.addr.16, align 4
  br label %while.cond0
while.end0:
  %t40 = alloca i8, i32 2048, align 1
  store ptr %t40, ptr %arglist.addr.39, align 8
  %t42 = sext i32 0 to i64
  store i64 %t42, ptr %apos.addr.41, align 8
  %t43 = load ptr, ptr %arglist.addr.39, align 8
  %t44 = sext i32 0 to i64
  %t45 = trunc i32 0 to i8
  %t46 = getelementptr inbounds i8, ptr %t43, i64 %t44
  store i8 %t45, ptr %t46, align 1
  store i32 0, ptr %i.addr.16, align 4
  br label %while.cond1
while.cond1:
  %t47 = load i32, ptr %i.addr.16, align 4
  %t48 = load i32, ptr %nargs.addr.4, align 4
  %t49 = icmp slt i32 %t47, %t48
  br i1 %t49, label %while.body1, label %while.end1
while.body1:
  %t51 = load ptr, ptr %args.addr.9, align 8
  %t52 = load i32, ptr %i.addr.16, align 4
  %t53 = sext i32 %t52 to i64
  %t54 = getelementptr inbounds %Val, ptr %t51, i64 %t53
  store ptr %t54, ptr %av.addr.50, align 8
  %t56 = getelementptr inbounds [1 x i8], ptr @.str.161, i64 0, i64 0
  store ptr %t56, ptr %sep.addr.55, align 8
  %t57 = load i32, ptr %i.addr.16, align 4
  %t58 = icmp ne i32 %t57, 0
  br i1 %t58, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t59 = getelementptr inbounds [3 x i8], ptr @.str.162, i64 0, i64 0
  store ptr %t59, ptr %sep.addr.55, align 8
  br label %cond.end2
cond.end2:
  %t61 = load ptr, ptr %arglist.addr.39, align 8
  %t62 = load i64, ptr %apos.addr.41, align 8
  %t63 = getelementptr inbounds i8, ptr %t61, i64 %t62
  %t64 = sext i32 2048 to i64
  %t65 = load i64, ptr %apos.addr.41, align 8
  %t66 = sub nsw i64 %t64, %t65
  %t67 = getelementptr inbounds [8 x i8], ptr @.str.163, i64 0, i64 0
  %t68 = load ptr, ptr %sep.addr.55, align 8
  %t69 = load ptr, ptr %av.addr.50, align 8
  %t70 = getelementptr inbounds %Val, ptr %t69, i32 0, i32 0
  %t71 = load ptr, ptr %t70, align 8
  %t72 = call ptr @type-to-ir(ptr %t71)
  %t73 = load ptr, ptr %av.addr.50, align 8
  %t74 = getelementptr inbounds %Val, ptr %t73, i32 0, i32 1
  %t75 = load ptr, ptr %t74, align 8
  %t76 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t63, i64 %t66, ptr %t67, ptr %t68, ptr %t72, ptr %t75)
  store i32 %t76, ptr %w.addr.60, align 4
  %t77 = load i64, ptr %apos.addr.41, align 8
  %t78 = load i32, ptr %w.addr.60, align 4
  %t79 = call i64 @i64(i32 %t78)
  %t80 = add nsw i64 %t77, %t79
  store i64 %t80, ptr %apos.addr.41, align 8
  %t81 = load i32, ptr %i.addr.16, align 4
  %t82 = add nsw i32 %t81, 1
  store i32 %t82, ptr %i.addr.16, align 4
  br label %while.cond1
while.end1:
  %t84 = load ptr, ptr %ss.addr.2, align 8
  %t85 = getelementptr inbounds %Sym, ptr %t84, i32 0, i32 1
  %t86 = load ptr, ptr %t85, align 8
  store ptr %t86, ptr %ft.addr.83, align 8
  %t87 = load ptr, ptr %ft.addr.83, align 8
  %t88 = getelementptr inbounds %Type, ptr %t87, i32 0, i32 0
  %t89 = load i32, ptr %t88, align 4
  %t90 = icmp ne i32 %t89, 7
  br i1 %t90, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t91 = load ptr, ptr %cc.addr.0, align 8
  %t92 = getelementptr inbounds %Node, ptr %t91, i32 0, i32 1
  %t93 = load i32, ptr %t92, align 4
  %t94 = getelementptr inbounds [19 x i8], ptr @.str.164, i64 0, i64 0
  %t95 = load ptr, ptr %ss.addr.2, align 8
  %t96 = getelementptr inbounds %Sym, ptr %t95, i32 0, i32 0
  %t97 = load ptr, ptr %t96, align 8
  %t98 = call ptr @fmt-s(ptr %t94, ptr %t97)
  call void @die-at(i32 %t93, ptr %t98)
  br label %cond.end3
cond.end3:
  %t99 = load ptr, ptr %ft.addr.83, align 8
  %t100 = getelementptr inbounds %Type, ptr %t99, i32 0, i32 4
  %t101 = load i32, ptr %t100, align 4
  %t102 = icmp ne i32 %t101, 0
  br i1 %t102, label %cond.then4.0, label %cond.test4.1
cond.then4.0:
  %t104 = alloca i8, i32 512, align 1
  store ptr %t104, ptr %sig.addr.103, align 8
  %t106 = sext i32 0 to i64
  store i64 %t106, ptr %sp.addr.105, align 8
  %t108 = load ptr, ptr %sig.addr.103, align 8
  %t109 = sext i32 512 to i64
  %t110 = getelementptr inbounds [5 x i8], ptr @.str.165, i64 0, i64 0
  %t111 = load ptr, ptr %ft.addr.83, align 8
  %t112 = getelementptr inbounds %Type, ptr %t111, i32 0, i32 1
  %t113 = load ptr, ptr %t112, align 8
  %t114 = call ptr @type-to-ir(ptr %t113)
  %t115 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t108, i64 %t109, ptr %t110, ptr %t114)
  store i32 %t115, ptr %w.addr.107, align 4
  %t116 = load i32, ptr %w.addr.107, align 4
  %t117 = call i64 @i64(i32 %t116)
  store i64 %t117, ptr %sp.addr.105, align 8
  store i32 0, ptr %i.addr.16, align 4
  br label %while.cond5
while.cond5:
  %t118 = load i32, ptr %i.addr.16, align 4
  %t119 = load ptr, ptr %ft.addr.83, align 8
  %t120 = getelementptr inbounds %Type, ptr %t119, i32 0, i32 3
  %t121 = load i32, ptr %t120, align 4
  %t122 = icmp slt i32 %t118, %t121
  br i1 %t122, label %while.body5, label %while.end5
while.body5:
  %t124 = load ptr, ptr %ft.addr.83, align 8
  %t125 = getelementptr inbounds %Type, ptr %t124, i32 0, i32 2
  %t126 = load ptr, ptr %t125, align 8
  %t127 = load i32, ptr %i.addr.16, align 4
  %t128 = sext i32 %t127 to i64
  %t129 = getelementptr inbounds ptr, ptr %t126, i64 %t128
  %t130 = load ptr, ptr %t129, align 8
  store ptr %t130, ptr %pt.addr.123, align 8
  %t132 = getelementptr inbounds [1 x i8], ptr @.str.166, i64 0, i64 0
  store ptr %t132, ptr %sep.addr.131, align 8
  %t133 = load i32, ptr %i.addr.16, align 4
  %t134 = icmp ne i32 %t133, 0
  br i1 %t134, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t135 = getelementptr inbounds [3 x i8], ptr @.str.167, i64 0, i64 0
  store ptr %t135, ptr %sep.addr.131, align 8
  br label %cond.end6
cond.end6:
  %t136 = load ptr, ptr %sig.addr.103, align 8
  %t137 = load i64, ptr %sp.addr.105, align 8
  %t138 = getelementptr inbounds i8, ptr %t136, i64 %t137
  %t139 = sext i32 512 to i64
  %t140 = load i64, ptr %sp.addr.105, align 8
  %t141 = sub nsw i64 %t139, %t140
  %t142 = getelementptr inbounds [5 x i8], ptr @.str.168, i64 0, i64 0
  %t143 = load ptr, ptr %sep.addr.131, align 8
  %t144 = load ptr, ptr %pt.addr.123, align 8
  %t145 = call ptr @type-to-ir(ptr %t144)
  %t146 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t138, i64 %t141, ptr %t142, ptr %t143, ptr %t145)
  store i32 %t146, ptr %w.addr.107, align 4
  %t147 = load i64, ptr %sp.addr.105, align 8
  %t148 = load i32, ptr %w.addr.107, align 4
  %t149 = call i64 @i64(i32 %t148)
  %t150 = add nsw i64 %t147, %t149
  store i64 %t150, ptr %sp.addr.105, align 8
  %t151 = load i32, ptr %i.addr.16, align 4
  %t152 = add nsw i32 %t151, 1
  store i32 %t152, ptr %i.addr.16, align 4
  br label %while.cond5
while.end5:
  %t154 = getelementptr inbounds [1 x i8], ptr @.str.169, i64 0, i64 0
  store ptr %t154, ptr %va-sep.addr.153, align 8
  %t155 = load ptr, ptr %ft.addr.83, align 8
  %t156 = getelementptr inbounds %Type, ptr %t155, i32 0, i32 3
  %t157 = load i32, ptr %t156, align 4
  %t158 = icmp ne i32 %t157, 0
  br i1 %t158, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t159 = getelementptr inbounds [3 x i8], ptr @.str.170, i64 0, i64 0
  store ptr %t159, ptr %va-sep.addr.153, align 8
  br label %cond.end7
cond.end7:
  %t160 = load ptr, ptr %sig.addr.103, align 8
  %t161 = load i64, ptr %sp.addr.105, align 8
  %t162 = getelementptr inbounds i8, ptr %t160, i64 %t161
  %t163 = sext i32 512 to i64
  %t164 = load i64, ptr %sp.addr.105, align 8
  %t165 = sub nsw i64 %t163, %t164
  %t166 = getelementptr inbounds [7 x i8], ptr @.str.171, i64 0, i64 0
  %t167 = load ptr, ptr %va-sep.addr.153, align 8
  %t168 = call i32 (ptr, i64, ptr, ...) @snprintf(ptr %t162, i64 %t165, ptr %t166, ptr %t167)
  %t169 = load ptr, ptr %ft.addr.83, align 8
  %t170 = getelementptr inbounds %Type, ptr %t169, i32 0, i32 1
  %t171 = load ptr, ptr %t170, align 8
  %t172 = getelementptr inbounds %Type, ptr %t171, i32 0, i32 0
  %t173 = load i32, ptr %t172, align 4
  %t174 = icmp eq i32 %t173, 0
  br i1 %t174, label %cond.then8.0, label %cond.test8.1
cond.then8.0:
  %t175 = load ptr, ptr @g-body-stream, align 8
  %t176 = getelementptr inbounds [18 x i8], ptr @.str.172, i64 0, i64 0
  %t177 = load ptr, ptr %sig.addr.103, align 8
  %t178 = load ptr, ptr %ss.addr.2, align 8
  %t179 = getelementptr inbounds %Sym, ptr %t178, i32 0, i32 2
  %t180 = load ptr, ptr %t179, align 8
  %t181 = load ptr, ptr %arglist.addr.39, align 8
  %t182 = call i32 (ptr, ptr, ...) @fprintf(ptr %t175, ptr %t176, ptr %t177, ptr %t180, ptr %t181)
  br label %cond.end8
cond.test8.1:
  br i1 1, label %cond.then8.1, label %cond.end8
cond.then8.1:
  %t184 = call ptr @new-tmp()
  store ptr %t184, ptr %tmp.addr.183, align 8
  %t185 = load ptr, ptr @g-body-stream, align 8
  %t186 = getelementptr inbounds [23 x i8], ptr @.str.173, i64 0, i64 0
  %t187 = load ptr, ptr %tmp.addr.183, align 8
  %t188 = load ptr, ptr %sig.addr.103, align 8
  %t189 = load ptr, ptr %ss.addr.2, align 8
  %t190 = getelementptr inbounds %Sym, ptr %t189, i32 0, i32 2
  %t191 = load ptr, ptr %t190, align 8
  %t192 = load ptr, ptr %arglist.addr.39, align 8
  %t193 = call i32 (ptr, ptr, ...) @fprintf(ptr %t185, ptr %t186, ptr %t187, ptr %t188, ptr %t191, ptr %t192)
  %t194 = load ptr, ptr %ft.addr.83, align 8
  %t195 = getelementptr inbounds %Type, ptr %t194, i32 0, i32 1
  %t196 = load ptr, ptr %t195, align 8
  %t197 = load ptr, ptr %tmp.addr.183, align 8
  %t198 = call ptr @alloc-val(ptr %t196, ptr %t197)
  ret ptr %t198
cond.end8:
  br label %cond.end4
cond.test4.1:
  br i1 1, label %cond.then4.1, label %cond.end4
cond.then4.1:
  %t199 = load ptr, ptr %ft.addr.83, align 8
  %t200 = getelementptr inbounds %Type, ptr %t199, i32 0, i32 1
  %t201 = load ptr, ptr %t200, align 8
  %t202 = getelementptr inbounds %Type, ptr %t201, i32 0, i32 0
  %t203 = load i32, ptr %t202, align 4
  %t204 = icmp eq i32 %t203, 0
  br i1 %t204, label %cond.then9.0, label %cond.test9.1
cond.then9.0:
  %t205 = load ptr, ptr @g-body-stream, align 8
  %t206 = getelementptr inbounds [18 x i8], ptr @.str.174, i64 0, i64 0
  %t207 = load ptr, ptr %ft.addr.83, align 8
  %t208 = getelementptr inbounds %Type, ptr %t207, i32 0, i32 1
  %t209 = load ptr, ptr %t208, align 8
  %t210 = call ptr @type-to-ir(ptr %t209)
  %t211 = load ptr, ptr %ss.addr.2, align 8
  %t212 = getelementptr inbounds %Sym, ptr %t211, i32 0, i32 2
  %t213 = load ptr, ptr %t212, align 8
  %t214 = load ptr, ptr %arglist.addr.39, align 8
  %t215 = call i32 (ptr, ptr, ...) @fprintf(ptr %t205, ptr %t206, ptr %t210, ptr %t213, ptr %t214)
  br label %cond.end9
cond.test9.1:
  br i1 1, label %cond.then9.1, label %cond.end9
cond.then9.1:
  %t217 = call ptr @new-tmp()
  store ptr %t217, ptr %tmp.addr.216, align 8
  %t218 = load ptr, ptr @g-body-stream, align 8
  %t219 = getelementptr inbounds [23 x i8], ptr @.str.175, i64 0, i64 0
  %t220 = load ptr, ptr %tmp.addr.216, align 8
  %t221 = load ptr, ptr %ft.addr.83, align 8
  %t222 = getelementptr inbounds %Type, ptr %t221, i32 0, i32 1
  %t223 = load ptr, ptr %t222, align 8
  %t224 = call ptr @type-to-ir(ptr %t223)
  %t225 = load ptr, ptr %ss.addr.2, align 8
  %t226 = getelementptr inbounds %Sym, ptr %t225, i32 0, i32 2
  %t227 = load ptr, ptr %t226, align 8
  %t228 = load ptr, ptr %arglist.addr.39, align 8
  %t229 = call i32 (ptr, ptr, ...) @fprintf(ptr %t218, ptr %t219, ptr %t220, ptr %t224, ptr %t227, ptr %t228)
  %t230 = load ptr, ptr %ft.addr.83, align 8
  %t231 = getelementptr inbounds %Type, ptr %t230, i32 0, i32 1
  %t232 = load ptr, ptr %t231, align 8
  %t233 = load ptr, ptr %tmp.addr.216, align 8
  %t234 = call ptr @alloc-val(ptr %t232, ptr %t233)
  ret ptr %t234
cond.end9:
  br label %cond.end4
cond.end4:
  %t235 = load ptr, ptr @ty-void, align 8
  %t236 = call ptr @alloc-val(ptr %t235, ptr null)
  ret ptr %t236
}

define ptr @emit-return(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %v.addr.19 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 1
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr @g-body-stream, align 8
  %t7 = getelementptr inbounds [12 x i8], ptr @.str.176, i64 0, i64 0
  %t8 = call i32 (ptr, ptr, ...) @fprintf(ptr %t6, ptr %t7)
  store i32 1, ptr @g-block-term, align 4
  %t9 = load ptr, ptr @ty-void, align 8
  %t10 = call ptr @alloc-val(ptr %t9, ptr null)
  ret ptr %t10
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 5
  %t13 = load i32, ptr %t12, align 4
  %t14 = icmp ne i32 %t13, 2
  br i1 %t14, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t15 = load ptr, ptr %cc.addr.0, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 1
  %t17 = load i32, ptr %t16, align 4
  %t18 = getelementptr inbounds [27 x i8], ptr @.str.177, i64 0, i64 0
  call void @die-at(i32 %t17, ptr %t18)
  br label %cond.end1
cond.end1:
  %t20 = load ptr, ptr %cc.addr.0, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 4
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call ptr @node-at(ptr %t22, i32 1)
  %t24 = load ptr, ptr %scope.addr, align 8
  %t25 = call ptr @emit-node(ptr %t23, ptr %t24)
  store ptr %t25, ptr %v.addr.19, align 8
  %t26 = load ptr, ptr @g-body-stream, align 8
  %t27 = getelementptr inbounds [13 x i8], ptr @.str.178, i64 0, i64 0
  %t28 = load ptr, ptr %v.addr.19, align 8
  %t29 = getelementptr inbounds %Val, ptr %t28, i32 0, i32 0
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call ptr @type-to-ir(ptr %t30)
  %t32 = load ptr, ptr %v.addr.19, align 8
  %t33 = getelementptr inbounds %Val, ptr %t32, i32 0, i32 1
  %t34 = load ptr, ptr %t33, align 8
  %t35 = call i32 (ptr, ptr, ...) @fprintf(ptr %t26, ptr %t27, ptr %t31, ptr %t34)
  store i32 1, ptr @g-block-term, align 4
  %t36 = load ptr, ptr @ty-void, align 8
  %t37 = call ptr @alloc-val(ptr %t36, ptr null)
  ret ptr %t37
}

define ptr @emit-do(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %last.addr.2 = alloca ptr, align 8
  %i.addr.5 = alloca i32, align 4
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t3 = load ptr, ptr @ty-void, align 8
  %t4 = call ptr @alloc-val(ptr %t3, ptr null)
  store ptr %t4, ptr %last.addr.2, align 8
  store i32 1, ptr %i.addr.5, align 4
  br label %while.cond0
while.cond0:
  %t6 = load i32, ptr %i.addr.5, align 4
  %t7 = load ptr, ptr %cc.addr.0, align 8
  %t8 = getelementptr inbounds %Node, ptr %t7, i32 0, i32 5
  %t9 = load i32, ptr %t8, align 4
  %t10 = icmp slt i32 %t6, %t9
  br i1 %t10, label %while.body0, label %while.end0
while.body0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = load i32, ptr %i.addr.5, align 4
  %t15 = call ptr @node-at(ptr %t13, i32 %t14)
  %t16 = load ptr, ptr %scope.addr, align 8
  %t17 = call ptr @emit-node(ptr %t15, ptr %t16)
  store ptr %t17, ptr %last.addr.2, align 8
  %t18 = load i32, ptr %i.addr.5, align 4
  %t19 = add nsw i32 %t18, 1
  store i32 %t19, ptr %i.addr.5, align 4
  br label %while.cond0
while.end0:
  %t20 = load ptr, ptr %last.addr.2, align 8
  ret ptr %t20
}

define ptr @emit-let(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %or.val1 = alloca i1, align 1
  %binds.addr.18 = alloca ptr, align 8
  %inner.addr.32 = alloca ptr, align 8
  %i.addr.35 = alloca i32, align 4
  %bname.addr.41 = alloca ptr, align 8
  %bval-node.addr.47 = alloca ptr, align 8
  %name.addr.62 = alloca ptr, align 8
  %type-name.addr.63 = alloca ptr, align 8
  %ty.addr.75 = alloca ptr, align 8
  %slot.addr.81 = alloca ptr, align 8
  %align.addr.86 = alloca i32, align 4
  %v.addr.98 = alloca ptr, align 8
  %last.addr.134 = alloca ptr, align 8
  %j.addr.137 = alloca i32, align 4
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t4, 2
  store i1 %t5, ptr %or.val1, align 1
  br i1 %t5, label %or.end1, label %or.rhs1
or.rhs1:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 4
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr @node-at(ptr %t8, i32 1)
  %t10 = getelementptr inbounds %Node, ptr %t9, i32 0, i32 0
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 3
  store i1 %t12, ptr %or.val1, align 1
  br label %or.end1
or.end1:
  %t13 = load i1, ptr %or.val1, align 1
  br i1 %t13, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t14 = load ptr, ptr %cc.addr.0, align 8
  %t15 = getelementptr inbounds %Node, ptr %t14, i32 0, i32 1
  %t16 = load i32, ptr %t15, align 4
  %t17 = getelementptr inbounds [14 x i8], ptr @.str.179, i64 0, i64 0
  call void @die-at(i32 %t16, ptr %t17)
  br label %cond.end0
cond.end0:
  %t19 = load ptr, ptr %cc.addr.0, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 4
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call ptr @node-at(ptr %t21, i32 1)
  store ptr %t22, ptr %binds.addr.18, align 8
  %t23 = load ptr, ptr %binds.addr.18, align 8
  %t24 = getelementptr inbounds %Node, ptr %t23, i32 0, i32 5
  %t25 = load i32, ptr %t24, align 4
  %t26 = srem i32 %t25, 2
  %t27 = icmp ne i32 %t26, 0
  br i1 %t27, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t28 = load ptr, ptr %binds.addr.18, align 8
  %t29 = getelementptr inbounds %Node, ptr %t28, i32 0, i32 1
  %t30 = load i32, ptr %t29, align 4
  %t31 = getelementptr inbounds [31 x i8], ptr @.str.180, i64 0, i64 0
  call void @die-at(i32 %t30, ptr %t31)
  br label %cond.end2
cond.end2:
  %t33 = load ptr, ptr %scope.addr, align 8
  %t34 = call ptr @scope-new(ptr %t33)
  store ptr %t34, ptr %inner.addr.32, align 8
  store i32 0, ptr %i.addr.35, align 4
  br label %while.cond3
while.cond3:
  %t36 = load i32, ptr %i.addr.35, align 4
  %t37 = load ptr, ptr %binds.addr.18, align 8
  %t38 = getelementptr inbounds %Node, ptr %t37, i32 0, i32 5
  %t39 = load i32, ptr %t38, align 4
  %t40 = icmp slt i32 %t36, %t39
  br i1 %t40, label %while.body3, label %while.end3
while.body3:
  %t42 = load ptr, ptr %binds.addr.18, align 8
  %t43 = getelementptr inbounds %Node, ptr %t42, i32 0, i32 4
  %t44 = load ptr, ptr %t43, align 8
  %t45 = load i32, ptr %i.addr.35, align 4
  %t46 = call ptr @node-at(ptr %t44, i32 %t45)
  store ptr %t46, ptr %bname.addr.41, align 8
  %t48 = load ptr, ptr %binds.addr.18, align 8
  %t49 = getelementptr inbounds %Node, ptr %t48, i32 0, i32 4
  %t50 = load ptr, ptr %t49, align 8
  %t51 = load i32, ptr %i.addr.35, align 4
  %t52 = add nsw i32 %t51, 1
  %t53 = call ptr @node-at(ptr %t50, i32 %t52)
  store ptr %t53, ptr %bval-node.addr.47, align 8
  %t54 = load ptr, ptr %bname.addr.41, align 8
  %t55 = getelementptr inbounds %Node, ptr %t54, i32 0, i32 0
  %t56 = load i32, ptr %t55, align 4
  %t57 = icmp ne i32 %t56, 2
  br i1 %t57, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t58 = load ptr, ptr %bname.addr.41, align 8
  %t59 = getelementptr inbounds %Node, ptr %t58, i32 0, i32 1
  %t60 = load i32, ptr %t59, align 4
  %t61 = getelementptr inbounds [33 x i8], ptr @.str.181, i64 0, i64 0
  call void @die-at(i32 %t60, ptr %t61)
  br label %cond.end4
cond.end4:
  store ptr null, ptr %name.addr.62, align 8
  store ptr null, ptr %type-name.addr.63, align 8
  %t64 = load ptr, ptr %bname.addr.41, align 8
  %t65 = getelementptr inbounds %Node, ptr %t64, i32 0, i32 3
  %t66 = load ptr, ptr %t65, align 8
  call void @split-typed(ptr %t66, ptr %name.addr.62, ptr %type-name.addr.63)
  %t67 = load ptr, ptr %type-name.addr.63, align 8
  %t68 = icmp eq ptr %t67, null
  br i1 %t68, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t69 = load ptr, ptr %bname.addr.41, align 8
  %t70 = getelementptr inbounds %Node, ptr %t69, i32 0, i32 1
  %t71 = load i32, ptr %t70, align 4
  %t72 = getelementptr inbounds [27 x i8], ptr @.str.182, i64 0, i64 0
  %t73 = load ptr, ptr %name.addr.62, align 8
  %t74 = call ptr @fmt-s(ptr %t72, ptr %t73)
  call void @die-at(i32 %t71, ptr %t74)
  br label %cond.end5
cond.end5:
  %t76 = load ptr, ptr %type-name.addr.63, align 8
  %t77 = load ptr, ptr %bname.addr.41, align 8
  %t78 = getelementptr inbounds %Node, ptr %t77, i32 0, i32 1
  %t79 = load i32, ptr %t78, align 4
  %t80 = call ptr @parse-type-name(ptr %t76, i32 %t79)
  store ptr %t80, ptr %ty.addr.75, align 8
  %t82 = getelementptr inbounds [13 x i8], ptr @.str.183, i64 0, i64 0
  %t83 = load ptr, ptr %name.addr.62, align 8
  %t84 = load i32, ptr @g-tmp, align 4
  %t85 = call ptr @fmt-sd(ptr %t82, ptr %t83, i32 %t84)
  store ptr %t85, ptr %slot.addr.81, align 8
  %t87 = load ptr, ptr %ty.addr.75, align 8
  %t88 = call i32 @type-size(ptr %t87)
  store i32 %t88, ptr %align.addr.86, align 4
  %t89 = load i32, ptr @g-tmp, align 4
  %t90 = add nsw i32 %t89, 1
  store i32 %t90, ptr @g-tmp, align 4
  %t91 = load ptr, ptr @g-entry-stream, align 8
  %t92 = getelementptr inbounds [28 x i8], ptr @.str.184, i64 0, i64 0
  %t93 = load ptr, ptr %slot.addr.81, align 8
  %t94 = load ptr, ptr %ty.addr.75, align 8
  %t95 = call ptr @type-to-ir(ptr %t94)
  %t96 = load i32, ptr %align.addr.86, align 4
  %t97 = call i32 (ptr, ptr, ...) @fprintf(ptr %t91, ptr %t92, ptr %t93, ptr %t95, i32 %t96)
  %t99 = load ptr, ptr %bval-node.addr.47, align 8
  %t100 = load ptr, ptr %inner.addr.32, align 8
  %t101 = call ptr @emit-node(ptr %t99, ptr %t100)
  store ptr %t101, ptr %v.addr.98, align 8
  %t102 = load ptr, ptr %v.addr.98, align 8
  %t103 = getelementptr inbounds %Val, ptr %t102, i32 0, i32 0
  %t104 = load ptr, ptr %t103, align 8
  %t105 = getelementptr inbounds %Type, ptr %t104, i32 0, i32 0
  %t106 = load i32, ptr %t105, align 4
  %t107 = load ptr, ptr %ty.addr.75, align 8
  %t108 = getelementptr inbounds %Type, ptr %t107, i32 0, i32 0
  %t109 = load i32, ptr %t108, align 4
  %t110 = icmp ne i32 %t106, %t109
  br i1 %t110, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t111 = load ptr, ptr %bval-node.addr.47, align 8
  %t112 = getelementptr inbounds %Node, ptr %t111, i32 0, i32 1
  %t113 = load i32, ptr %t112, align 4
  %t114 = getelementptr inbounds [33 x i8], ptr @.str.185, i64 0, i64 0
  %t115 = load ptr, ptr %name.addr.62, align 8
  %t116 = call ptr @fmt-s(ptr %t114, ptr %t115)
  call void @die-at(i32 %t113, ptr %t116)
  br label %cond.end6
cond.end6:
  %t117 = load ptr, ptr @g-body-stream, align 8
  %t118 = getelementptr inbounds [33 x i8], ptr @.str.186, i64 0, i64 0
  %t119 = load ptr, ptr %ty.addr.75, align 8
  %t120 = call ptr @type-to-ir(ptr %t119)
  %t121 = load ptr, ptr %v.addr.98, align 8
  %t122 = getelementptr inbounds %Val, ptr %t121, i32 0, i32 1
  %t123 = load ptr, ptr %t122, align 8
  %t124 = load ptr, ptr %slot.addr.81, align 8
  %t125 = load i32, ptr %align.addr.86, align 4
  %t126 = call i32 (ptr, ptr, ...) @fprintf(ptr %t117, ptr %t118, ptr %t120, ptr %t123, ptr %t124, i32 %t125)
  %t127 = load ptr, ptr %inner.addr.32, align 8
  %t128 = load ptr, ptr %name.addr.62, align 8
  %t129 = load ptr, ptr %ty.addr.75, align 8
  %t130 = load ptr, ptr %slot.addr.81, align 8
  %t131 = call ptr @scope-define(ptr %t127, ptr %t128, ptr %t129, ptr %t130, i32 1)
  %t132 = load i32, ptr %i.addr.35, align 4
  %t133 = add nsw i32 %t132, 2
  store i32 %t133, ptr %i.addr.35, align 4
  br label %while.cond3
while.end3:
  %t135 = load ptr, ptr @ty-void, align 8
  %t136 = call ptr @alloc-val(ptr %t135, ptr null)
  store ptr %t136, ptr %last.addr.134, align 8
  store i32 2, ptr %j.addr.137, align 4
  br label %while.cond7
while.cond7:
  %t138 = load i32, ptr %j.addr.137, align 4
  %t139 = load ptr, ptr %cc.addr.0, align 8
  %t140 = getelementptr inbounds %Node, ptr %t139, i32 0, i32 5
  %t141 = load i32, ptr %t140, align 4
  %t142 = icmp slt i32 %t138, %t141
  br i1 %t142, label %while.body7, label %while.end7
while.body7:
  %t143 = load ptr, ptr %cc.addr.0, align 8
  %t144 = getelementptr inbounds %Node, ptr %t143, i32 0, i32 4
  %t145 = load ptr, ptr %t144, align 8
  %t146 = load i32, ptr %j.addr.137, align 4
  %t147 = call ptr @node-at(ptr %t145, i32 %t146)
  %t148 = load ptr, ptr %inner.addr.32, align 8
  %t149 = call ptr @emit-node(ptr %t147, ptr %t148)
  store ptr %t149, ptr %last.addr.134, align 8
  %t150 = load i32, ptr %j.addr.137, align 4
  %t151 = add nsw i32 %t150, 1
  store i32 %t151, ptr %j.addr.137, align 4
  br label %while.cond7
while.end7:
  %t152 = load ptr, ptr %last.addr.134, align 8
  ret ptr %t152
}

define ptr @emit-cond(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %nargs.addr.2 = alloca i32, align 4
  %or.val1 = alloca i1, align 1
  %npairs.addr.17 = alloca i32, align 4
  %id.addr.20 = alloca i32, align 4
  %end-lbl.addr.22 = alloca ptr, align 8
  %i.addr.26 = alloca i32, align 4
  %then-lbl.addr.30 = alloca ptr, align 8
  %next-lbl.addr.35 = alloca ptr, align 8
  %test.addr.46 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t3 = load ptr, ptr %cc.addr.0, align 8
  %t4 = getelementptr inbounds %Node, ptr %t3, i32 0, i32 5
  %t5 = load i32, ptr %t4, align 4
  %t6 = sub nsw i32 %t5, 1
  store i32 %t6, ptr %nargs.addr.2, align 4
  %t7 = load i32, ptr %nargs.addr.2, align 4
  %t8 = icmp slt i32 %t7, 2
  store i1 %t8, ptr %or.val1, align 1
  br i1 %t8, label %or.end1, label %or.rhs1
or.rhs1:
  %t9 = load i32, ptr %nargs.addr.2, align 4
  %t10 = srem i32 %t9, 2
  %t11 = icmp ne i32 %t10, 0
  store i1 %t11, ptr %or.val1, align 1
  br label %or.end1
or.end1:
  %t12 = load i1, ptr %or.val1, align 1
  br i1 %t12, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t13 = load ptr, ptr %cc.addr.0, align 8
  %t14 = getelementptr inbounds %Node, ptr %t13, i32 0, i32 1
  %t15 = load i32, ptr %t14, align 4
  %t16 = getelementptr inbounds [35 x i8], ptr @.str.187, i64 0, i64 0
  call void @die-at(i32 %t15, ptr %t16)
  br label %cond.end0
cond.end0:
  %t18 = load i32, ptr %nargs.addr.2, align 4
  %t19 = sdiv i32 %t18, 2
  store i32 %t19, ptr %npairs.addr.17, align 4
  %t21 = call i32 @new-label-id()
  store i32 %t21, ptr %id.addr.20, align 4
  %t23 = getelementptr inbounds [11 x i8], ptr @.str.188, i64 0, i64 0
  %t24 = load i32, ptr %id.addr.20, align 4
  %t25 = call ptr @fmt-i32(ptr %t23, i32 %t24)
  store ptr %t25, ptr %end-lbl.addr.22, align 8
  store i32 0, ptr %i.addr.26, align 4
  br label %while.cond2
while.cond2:
  %t27 = load i32, ptr %i.addr.26, align 4
  %t28 = load i32, ptr %npairs.addr.17, align 4
  %t29 = icmp slt i32 %t27, %t28
  br i1 %t29, label %while.body2, label %while.end2
while.body2:
  %t31 = getelementptr inbounds [15 x i8], ptr @.str.189, i64 0, i64 0
  %t32 = load i32, ptr %id.addr.20, align 4
  %t33 = load i32, ptr %i.addr.26, align 4
  %t34 = call ptr @fmt-i32-i32(ptr %t31, i32 %t32, i32 %t33)
  store ptr %t34, ptr %then-lbl.addr.30, align 8
  %t36 = load ptr, ptr %end-lbl.addr.22, align 8
  store ptr %t36, ptr %next-lbl.addr.35, align 8
  %t37 = load i32, ptr %i.addr.26, align 4
  %t38 = load i32, ptr %npairs.addr.17, align 4
  %t39 = sub nsw i32 %t38, 1
  %t40 = icmp slt i32 %t37, %t39
  br i1 %t40, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t41 = getelementptr inbounds [15 x i8], ptr @.str.190, i64 0, i64 0
  %t42 = load i32, ptr %id.addr.20, align 4
  %t43 = load i32, ptr %i.addr.26, align 4
  %t44 = add nsw i32 %t43, 1
  %t45 = call ptr @fmt-i32-i32(ptr %t41, i32 %t42, i32 %t44)
  store ptr %t45, ptr %next-lbl.addr.35, align 8
  br label %cond.end3
cond.end3:
  %t47 = load ptr, ptr %cc.addr.0, align 8
  %t48 = getelementptr inbounds %Node, ptr %t47, i32 0, i32 4
  %t49 = load ptr, ptr %t48, align 8
  %t50 = load i32, ptr %i.addr.26, align 4
  %t51 = mul nsw i32 %t50, 2
  %t52 = add nsw i32 1, %t51
  %t53 = call ptr @node-at(ptr %t49, i32 %t52)
  %t54 = load ptr, ptr %scope.addr, align 8
  %t55 = call ptr @emit-node(ptr %t53, ptr %t54)
  store ptr %t55, ptr %test.addr.46, align 8
  %t56 = load ptr, ptr %test.addr.46, align 8
  %t57 = getelementptr inbounds %Val, ptr %t56, i32 0, i32 0
  %t58 = load ptr, ptr %t57, align 8
  %t59 = getelementptr inbounds %Type, ptr %t58, i32 0, i32 0
  %t60 = load i32, ptr %t59, align 4
  %t61 = icmp ne i32 %t60, 1
  br i1 %t61, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t62 = load ptr, ptr %cc.addr.0, align 8
  %t63 = getelementptr inbounds %Node, ptr %t62, i32 0, i32 4
  %t64 = load ptr, ptr %t63, align 8
  %t65 = load i32, ptr %i.addr.26, align 4
  %t66 = mul nsw i32 %t65, 2
  %t67 = add nsw i32 1, %t66
  %t68 = call ptr @node-at(ptr %t64, i32 %t67)
  %t69 = getelementptr inbounds %Node, ptr %t68, i32 0, i32 1
  %t70 = load i32, ptr %t69, align 4
  %t71 = getelementptr inbounds [22 x i8], ptr @.str.191, i64 0, i64 0
  call void @die-at(i32 %t70, ptr %t71)
  br label %cond.end4
cond.end4:
  %t72 = load ptr, ptr @g-body-stream, align 8
  %t73 = getelementptr inbounds [36 x i8], ptr @.str.192, i64 0, i64 0
  %t74 = load ptr, ptr %test.addr.46, align 8
  %t75 = getelementptr inbounds %Val, ptr %t74, i32 0, i32 1
  %t76 = load ptr, ptr %t75, align 8
  %t77 = load ptr, ptr %then-lbl.addr.30, align 8
  %t78 = load ptr, ptr %next-lbl.addr.35, align 8
  %t79 = call i32 (ptr, ptr, ...) @fprintf(ptr %t72, ptr %t73, ptr %t76, ptr %t77, ptr %t78)
  %t80 = load ptr, ptr @g-body-stream, align 8
  %t81 = getelementptr inbounds [5 x i8], ptr @.str.193, i64 0, i64 0
  %t82 = load ptr, ptr %then-lbl.addr.30, align 8
  %t83 = call i32 (ptr, ptr, ...) @fprintf(ptr %t80, ptr %t81, ptr %t82)
  store i32 0, ptr @g-block-term, align 4
  %t84 = load ptr, ptr %cc.addr.0, align 8
  %t85 = getelementptr inbounds %Node, ptr %t84, i32 0, i32 4
  %t86 = load ptr, ptr %t85, align 8
  %t87 = load i32, ptr %i.addr.26, align 4
  %t88 = mul nsw i32 %t87, 2
  %t89 = add nsw i32 2, %t88
  %t90 = call ptr @node-at(ptr %t86, i32 %t89)
  %t91 = load ptr, ptr %scope.addr, align 8
  %t92 = call ptr @emit-node(ptr %t90, ptr %t91)
  %t93 = load i32, ptr @g-block-term, align 4
  %t94 = icmp eq i32 %t93, 0
  br i1 %t94, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t95 = load ptr, ptr @g-body-stream, align 8
  %t96 = getelementptr inbounds [17 x i8], ptr @.str.194, i64 0, i64 0
  %t97 = load ptr, ptr %end-lbl.addr.22, align 8
  %t98 = call i32 (ptr, ptr, ...) @fprintf(ptr %t95, ptr %t96, ptr %t97)
  br label %cond.end5
cond.end5:
  %t99 = load i32, ptr %i.addr.26, align 4
  %t100 = load i32, ptr %npairs.addr.17, align 4
  %t101 = sub nsw i32 %t100, 1
  %t102 = icmp slt i32 %t99, %t101
  br i1 %t102, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t103 = load ptr, ptr @g-body-stream, align 8
  %t104 = getelementptr inbounds [5 x i8], ptr @.str.195, i64 0, i64 0
  %t105 = load ptr, ptr %next-lbl.addr.35, align 8
  %t106 = call i32 (ptr, ptr, ...) @fprintf(ptr %t103, ptr %t104, ptr %t105)
  store i32 0, ptr @g-block-term, align 4
  br label %cond.end6
cond.end6:
  %t107 = load i32, ptr %i.addr.26, align 4
  %t108 = add nsw i32 %t107, 1
  store i32 %t108, ptr %i.addr.26, align 4
  br label %while.cond2
while.end2:
  %t109 = load ptr, ptr @g-body-stream, align 8
  %t110 = getelementptr inbounds [5 x i8], ptr @.str.196, i64 0, i64 0
  %t111 = load ptr, ptr %end-lbl.addr.22, align 8
  %t112 = call i32 (ptr, ptr, ...) @fprintf(ptr %t109, ptr %t110, ptr %t111)
  store i32 0, ptr @g-block-term, align 4
  %t113 = load ptr, ptr @ty-void, align 8
  %t114 = call ptr @alloc-val(ptr %t113, ptr null)
  ret ptr %t114
}

define ptr @emit-while(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %id.addr.10 = alloca i32, align 4
  %cond-lbl.addr.12 = alloca ptr, align 8
  %body-lbl.addr.16 = alloca ptr, align 8
  %end-lbl.addr.20 = alloca ptr, align 8
  %cond.addr.32 = alloca ptr, align 8
  %i.addr.64 = alloca i32, align 4
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [25 x i8], ptr @.str.197, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = call i32 @new-label-id()
  store i32 %t11, ptr %id.addr.10, align 4
  %t13 = getelementptr inbounds [13 x i8], ptr @.str.198, i64 0, i64 0
  %t14 = load i32, ptr %id.addr.10, align 4
  %t15 = call ptr @fmt-i32(ptr %t13, i32 %t14)
  store ptr %t15, ptr %cond-lbl.addr.12, align 8
  %t17 = getelementptr inbounds [13 x i8], ptr @.str.199, i64 0, i64 0
  %t18 = load i32, ptr %id.addr.10, align 4
  %t19 = call ptr @fmt-i32(ptr %t17, i32 %t18)
  store ptr %t19, ptr %body-lbl.addr.16, align 8
  %t21 = getelementptr inbounds [12 x i8], ptr @.str.200, i64 0, i64 0
  %t22 = load i32, ptr %id.addr.10, align 4
  %t23 = call ptr @fmt-i32(ptr %t21, i32 %t22)
  store ptr %t23, ptr %end-lbl.addr.20, align 8
  %t24 = load ptr, ptr @g-body-stream, align 8
  %t25 = getelementptr inbounds [17 x i8], ptr @.str.201, i64 0, i64 0
  %t26 = load ptr, ptr %cond-lbl.addr.12, align 8
  %t27 = call i32 (ptr, ptr, ...) @fprintf(ptr %t24, ptr %t25, ptr %t26)
  %t28 = load ptr, ptr @g-body-stream, align 8
  %t29 = getelementptr inbounds [5 x i8], ptr @.str.202, i64 0, i64 0
  %t30 = load ptr, ptr %cond-lbl.addr.12, align 8
  %t31 = call i32 (ptr, ptr, ...) @fprintf(ptr %t28, ptr %t29, ptr %t30)
  store i32 0, ptr @g-block-term, align 4
  %t33 = load ptr, ptr %cc.addr.0, align 8
  %t34 = getelementptr inbounds %Node, ptr %t33, i32 0, i32 4
  %t35 = load ptr, ptr %t34, align 8
  %t36 = call ptr @node-at(ptr %t35, i32 1)
  %t37 = load ptr, ptr %scope.addr, align 8
  %t38 = call ptr @emit-node(ptr %t36, ptr %t37)
  store ptr %t38, ptr %cond.addr.32, align 8
  %t39 = load ptr, ptr %cond.addr.32, align 8
  %t40 = getelementptr inbounds %Val, ptr %t39, i32 0, i32 0
  %t41 = load ptr, ptr %t40, align 8
  %t42 = getelementptr inbounds %Type, ptr %t41, i32 0, i32 0
  %t43 = load i32, ptr %t42, align 4
  %t44 = icmp ne i32 %t43, 1
  br i1 %t44, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t45 = load ptr, ptr %cc.addr.0, align 8
  %t46 = getelementptr inbounds %Node, ptr %t45, i32 0, i32 4
  %t47 = load ptr, ptr %t46, align 8
  %t48 = call ptr @node-at(ptr %t47, i32 1)
  %t49 = getelementptr inbounds %Node, ptr %t48, i32 0, i32 1
  %t50 = load i32, ptr %t49, align 4
  %t51 = getelementptr inbounds [27 x i8], ptr @.str.203, i64 0, i64 0
  call void @die-at(i32 %t50, ptr %t51)
  br label %cond.end1
cond.end1:
  %t52 = load ptr, ptr @g-body-stream, align 8
  %t53 = getelementptr inbounds [36 x i8], ptr @.str.204, i64 0, i64 0
  %t54 = load ptr, ptr %cond.addr.32, align 8
  %t55 = getelementptr inbounds %Val, ptr %t54, i32 0, i32 1
  %t56 = load ptr, ptr %t55, align 8
  %t57 = load ptr, ptr %body-lbl.addr.16, align 8
  %t58 = load ptr, ptr %end-lbl.addr.20, align 8
  %t59 = call i32 (ptr, ptr, ...) @fprintf(ptr %t52, ptr %t53, ptr %t56, ptr %t57, ptr %t58)
  %t60 = load ptr, ptr @g-body-stream, align 8
  %t61 = getelementptr inbounds [5 x i8], ptr @.str.205, i64 0, i64 0
  %t62 = load ptr, ptr %body-lbl.addr.16, align 8
  %t63 = call i32 (ptr, ptr, ...) @fprintf(ptr %t60, ptr %t61, ptr %t62)
  store i32 0, ptr @g-block-term, align 4
  store i32 2, ptr %i.addr.64, align 4
  br label %while.cond2
while.cond2:
  %t65 = load i32, ptr %i.addr.64, align 4
  %t66 = load ptr, ptr %cc.addr.0, align 8
  %t67 = getelementptr inbounds %Node, ptr %t66, i32 0, i32 5
  %t68 = load i32, ptr %t67, align 4
  %t69 = icmp slt i32 %t65, %t68
  br i1 %t69, label %while.body2, label %while.end2
while.body2:
  %t70 = load ptr, ptr %cc.addr.0, align 8
  %t71 = getelementptr inbounds %Node, ptr %t70, i32 0, i32 4
  %t72 = load ptr, ptr %t71, align 8
  %t73 = load i32, ptr %i.addr.64, align 4
  %t74 = call ptr @node-at(ptr %t72, i32 %t73)
  %t75 = load ptr, ptr %scope.addr, align 8
  %t76 = call ptr @emit-node(ptr %t74, ptr %t75)
  %t77 = load i32, ptr %i.addr.64, align 4
  %t78 = add nsw i32 %t77, 1
  store i32 %t78, ptr %i.addr.64, align 4
  br label %while.cond2
while.end2:
  %t79 = load i32, ptr @g-block-term, align 4
  %t80 = icmp eq i32 %t79, 0
  br i1 %t80, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t81 = load ptr, ptr @g-body-stream, align 8
  %t82 = getelementptr inbounds [17 x i8], ptr @.str.206, i64 0, i64 0
  %t83 = load ptr, ptr %cond-lbl.addr.12, align 8
  %t84 = call i32 (ptr, ptr, ...) @fprintf(ptr %t81, ptr %t82, ptr %t83)
  br label %cond.end3
cond.end3:
  %t85 = load ptr, ptr @g-body-stream, align 8
  %t86 = getelementptr inbounds [5 x i8], ptr @.str.207, i64 0, i64 0
  %t87 = load ptr, ptr %end-lbl.addr.20, align 8
  %t88 = call i32 (ptr, ptr, ...) @fprintf(ptr %t85, ptr %t86, ptr %t87)
  store i32 0, ptr @g-block-term, align 4
  %t89 = load ptr, ptr @ty-void, align 8
  %t90 = call ptr @alloc-val(ptr %t89, ptr null)
  ret ptr %t90
}

define ptr @emit-set(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %target.addr.10 = alloca ptr, align 8
  %sym.addr.23 = alloca ptr, align 8
  %or.val3 = alloca i1, align 1
  %v.addr.44 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [20 x i8], ptr @.str.208, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %target.addr.10, align 8
  %t15 = load ptr, ptr %target.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %target.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [28 x i8], ptr @.str.209, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %scope.addr, align 8
  %t25 = load ptr, ptr %target.addr.10, align 8
  %t26 = getelementptr inbounds %Node, ptr %t25, i32 0, i32 3
  %t27 = load ptr, ptr %t26, align 8
  %t28 = call ptr @scope-lookup(ptr %t24, ptr %t27)
  store ptr %t28, ptr %sym.addr.23, align 8
  %t29 = load ptr, ptr %sym.addr.23, align 8
  %t30 = icmp eq ptr %t29, null
  store i1 %t30, ptr %or.val3, align 1
  br i1 %t30, label %or.end3, label %or.rhs3
or.rhs3:
  %t31 = load ptr, ptr %sym.addr.23, align 8
  %t32 = getelementptr inbounds %Sym, ptr %t31, i32 0, i32 3
  %t33 = load i32, ptr %t32, align 4
  %t34 = icmp eq i32 %t33, 0
  store i1 %t34, ptr %or.val3, align 1
  br label %or.end3
or.end3:
  %t35 = load i1, ptr %or.val3, align 1
  br i1 %t35, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t36 = load ptr, ptr %target.addr.10, align 8
  %t37 = getelementptr inbounds %Node, ptr %t36, i32 0, i32 1
  %t38 = load i32, ptr %t37, align 4
  %t39 = getelementptr inbounds [27 x i8], ptr @.str.210, i64 0, i64 0
  %t40 = load ptr, ptr %target.addr.10, align 8
  %t41 = getelementptr inbounds %Node, ptr %t40, i32 0, i32 3
  %t42 = load ptr, ptr %t41, align 8
  %t43 = call ptr @fmt-s(ptr %t39, ptr %t42)
  call void @die-at(i32 %t38, ptr %t43)
  br label %cond.end2
cond.end2:
  %t45 = load ptr, ptr %cc.addr.0, align 8
  %t46 = getelementptr inbounds %Node, ptr %t45, i32 0, i32 4
  %t47 = load ptr, ptr %t46, align 8
  %t48 = call ptr @node-at(ptr %t47, i32 2)
  %t49 = load ptr, ptr %scope.addr, align 8
  %t50 = call ptr @emit-node(ptr %t48, ptr %t49)
  store ptr %t50, ptr %v.addr.44, align 8
  %t51 = load ptr, ptr %v.addr.44, align 8
  %t52 = getelementptr inbounds %Val, ptr %t51, i32 0, i32 0
  %t53 = load ptr, ptr %t52, align 8
  %t54 = getelementptr inbounds %Type, ptr %t53, i32 0, i32 0
  %t55 = load i32, ptr %t54, align 4
  %t56 = load ptr, ptr %sym.addr.23, align 8
  %t57 = getelementptr inbounds %Sym, ptr %t56, i32 0, i32 1
  %t58 = load ptr, ptr %t57, align 8
  %t59 = getelementptr inbounds %Type, ptr %t58, i32 0, i32 0
  %t60 = load i32, ptr %t59, align 4
  %t61 = icmp ne i32 %t55, %t60
  br i1 %t61, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t62 = load ptr, ptr %cc.addr.0, align 8
  %t63 = getelementptr inbounds %Node, ptr %t62, i32 0, i32 1
  %t64 = load i32, ptr %t63, align 4
  %t65 = getelementptr inbounds [29 x i8], ptr @.str.211, i64 0, i64 0
  %t66 = load ptr, ptr %target.addr.10, align 8
  %t67 = getelementptr inbounds %Node, ptr %t66, i32 0, i32 3
  %t68 = load ptr, ptr %t67, align 8
  %t69 = call ptr @fmt-s(ptr %t65, ptr %t68)
  call void @die-at(i32 %t64, ptr %t69)
  br label %cond.end4
cond.end4:
  %t70 = load ptr, ptr @g-body-stream, align 8
  %t71 = getelementptr inbounds [33 x i8], ptr @.str.212, i64 0, i64 0
  %t72 = load ptr, ptr %sym.addr.23, align 8
  %t73 = getelementptr inbounds %Sym, ptr %t72, i32 0, i32 1
  %t74 = load ptr, ptr %t73, align 8
  %t75 = call ptr @type-to-ir(ptr %t74)
  %t76 = load ptr, ptr %v.addr.44, align 8
  %t77 = getelementptr inbounds %Val, ptr %t76, i32 0, i32 1
  %t78 = load ptr, ptr %t77, align 8
  %t79 = load ptr, ptr %sym.addr.23, align 8
  %t80 = getelementptr inbounds %Sym, ptr %t79, i32 0, i32 2
  %t81 = load ptr, ptr %t80, align 8
  %t82 = load ptr, ptr %sym.addr.23, align 8
  %t83 = getelementptr inbounds %Sym, ptr %t82, i32 0, i32 1
  %t84 = load ptr, ptr %t83, align 8
  %t85 = call i32 @type-size(ptr %t84)
  %t86 = call i32 (ptr, ptr, ...) @fprintf(ptr %t70, ptr %t71, ptr %t75, ptr %t78, ptr %t81, i32 %t85)
  %t87 = load ptr, ptr @ty-void, align 8
  %t88 = call ptr @alloc-val(ptr %t87, ptr null)
  ret ptr %t88
}

define ptr @emit-inc(ptr %call.arg, ptr %scope.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %target.addr.10 = alloca ptr, align 8
  %sym.addr.23 = alloca ptr, align 8
  %or.val3 = alloca i1, align 1
  %ir.addr.53 = alloca ptr, align 8
  %align.addr.58 = alloca i32, align 4
  %t1.addr.63 = alloca ptr, align 8
  %t2.addr.74 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [19 x i8], ptr @.str.213, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %target.addr.10, align 8
  %t15 = load ptr, ptr %target.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %target.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [28 x i8], ptr @.str.214, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %scope.addr, align 8
  %t25 = load ptr, ptr %target.addr.10, align 8
  %t26 = getelementptr inbounds %Node, ptr %t25, i32 0, i32 3
  %t27 = load ptr, ptr %t26, align 8
  %t28 = call ptr @scope-lookup(ptr %t24, ptr %t27)
  store ptr %t28, ptr %sym.addr.23, align 8
  %t29 = load ptr, ptr %sym.addr.23, align 8
  %t30 = icmp eq ptr %t29, null
  store i1 %t30, ptr %or.val3, align 1
  br i1 %t30, label %or.end3, label %or.rhs3
or.rhs3:
  %t31 = load ptr, ptr %sym.addr.23, align 8
  %t32 = getelementptr inbounds %Sym, ptr %t31, i32 0, i32 3
  %t33 = load i32, ptr %t32, align 4
  %t34 = icmp eq i32 %t33, 0
  store i1 %t34, ptr %or.val3, align 1
  br label %or.end3
or.end3:
  %t35 = load i1, ptr %or.val3, align 1
  br i1 %t35, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t36 = load ptr, ptr %target.addr.10, align 8
  %t37 = getelementptr inbounds %Node, ptr %t36, i32 0, i32 1
  %t38 = load i32, ptr %t37, align 4
  %t39 = getelementptr inbounds [27 x i8], ptr @.str.215, i64 0, i64 0
  %t40 = load ptr, ptr %target.addr.10, align 8
  %t41 = getelementptr inbounds %Node, ptr %t40, i32 0, i32 3
  %t42 = load ptr, ptr %t41, align 8
  %t43 = call ptr @fmt-s(ptr %t39, ptr %t42)
  call void @die-at(i32 %t38, ptr %t43)
  br label %cond.end2
cond.end2:
  %t44 = load ptr, ptr %sym.addr.23, align 8
  %t45 = getelementptr inbounds %Sym, ptr %t44, i32 0, i32 1
  %t46 = load ptr, ptr %t45, align 8
  %t47 = call i32 @is-int-type(ptr %t46)
  %t48 = icmp eq i32 %t47, 0
  br i1 %t48, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t49 = load ptr, ptr %cc.addr.0, align 8
  %t50 = getelementptr inbounds %Node, ptr %t49, i32 0, i32 1
  %t51 = load i32, ptr %t50, align 4
  %t52 = getelementptr inbounds [22 x i8], ptr @.str.216, i64 0, i64 0
  call void @die-at(i32 %t51, ptr %t52)
  br label %cond.end4
cond.end4:
  %t54 = load ptr, ptr %sym.addr.23, align 8
  %t55 = getelementptr inbounds %Sym, ptr %t54, i32 0, i32 1
  %t56 = load ptr, ptr %t55, align 8
  %t57 = call ptr @type-to-ir(ptr %t56)
  store ptr %t57, ptr %ir.addr.53, align 8
  %t59 = load ptr, ptr %sym.addr.23, align 8
  %t60 = getelementptr inbounds %Sym, ptr %t59, i32 0, i32 1
  %t61 = load ptr, ptr %t60, align 8
  %t62 = call i32 @type-size(ptr %t61)
  store i32 %t62, ptr %align.addr.58, align 4
  %t64 = call ptr @new-tmp()
  store ptr %t64, ptr %t1.addr.63, align 8
  %t65 = load ptr, ptr @g-body-stream, align 8
  %t66 = getelementptr inbounds [34 x i8], ptr @.str.217, i64 0, i64 0
  %t67 = load ptr, ptr %t1.addr.63, align 8
  %t68 = load ptr, ptr %ir.addr.53, align 8
  %t69 = load ptr, ptr %sym.addr.23, align 8
  %t70 = getelementptr inbounds %Sym, ptr %t69, i32 0, i32 2
  %t71 = load ptr, ptr %t70, align 8
  %t72 = load i32, ptr %align.addr.58, align 4
  %t73 = call i32 (ptr, ptr, ...) @fprintf(ptr %t65, ptr %t66, ptr %t67, ptr %t68, ptr %t71, i32 %t72)
  %t75 = call ptr @new-tmp()
  store ptr %t75, ptr %t2.addr.74, align 8
  %t76 = load ptr, ptr @g-body-stream, align 8
  %t77 = getelementptr inbounds [25 x i8], ptr @.str.218, i64 0, i64 0
  %t78 = load ptr, ptr %t2.addr.74, align 8
  %t79 = load ptr, ptr %ir.addr.53, align 8
  %t80 = load ptr, ptr %t1.addr.63, align 8
  %t81 = call i32 (ptr, ptr, ...) @fprintf(ptr %t76, ptr %t77, ptr %t78, ptr %t79, ptr %t80)
  %t82 = load ptr, ptr @g-body-stream, align 8
  %t83 = getelementptr inbounds [33 x i8], ptr @.str.219, i64 0, i64 0
  %t84 = load ptr, ptr %ir.addr.53, align 8
  %t85 = load ptr, ptr %t2.addr.74, align 8
  %t86 = load ptr, ptr %sym.addr.23, align 8
  %t87 = getelementptr inbounds %Sym, ptr %t86, i32 0, i32 2
  %t88 = load ptr, ptr %t87, align 8
  %t89 = load i32, ptr %align.addr.58, align 4
  %t90 = call i32 (ptr, ptr, ...) @fprintf(ptr %t82, ptr %t83, ptr %t84, ptr %t85, ptr %t88, i32 %t89)
  %t91 = load ptr, ptr @ty-void, align 8
  %t92 = call ptr @alloc-val(ptr %t91, ptr null)
  ret ptr %t92
}

define ptr @emit-list(ptr %n.arg, ptr %scope.arg) {
entry:
  %n.addr = alloca ptr, align 8
  store ptr %n.arg, ptr %n.addr, align 8
  %scope.addr = alloca ptr, align 8
  store ptr %scope.arg, ptr %scope.addr, align 8
  %nn.addr.0 = alloca ptr, align 8
  %head.addr.10 = alloca ptr, align 8
  %h.addr.23 = alloca ptr, align 8
  %op.addr.181 = alloca ptr, align 8
  %sym.addr.190 = alloca ptr, align 8
  %t1 = load ptr, ptr %n.addr, align 8
  store ptr %t1, ptr %nn.addr.0, align 8
  %t2 = load ptr, ptr %nn.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp eq i32 %t4, 0
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %nn.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [11 x i8], ptr @.str.220, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %nn.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 0)
  store ptr %t14, ptr %head.addr.10, align 8
  %t15 = load ptr, ptr %head.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %head.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [25 x i8], ptr @.str.221, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %head.addr.10, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 3
  %t26 = load ptr, ptr %t25, align 8
  store ptr %t26, ptr %h.addr.23, align 8
  %t27 = load ptr, ptr %h.addr.23, align 8
  %t28 = getelementptr inbounds [7 x i8], ptr @.str.222, i64 0, i64 0
  %t29 = call i32 @strcmp(ptr %t27, ptr %t28)
  %t30 = icmp eq i32 %t29, 0
  br i1 %t30, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t31 = load ptr, ptr %n.addr, align 8
  %t32 = load ptr, ptr %scope.addr, align 8
  %t33 = call ptr @emit-return(ptr %t31, ptr %t32)
  ret ptr %t33
cond.end2:
  %t34 = load ptr, ptr %h.addr.23, align 8
  %t35 = getelementptr inbounds [3 x i8], ptr @.str.223, i64 0, i64 0
  %t36 = call i32 @strcmp(ptr %t34, ptr %t35)
  %t37 = icmp eq i32 %t36, 0
  br i1 %t37, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t38 = load ptr, ptr %n.addr, align 8
  %t39 = load ptr, ptr %scope.addr, align 8
  %t40 = call ptr @emit-do(ptr %t38, ptr %t39)
  ret ptr %t40
cond.end3:
  %t41 = load ptr, ptr %h.addr.23, align 8
  %t42 = getelementptr inbounds [4 x i8], ptr @.str.224, i64 0, i64 0
  %t43 = call i32 @strcmp(ptr %t41, ptr %t42)
  %t44 = icmp eq i32 %t43, 0
  br i1 %t44, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t45 = load ptr, ptr %n.addr, align 8
  %t46 = load ptr, ptr %scope.addr, align 8
  %t47 = call ptr @emit-let(ptr %t45, ptr %t46)
  ret ptr %t47
cond.end4:
  %t48 = load ptr, ptr %h.addr.23, align 8
  %t49 = getelementptr inbounds [5 x i8], ptr @.str.225, i64 0, i64 0
  %t50 = call i32 @strcmp(ptr %t48, ptr %t49)
  %t51 = icmp eq i32 %t50, 0
  br i1 %t51, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t52 = load ptr, ptr %n.addr, align 8
  %t53 = load ptr, ptr %scope.addr, align 8
  %t54 = call ptr @emit-cond(ptr %t52, ptr %t53)
  ret ptr %t54
cond.end5:
  %t55 = load ptr, ptr %h.addr.23, align 8
  %t56 = getelementptr inbounds [6 x i8], ptr @.str.226, i64 0, i64 0
  %t57 = call i32 @strcmp(ptr %t55, ptr %t56)
  %t58 = icmp eq i32 %t57, 0
  br i1 %t58, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t59 = load ptr, ptr %n.addr, align 8
  %t60 = load ptr, ptr %scope.addr, align 8
  %t61 = call ptr @emit-while(ptr %t59, ptr %t60)
  ret ptr %t61
cond.end6:
  %t62 = load ptr, ptr %h.addr.23, align 8
  %t63 = getelementptr inbounds [5 x i8], ptr @.str.227, i64 0, i64 0
  %t64 = call i32 @strcmp(ptr %t62, ptr %t63)
  %t65 = icmp eq i32 %t64, 0
  br i1 %t65, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t66 = load ptr, ptr %n.addr, align 8
  %t67 = load ptr, ptr %scope.addr, align 8
  %t68 = call ptr @emit-set(ptr %t66, ptr %t67)
  ret ptr %t68
cond.end7:
  %t69 = load ptr, ptr %h.addr.23, align 8
  %t70 = getelementptr inbounds [5 x i8], ptr @.str.228, i64 0, i64 0
  %t71 = call i32 @strcmp(ptr %t69, ptr %t70)
  %t72 = icmp eq i32 %t71, 0
  br i1 %t72, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t73 = load ptr, ptr %n.addr, align 8
  %t74 = load ptr, ptr %scope.addr, align 8
  %t75 = call ptr @emit-inc(ptr %t73, ptr %t74)
  ret ptr %t75
cond.end8:
  %t76 = load ptr, ptr %h.addr.23, align 8
  %t77 = getelementptr inbounds [4 x i8], ptr @.str.229, i64 0, i64 0
  %t78 = call i32 @strcmp(ptr %t76, ptr %t77)
  %t79 = icmp eq i32 %t78, 0
  br i1 %t79, label %cond.then9.0, label %cond.end9
cond.then9.0:
  %t80 = load ptr, ptr %n.addr, align 8
  %t81 = load ptr, ptr %scope.addr, align 8
  %t82 = call ptr @emit-not(ptr %t80, ptr %t81)
  ret ptr %t82
cond.end9:
  %t83 = load ptr, ptr %h.addr.23, align 8
  %t84 = getelementptr inbounds [4 x i8], ptr @.str.230, i64 0, i64 0
  %t85 = call i32 @strcmp(ptr %t83, ptr %t84)
  %t86 = icmp eq i32 %t85, 0
  br i1 %t86, label %cond.then10.0, label %cond.end10
cond.then10.0:
  %t87 = load ptr, ptr %n.addr, align 8
  %t88 = load ptr, ptr %scope.addr, align 8
  %t89 = call ptr @emit-short-circuit(ptr %t87, ptr %t88, i32 1)
  ret ptr %t89
cond.end10:
  %t90 = load ptr, ptr %h.addr.23, align 8
  %t91 = getelementptr inbounds [3 x i8], ptr @.str.231, i64 0, i64 0
  %t92 = call i32 @strcmp(ptr %t90, ptr %t91)
  %t93 = icmp eq i32 %t92, 0
  br i1 %t93, label %cond.then11.0, label %cond.end11
cond.then11.0:
  %t94 = load ptr, ptr %n.addr, align 8
  %t95 = load ptr, ptr %scope.addr, align 8
  %t96 = call ptr @emit-short-circuit(ptr %t94, ptr %t95, i32 0)
  ret ptr %t96
cond.end11:
  %t97 = load ptr, ptr %h.addr.23, align 8
  %t98 = getelementptr inbounds [5 x i8], ptr @.str.232, i64 0, i64 0
  %t99 = call i32 @strcmp(ptr %t97, ptr %t98)
  %t100 = icmp eq i32 %t99, 0
  br i1 %t100, label %cond.then12.0, label %cond.end12
cond.then12.0:
  %t101 = load ptr, ptr %n.addr, align 8
  %t102 = load ptr, ptr %scope.addr, align 8
  %t103 = call ptr @emit-cast(ptr %t101, ptr %t102)
  ret ptr %t103
cond.end12:
  %t104 = load ptr, ptr %h.addr.23, align 8
  %t105 = getelementptr inbounds [8 x i8], ptr @.str.233, i64 0, i64 0
  %t106 = call i32 @strcmp(ptr %t104, ptr %t105)
  %t107 = icmp eq i32 %t106, 0
  br i1 %t107, label %cond.then13.0, label %cond.end13
cond.then13.0:
  %t108 = load ptr, ptr %n.addr, align 8
  %t109 = load ptr, ptr %scope.addr, align 8
  %t110 = call ptr @emit-addr-of(ptr %t108, ptr %t109)
  ret ptr %t110
cond.end13:
  %t111 = load ptr, ptr %h.addr.23, align 8
  %t112 = getelementptr inbounds [6 x i8], ptr @.str.234, i64 0, i64 0
  %t113 = call i32 @strcmp(ptr %t111, ptr %t112)
  %t114 = icmp eq i32 %t113, 0
  br i1 %t114, label %cond.then14.0, label %cond.end14
cond.then14.0:
  %t115 = load ptr, ptr %n.addr, align 8
  %t116 = load ptr, ptr %scope.addr, align 8
  %t117 = call ptr @emit-deref(ptr %t115, ptr %t116)
  ret ptr %t117
cond.end14:
  %t118 = load ptr, ptr %h.addr.23, align 8
  %t119 = getelementptr inbounds [9 x i8], ptr @.str.235, i64 0, i64 0
  %t120 = call i32 @strcmp(ptr %t118, ptr %t119)
  %t121 = icmp eq i32 %t120, 0
  br i1 %t121, label %cond.then15.0, label %cond.end15
cond.then15.0:
  %t122 = load ptr, ptr %n.addr, align 8
  %t123 = load ptr, ptr %scope.addr, align 8
  %t124 = call ptr @emit-ptr-set(ptr %t122, ptr %t123)
  ret ptr %t124
cond.end15:
  %t125 = load ptr, ptr %h.addr.23, align 8
  %t126 = getelementptr inbounds [5 x i8], ptr @.str.236, i64 0, i64 0
  %t127 = call i32 @strcmp(ptr %t125, ptr %t126)
  %t128 = icmp eq i32 %t127, 0
  br i1 %t128, label %cond.then16.0, label %cond.end16
cond.then16.0:
  %t129 = load ptr, ptr %n.addr, align 8
  %t130 = load ptr, ptr %scope.addr, align 8
  %t131 = call ptr @emit-ptr-add(ptr %t129, ptr %t130)
  ret ptr %t131
cond.end16:
  %t132 = load ptr, ptr %h.addr.23, align 8
  %t133 = getelementptr inbounds [2 x i8], ptr @.str.237, i64 0, i64 0
  %t134 = call i32 @strcmp(ptr %t132, ptr %t133)
  %t135 = icmp eq i32 %t134, 0
  br i1 %t135, label %cond.then17.0, label %cond.end17
cond.then17.0:
  %t136 = load ptr, ptr %n.addr, align 8
  %t137 = load ptr, ptr %scope.addr, align 8
  %t138 = call ptr @emit-field-get(ptr %t136, ptr %t137)
  ret ptr %t138
cond.end17:
  %t139 = load ptr, ptr %h.addr.23, align 8
  %t140 = getelementptr inbounds [6 x i8], ptr @.str.238, i64 0, i64 0
  %t141 = call i32 @strcmp(ptr %t139, ptr %t140)
  %t142 = icmp eq i32 %t141, 0
  br i1 %t142, label %cond.then18.0, label %cond.end18
cond.then18.0:
  %t143 = load ptr, ptr %n.addr, align 8
  %t144 = load ptr, ptr %scope.addr, align 8
  %t145 = call ptr @emit-field-set(ptr %t143, ptr %t144)
  ret ptr %t145
cond.end18:
  %t146 = load ptr, ptr %h.addr.23, align 8
  %t147 = getelementptr inbounds [7 x i8], ptr @.str.239, i64 0, i64 0
  %t148 = call i32 @strcmp(ptr %t146, ptr %t147)
  %t149 = icmp eq i32 %t148, 0
  br i1 %t149, label %cond.then19.0, label %cond.end19
cond.then19.0:
  %t150 = load ptr, ptr %n.addr, align 8
  %t151 = load ptr, ptr %scope.addr, align 8
  %t152 = call ptr @emit-sizeof(ptr %t150, ptr %t151)
  ret ptr %t152
cond.end19:
  %t153 = load ptr, ptr %h.addr.23, align 8
  %t154 = getelementptr inbounds [7 x i8], ptr @.str.240, i64 0, i64 0
  %t155 = call i32 @strcmp(ptr %t153, ptr %t154)
  %t156 = icmp eq i32 %t155, 0
  br i1 %t156, label %cond.then20.0, label %cond.end20
cond.then20.0:
  %t157 = load ptr, ptr %n.addr, align 8
  %t158 = load ptr, ptr %scope.addr, align 8
  %t159 = call ptr @emit-alloca-form(ptr %t157, ptr %t158)
  ret ptr %t159
cond.end20:
  %t160 = load ptr, ptr %h.addr.23, align 8
  %t161 = getelementptr inbounds [5 x i8], ptr @.str.241, i64 0, i64 0
  %t162 = call i32 @strcmp(ptr %t160, ptr %t161)
  %t163 = icmp eq i32 %t162, 0
  br i1 %t163, label %cond.then21.0, label %cond.end21
cond.then21.0:
  %t164 = load ptr, ptr %n.addr, align 8
  %t165 = load ptr, ptr %scope.addr, align 8
  %t166 = call ptr @emit-char(ptr %t164, ptr %t165)
  ret ptr %t166
cond.end21:
  %t167 = load ptr, ptr %h.addr.23, align 8
  %t168 = getelementptr inbounds [5 x i8], ptr @.str.242, i64 0, i64 0
  %t169 = call i32 @strcmp(ptr %t167, ptr %t168)
  %t170 = icmp eq i32 %t169, 0
  br i1 %t170, label %cond.then22.0, label %cond.end22
cond.then22.0:
  %t171 = load ptr, ptr %n.addr, align 8
  %t172 = load ptr, ptr %scope.addr, align 8
  %t173 = call ptr @emit-aref(ptr %t171, ptr %t172)
  ret ptr %t173
cond.end22:
  %t174 = load ptr, ptr %h.addr.23, align 8
  %t175 = getelementptr inbounds [6 x i8], ptr @.str.243, i64 0, i64 0
  %t176 = call i32 @strcmp(ptr %t174, ptr %t175)
  %t177 = icmp eq i32 %t176, 0
  br i1 %t177, label %cond.then23.0, label %cond.end23
cond.then23.0:
  %t178 = load ptr, ptr %n.addr, align 8
  %t179 = load ptr, ptr %scope.addr, align 8
  %t180 = call ptr @emit-aset(ptr %t178, ptr %t179)
  ret ptr %t180
cond.end23:
  %t182 = load ptr, ptr %h.addr.23, align 8
  %t183 = call ptr @lookup-binop(ptr %t182)
  store ptr %t183, ptr %op.addr.181, align 8
  %t184 = load ptr, ptr %op.addr.181, align 8
  %t185 = icmp ne ptr %t184, null
  br i1 %t185, label %cond.then24.0, label %cond.end24
cond.then24.0:
  %t186 = load ptr, ptr %n.addr, align 8
  %t187 = load ptr, ptr %scope.addr, align 8
  %t188 = load ptr, ptr %op.addr.181, align 8
  %t189 = call ptr @emit-binop(ptr %t186, ptr %t187, ptr %t188)
  ret ptr %t189
cond.end24:
  %t191 = load ptr, ptr %scope.addr, align 8
  %t192 = load ptr, ptr %h.addr.23, align 8
  %t193 = call ptr @scope-lookup(ptr %t191, ptr %t192)
  store ptr %t193, ptr %sym.addr.190, align 8
  %t194 = load ptr, ptr %sym.addr.190, align 8
  %t195 = icmp eq ptr %t194, null
  br i1 %t195, label %cond.then25.0, label %cond.end25
cond.then25.0:
  %t196 = load ptr, ptr %head.addr.10, align 8
  %t197 = getelementptr inbounds %Node, ptr %t196, i32 0, i32 1
  %t198 = load i32, ptr %t197, align 4
  %t199 = getelementptr inbounds [12 x i8], ptr @.str.244, i64 0, i64 0
  %t200 = load ptr, ptr %h.addr.23, align 8
  %t201 = call ptr @fmt-s(ptr %t199, ptr %t200)
  call void @die-at(i32 %t198, ptr %t201)
  br label %cond.end25
cond.end25:
  %t202 = load ptr, ptr %n.addr, align 8
  %t203 = load ptr, ptr %scope.addr, align 8
  %t204 = load ptr, ptr %sym.addr.190, align 8
  %t205 = call ptr @emit-call(ptr %t202, ptr %t203, ptr %t204)
  ret ptr %t205
}

define void @emit-defvar(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %or.val1 = alloca i1, align 1
  %name-node.addr.15 = alloca ptr, align 8
  %name.addr.28 = alloca ptr, align 8
  %type-name.addr.29 = alloca ptr, align 8
  %ty.addr.41 = alloca ptr, align 8
  %ir-name.addr.47 = alloca ptr, align 8
  %align.addr.51 = alloca i32, align 4
  %init.addr.58 = alloca ptr, align 8
  %zero.addr.81 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t4, 2
  store i1 %t5, ptr %or.val1, align 1
  br i1 %t5, label %or.end1, label %or.rhs1
or.rhs1:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 5
  %t8 = load i32, ptr %t7, align 4
  %t9 = icmp sgt i32 %t8, 3
  store i1 %t9, ptr %or.val1, align 1
  br label %or.end1
or.end1:
  %t10 = load i1, ptr %or.val1, align 1
  br i1 %t10, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 1
  %t13 = load i32, ptr %t12, align 4
  %t14 = getelementptr inbounds [39 x i8], ptr @.str.245, i64 0, i64 0
  call void @die-at(i32 %t13, ptr %t14)
  br label %cond.end0
cond.end0:
  %t16 = load ptr, ptr %cc.addr.0, align 8
  %t17 = getelementptr inbounds %Node, ptr %t16, i32 0, i32 4
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call ptr @node-at(ptr %t18, i32 1)
  store ptr %t19, ptr %name-node.addr.15, align 8
  %t20 = load ptr, ptr %name-node.addr.15, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 0
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t22, 2
  br i1 %t23, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t24 = load ptr, ptr %name-node.addr.15, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 1
  %t26 = load i32, ptr %t25, align 4
  %t27 = getelementptr inbounds [28 x i8], ptr @.str.246, i64 0, i64 0
  call void @die-at(i32 %t26, ptr %t27)
  br label %cond.end2
cond.end2:
  store ptr null, ptr %name.addr.28, align 8
  store ptr null, ptr %type-name.addr.29, align 8
  %t30 = load ptr, ptr %name-node.addr.15, align 8
  %t31 = getelementptr inbounds %Node, ptr %t30, i32 0, i32 3
  %t32 = load ptr, ptr %t31, align 8
  call void @split-typed(ptr %t32, ptr %name.addr.28, ptr %type-name.addr.29)
  %t33 = load ptr, ptr %type-name.addr.29, align 8
  %t34 = icmp eq ptr %t33, null
  br i1 %t34, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t35 = load ptr, ptr %name-node.addr.15, align 8
  %t36 = getelementptr inbounds %Node, ptr %t35, i32 0, i32 1
  %t37 = load i32, ptr %t36, align 4
  %t38 = getelementptr inbounds [30 x i8], ptr @.str.247, i64 0, i64 0
  %t39 = load ptr, ptr %name.addr.28, align 8
  %t40 = call ptr @fmt-s(ptr %t38, ptr %t39)
  call void @die-at(i32 %t37, ptr %t40)
  br label %cond.end3
cond.end3:
  %t42 = load ptr, ptr %type-name.addr.29, align 8
  %t43 = load ptr, ptr %name-node.addr.15, align 8
  %t44 = getelementptr inbounds %Node, ptr %t43, i32 0, i32 1
  %t45 = load i32, ptr %t44, align 4
  %t46 = call ptr @parse-type-name(ptr %t42, i32 %t45)
  store ptr %t46, ptr %ty.addr.41, align 8
  %t48 = getelementptr inbounds [4 x i8], ptr @.str.248, i64 0, i64 0
  %t49 = load ptr, ptr %name.addr.28, align 8
  %t50 = call ptr @fmt-s(ptr %t48, ptr %t49)
  store ptr %t50, ptr %ir-name.addr.47, align 8
  %t52 = load ptr, ptr %ty.addr.41, align 8
  %t53 = call i32 @type-size(ptr %t52)
  store i32 %t53, ptr %align.addr.51, align 4
  %t54 = load ptr, ptr %cc.addr.0, align 8
  %t55 = getelementptr inbounds %Node, ptr %t54, i32 0, i32 5
  %t56 = load i32, ptr %t55, align 4
  %t57 = icmp eq i32 %t56, 3
  br i1 %t57, label %cond.then4.0, label %cond.test4.1
cond.then4.0:
  %t59 = load ptr, ptr %cc.addr.0, align 8
  %t60 = getelementptr inbounds %Node, ptr %t59, i32 0, i32 4
  %t61 = load ptr, ptr %t60, align 8
  %t62 = call ptr @node-at(ptr %t61, i32 2)
  store ptr %t62, ptr %init.addr.58, align 8
  %t63 = load ptr, ptr %init.addr.58, align 8
  %t64 = getelementptr inbounds %Node, ptr %t63, i32 0, i32 0
  %t65 = load i32, ptr %t64, align 4
  %t66 = icmp ne i32 %t65, 0
  br i1 %t66, label %cond.then5.0, label %cond.end5
cond.then5.0:
  %t67 = load ptr, ptr %init.addr.58, align 8
  %t68 = getelementptr inbounds %Node, ptr %t67, i32 0, i32 1
  %t69 = load i32, ptr %t68, align 4
  %t70 = getelementptr inbounds [37 x i8], ptr @.str.249, i64 0, i64 0
  call void @die-at(i32 %t69, ptr %t70)
  br label %cond.end5
cond.end5:
  %t71 = load ptr, ptr @g-out, align 8
  %t72 = getelementptr inbounds [31 x i8], ptr @.str.250, i64 0, i64 0
  %t73 = load ptr, ptr %ir-name.addr.47, align 8
  %t74 = load ptr, ptr %ty.addr.41, align 8
  %t75 = call ptr @type-to-ir(ptr %t74)
  %t76 = load ptr, ptr %init.addr.58, align 8
  %t77 = getelementptr inbounds %Node, ptr %t76, i32 0, i32 2
  %t78 = load i64, ptr %t77, align 8
  %t79 = load i32, ptr %align.addr.51, align 4
  %t80 = call i32 (ptr, ptr, ...) @fprintf(ptr %t71, ptr %t72, ptr %t73, ptr %t75, i64 %t78, i32 %t79)
  br label %cond.end4
cond.test4.1:
  br i1 1, label %cond.then4.1, label %cond.end4
cond.then4.1:
  %t82 = getelementptr inbounds [2 x i8], ptr @.str.251, i64 0, i64 0
  store ptr %t82, ptr %zero.addr.81, align 8
  %t83 = load ptr, ptr %ty.addr.41, align 8
  %t84 = getelementptr inbounds %Type, ptr %t83, i32 0, i32 0
  %t85 = load i32, ptr %t84, align 4
  %t86 = icmp eq i32 %t85, 6
  br i1 %t86, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t87 = getelementptr inbounds [5 x i8], ptr @.str.252, i64 0, i64 0
  store ptr %t87, ptr %zero.addr.81, align 8
  br label %cond.end6
cond.end6:
  %t88 = load ptr, ptr @g-out, align 8
  %t89 = getelementptr inbounds [30 x i8], ptr @.str.253, i64 0, i64 0
  %t90 = load ptr, ptr %ir-name.addr.47, align 8
  %t91 = load ptr, ptr %ty.addr.41, align 8
  %t92 = call ptr @type-to-ir(ptr %t91)
  %t93 = load ptr, ptr %zero.addr.81, align 8
  %t94 = load i32, ptr %align.addr.51, align 4
  %t95 = call i32 (ptr, ptr, ...) @fprintf(ptr %t88, ptr %t89, ptr %t90, ptr %t92, ptr %t93, i32 %t94)
  br label %cond.end4
cond.end4:
  %t96 = load ptr, ptr @g-globals, align 8
  %t97 = load ptr, ptr %name.addr.28, align 8
  %t98 = load ptr, ptr %ty.addr.41, align 8
  %t99 = load ptr, ptr %ir-name.addr.47, align 8
  %t100 = call ptr @scope-define(ptr %t96, ptr %t97, ptr %t98, ptr %t99, i32 1)
  ret void
}

define void @emit-defconst(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %name.addr.10 = alloca ptr, align 8
  %val.addr.15 = alloca ptr, align 8
  %sym.addr.36 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 3
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [33 x i8], ptr @.str.254, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %name.addr.10, align 8
  %t16 = load ptr, ptr %cc.addr.0, align 8
  %t17 = getelementptr inbounds %Node, ptr %t16, i32 0, i32 4
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call ptr @node-at(ptr %t18, i32 2)
  store ptr %t19, ptr %val.addr.15, align 8
  %t20 = load ptr, ptr %name.addr.10, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 0
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t22, 2
  br i1 %t23, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t24 = load ptr, ptr %name.addr.10, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 1
  %t26 = load i32, ptr %t25, align 4
  %t27 = getelementptr inbounds [30 x i8], ptr @.str.255, i64 0, i64 0
  call void @die-at(i32 %t26, ptr %t27)
  br label %cond.end1
cond.end1:
  %t28 = load ptr, ptr %val.addr.15, align 8
  %t29 = getelementptr inbounds %Node, ptr %t28, i32 0, i32 0
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp ne i32 %t30, 0
  br i1 %t31, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t32 = load ptr, ptr %val.addr.15, align 8
  %t33 = getelementptr inbounds %Node, ptr %t32, i32 0, i32 1
  %t34 = load i32, ptr %t33, align 4
  %t35 = getelementptr inbounds [40 x i8], ptr @.str.256, i64 0, i64 0
  call void @die-at(i32 %t34, ptr %t35)
  br label %cond.end2
cond.end2:
  %t37 = load ptr, ptr @g-globals, align 8
  %t38 = load ptr, ptr %name.addr.10, align 8
  %t39 = getelementptr inbounds %Node, ptr %t38, i32 0, i32 3
  %t40 = load ptr, ptr %t39, align 8
  %t41 = load ptr, ptr @ty-i32, align 8
  %t42 = call ptr @scope-define(ptr %t37, ptr %t40, ptr %t41, ptr null, i32 0)
  store ptr %t42, ptr %sym.addr.36, align 8
  %t43 = load ptr, ptr %sym.addr.36, align 8
  %t44 = getelementptr inbounds %Sym, ptr %t43, i32 0, i32 4
  store i32 1, ptr %t44, align 4
  %t45 = load ptr, ptr %sym.addr.36, align 8
  %t46 = getelementptr inbounds [4 x i8], ptr @.str.257, i64 0, i64 0
  %t47 = load ptr, ptr %val.addr.15, align 8
  %t48 = getelementptr inbounds %Node, ptr %t47, i32 0, i32 2
  %t49 = load i64, ptr %t48, align 8
  %t50 = call ptr @fmt-i64(ptr %t46, i64 %t49)
  %t51 = getelementptr inbounds %Sym, ptr %t45, i32 0, i32 5
  store ptr %t50, ptr %t51, align 8
  ret void
}

define void @emit-defenum(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %i.addr.10 = alloca i32, align 4
  %name.addr.16 = alloca ptr, align 8
  %sym.addr.30 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [22 x i8], ptr @.str.258, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  store i32 2, ptr %i.addr.10, align 4
  br label %while.cond1
while.cond1:
  %t11 = load i32, ptr %i.addr.10, align 4
  %t12 = load ptr, ptr %cc.addr.0, align 8
  %t13 = getelementptr inbounds %Node, ptr %t12, i32 0, i32 5
  %t14 = load i32, ptr %t13, align 4
  %t15 = icmp slt i32 %t11, %t14
  br i1 %t15, label %while.body1, label %while.end1
while.body1:
  %t17 = load ptr, ptr %cc.addr.0, align 8
  %t18 = getelementptr inbounds %Node, ptr %t17, i32 0, i32 4
  %t19 = load ptr, ptr %t18, align 8
  %t20 = load i32, ptr %i.addr.10, align 4
  %t21 = call ptr @node-at(ptr %t19, i32 %t20)
  store ptr %t21, ptr %name.addr.16, align 8
  %t22 = load ptr, ptr %name.addr.16, align 8
  %t23 = getelementptr inbounds %Node, ptr %t22, i32 0, i32 0
  %t24 = load i32, ptr %t23, align 4
  %t25 = icmp ne i32 %t24, 2
  br i1 %t25, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t26 = load ptr, ptr %name.addr.16, align 8
  %t27 = getelementptr inbounds %Node, ptr %t26, i32 0, i32 1
  %t28 = load i32, ptr %t27, align 4
  %t29 = getelementptr inbounds [30 x i8], ptr @.str.259, i64 0, i64 0
  call void @die-at(i32 %t28, ptr %t29)
  br label %cond.end2
cond.end2:
  %t31 = load ptr, ptr @g-globals, align 8
  %t32 = load ptr, ptr %name.addr.16, align 8
  %t33 = getelementptr inbounds %Node, ptr %t32, i32 0, i32 3
  %t34 = load ptr, ptr %t33, align 8
  %t35 = load ptr, ptr @ty-i32, align 8
  %t36 = call ptr @scope-define(ptr %t31, ptr %t34, ptr %t35, ptr null, i32 0)
  store ptr %t36, ptr %sym.addr.30, align 8
  %t37 = load ptr, ptr %sym.addr.30, align 8
  %t38 = getelementptr inbounds %Sym, ptr %t37, i32 0, i32 4
  store i32 1, ptr %t38, align 4
  %t39 = load ptr, ptr %sym.addr.30, align 8
  %t40 = getelementptr inbounds [3 x i8], ptr @.str.260, i64 0, i64 0
  %t41 = load i32, ptr %i.addr.10, align 4
  %t42 = sub nsw i32 %t41, 2
  %t43 = call ptr @fmt-i32(ptr %t40, i32 %t42)
  %t44 = getelementptr inbounds %Sym, ptr %t39, i32 0, i32 5
  store ptr %t43, ptr %t44, align 8
  %t45 = load i32, ptr %i.addr.10, align 4
  %t46 = add nsw i32 %t45, 1
  store i32 %t46, ptr %i.addr.10, align 4
  br label %while.cond1
while.end1:
  ret void
}

define void @emit-defstruct(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %name-node.addr.10 = alloca ptr, align 8
  %sd.addr.23 = alloca ptr, align 8
  %nfields.addr.28 = alloca i32, align 4
  %i.addr.50 = alloca i32, align 4
  %field.addr.54 = alloca ptr, align 8
  %fname.addr.69 = alloca ptr, align 8
  %ftype-name.addr.70 = alloca ptr, align 8
  %i.addr.108 = alloca i32, align 4
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t4, 2
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [24 x i8], ptr @.str.261, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %name-node.addr.10, align 8
  %t15 = load ptr, ptr %name-node.addr.10, align 8
  %t16 = getelementptr inbounds %Node, ptr %t15, i32 0, i32 0
  %t17 = load i32, ptr %t16, align 4
  %t18 = icmp ne i32 %t17, 2
  br i1 %t18, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t19 = load ptr, ptr %name-node.addr.10, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 1
  %t21 = load i32, ptr %t20, align 4
  %t22 = getelementptr inbounds [31 x i8], ptr @.str.262, i64 0, i64 0
  call void @die-at(i32 %t21, ptr %t22)
  br label %cond.end1
cond.end1:
  %t24 = load ptr, ptr %name-node.addr.10, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 3
  %t26 = load ptr, ptr %t25, align 8
  %t27 = call ptr @register-struct(ptr %t26)
  store ptr %t27, ptr %sd.addr.23, align 8
  %t29 = load ptr, ptr %cc.addr.0, align 8
  %t30 = getelementptr inbounds %Node, ptr %t29, i32 0, i32 5
  %t31 = load i32, ptr %t30, align 4
  %t32 = sub nsw i32 %t31, 2
  store i32 %t32, ptr %nfields.addr.28, align 4
  %t33 = load ptr, ptr %sd.addr.23, align 8
  %t34 = load i32, ptr %nfields.addr.28, align 4
  %t35 = call i64 @i64(i32 %t34)
  %t36 = call i64 @i64(i32 8)
  %t37 = mul nsw i64 %t35, %t36
  %t38 = call ptr @arena-alloc(i64 %t37)
  %t39 = getelementptr inbounds %StructDef, ptr %t33, i32 0, i32 1
  store ptr %t38, ptr %t39, align 8
  %t40 = load ptr, ptr %sd.addr.23, align 8
  %t41 = load i32, ptr %nfields.addr.28, align 4
  %t42 = call i64 @i64(i32 %t41)
  %t43 = call i64 @i64(i32 8)
  %t44 = mul nsw i64 %t42, %t43
  %t45 = call ptr @arena-alloc(i64 %t44)
  %t46 = getelementptr inbounds %StructDef, ptr %t40, i32 0, i32 2
  store ptr %t45, ptr %t46, align 8
  %t47 = load ptr, ptr %sd.addr.23, align 8
  %t48 = load i32, ptr %nfields.addr.28, align 4
  %t49 = getelementptr inbounds %StructDef, ptr %t47, i32 0, i32 3
  store i32 %t48, ptr %t49, align 4
  store i32 0, ptr %i.addr.50, align 4
  br label %while.cond2
while.cond2:
  %t51 = load i32, ptr %i.addr.50, align 4
  %t52 = load i32, ptr %nfields.addr.28, align 4
  %t53 = icmp slt i32 %t51, %t52
  br i1 %t53, label %while.body2, label %while.end2
while.body2:
  %t55 = load ptr, ptr %cc.addr.0, align 8
  %t56 = getelementptr inbounds %Node, ptr %t55, i32 0, i32 4
  %t57 = load ptr, ptr %t56, align 8
  %t58 = load i32, ptr %i.addr.50, align 4
  %t59 = add nsw i32 %t58, 2
  %t60 = call ptr @node-at(ptr %t57, i32 %t59)
  store ptr %t60, ptr %field.addr.54, align 8
  %t61 = load ptr, ptr %field.addr.54, align 8
  %t62 = getelementptr inbounds %Node, ptr %t61, i32 0, i32 0
  %t63 = load i32, ptr %t62, align 4
  %t64 = icmp ne i32 %t63, 2
  br i1 %t64, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t65 = load ptr, ptr %field.addr.54, align 8
  %t66 = getelementptr inbounds %Node, ptr %t65, i32 0, i32 1
  %t67 = load i32, ptr %t66, align 4
  %t68 = getelementptr inbounds [38 x i8], ptr @.str.263, i64 0, i64 0
  call void @die-at(i32 %t67, ptr %t68)
  br label %cond.end3
cond.end3:
  store ptr null, ptr %fname.addr.69, align 8
  store ptr null, ptr %ftype-name.addr.70, align 8
  %t71 = load ptr, ptr %field.addr.54, align 8
  %t72 = getelementptr inbounds %Node, ptr %t71, i32 0, i32 3
  %t73 = load ptr, ptr %t72, align 8
  call void @split-typed(ptr %t73, ptr %fname.addr.69, ptr %ftype-name.addr.70)
  %t74 = load ptr, ptr %ftype-name.addr.70, align 8
  %t75 = icmp eq ptr %t74, null
  br i1 %t75, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t76 = load ptr, ptr %field.addr.54, align 8
  %t77 = getelementptr inbounds %Node, ptr %t76, i32 0, i32 1
  %t78 = load i32, ptr %t77, align 4
  %t79 = getelementptr inbounds [36 x i8], ptr @.str.264, i64 0, i64 0
  %t80 = load ptr, ptr %fname.addr.69, align 8
  %t81 = call ptr @fmt-s(ptr %t79, ptr %t80)
  call void @die-at(i32 %t78, ptr %t81)
  br label %cond.end4
cond.end4:
  %t82 = load ptr, ptr %sd.addr.23, align 8
  %t83 = getelementptr inbounds %StructDef, ptr %t82, i32 0, i32 1
  %t84 = load ptr, ptr %t83, align 8
  %t85 = load i32, ptr %i.addr.50, align 4
  %t86 = sext i32 %t85 to i64
  %t87 = load ptr, ptr %fname.addr.69, align 8
  %t88 = getelementptr inbounds ptr, ptr %t84, i64 %t86
  store ptr %t87, ptr %t88, align 8
  %t89 = load ptr, ptr %sd.addr.23, align 8
  %t90 = getelementptr inbounds %StructDef, ptr %t89, i32 0, i32 2
  %t91 = load ptr, ptr %t90, align 8
  %t92 = load i32, ptr %i.addr.50, align 4
  %t93 = sext i32 %t92 to i64
  %t94 = load ptr, ptr %ftype-name.addr.70, align 8
  %t95 = load ptr, ptr %field.addr.54, align 8
  %t96 = getelementptr inbounds %Node, ptr %t95, i32 0, i32 1
  %t97 = load i32, ptr %t96, align 4
  %t98 = call ptr @parse-type-name(ptr %t94, i32 %t97)
  %t99 = getelementptr inbounds ptr, ptr %t91, i64 %t93
  store ptr %t98, ptr %t99, align 8
  %t100 = load i32, ptr %i.addr.50, align 4
  %t101 = add nsw i32 %t100, 1
  store i32 %t101, ptr %i.addr.50, align 4
  br label %while.cond2
while.end2:
  %t102 = load ptr, ptr @g-out, align 8
  %t103 = getelementptr inbounds [15 x i8], ptr @.str.265, i64 0, i64 0
  %t104 = load ptr, ptr %name-node.addr.10, align 8
  %t105 = getelementptr inbounds %Node, ptr %t104, i32 0, i32 3
  %t106 = load ptr, ptr %t105, align 8
  %t107 = call i32 (ptr, ptr, ...) @fprintf(ptr %t102, ptr %t103, ptr %t106)
  store i32 0, ptr %i.addr.108, align 4
  br label %while.cond5
while.cond5:
  %t109 = load i32, ptr %i.addr.108, align 4
  %t110 = load i32, ptr %nfields.addr.28, align 4
  %t111 = icmp slt i32 %t109, %t110
  br i1 %t111, label %while.body5, label %while.end5
while.body5:
  %t112 = load i32, ptr %i.addr.108, align 4
  %t113 = icmp ne i32 %t112, 0
  br i1 %t113, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t114 = load ptr, ptr @g-out, align 8
  %t115 = getelementptr inbounds [3 x i8], ptr @.str.266, i64 0, i64 0
  %t116 = call i32 (ptr, ptr, ...) @fprintf(ptr %t114, ptr %t115)
  br label %cond.end6
cond.end6:
  %t117 = load ptr, ptr @g-out, align 8
  %t118 = getelementptr inbounds [3 x i8], ptr @.str.267, i64 0, i64 0
  %t119 = load ptr, ptr %sd.addr.23, align 8
  %t120 = getelementptr inbounds %StructDef, ptr %t119, i32 0, i32 2
  %t121 = load ptr, ptr %t120, align 8
  %t122 = load i32, ptr %i.addr.108, align 4
  %t123 = sext i32 %t122 to i64
  %t124 = getelementptr inbounds ptr, ptr %t121, i64 %t123
  %t125 = load ptr, ptr %t124, align 8
  %t126 = call ptr @type-to-ir(ptr %t125)
  %t127 = call i32 (ptr, ptr, ...) @fprintf(ptr %t117, ptr %t118, ptr %t126)
  %t128 = load i32, ptr %i.addr.108, align 4
  %t129 = add nsw i32 %t128, 1
  store i32 %t129, ptr %i.addr.108, align 4
  br label %while.cond5
while.end5:
  %t130 = load ptr, ptr @g-out, align 8
  %t131 = getelementptr inbounds [5 x i8], ptr @.str.268, i64 0, i64 0
  %t132 = call i32 (ptr, ptr, ...) @fprintf(ptr %t130, ptr %t131)
  ret void
}

define void @emit-extern(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %or.val1 = alloca i1, align 1
  %name.addr.18 = alloca ptr, align 8
  %type-name.addr.19 = alloca ptr, align 8
  %ty.addr.37 = alloca ptr, align 8
  %ir-name.addr.46 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  store i1 %t5, ptr %or.val1, align 1
  br i1 %t5, label %or.end1, label %or.rhs1
or.rhs1:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 4
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr @node-at(ptr %t8, i32 1)
  %t10 = getelementptr inbounds %Node, ptr %t9, i32 0, i32 0
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 2
  store i1 %t12, ptr %or.val1, align 1
  br label %or.end1
or.end1:
  %t13 = load i1, ptr %or.val1, align 1
  br i1 %t13, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t14 = load ptr, ptr %cc.addr.0, align 8
  %t15 = getelementptr inbounds %Node, ptr %t14, i32 0, i32 1
  %t16 = load i32, ptr %t15, align 4
  %t17 = getelementptr inbounds [26 x i8], ptr @.str.269, i64 0, i64 0
  call void @die-at(i32 %t16, ptr %t17)
  br label %cond.end0
cond.end0:
  store ptr null, ptr %name.addr.18, align 8
  store ptr null, ptr %type-name.addr.19, align 8
  %t20 = load ptr, ptr %cc.addr.0, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 4
  %t22 = load ptr, ptr %t21, align 8
  %t23 = call ptr @node-at(ptr %t22, i32 1)
  %t24 = getelementptr inbounds %Node, ptr %t23, i32 0, i32 3
  %t25 = load ptr, ptr %t24, align 8
  call void @split-typed(ptr %t25, ptr %name.addr.18, ptr %type-name.addr.19)
  %t26 = load ptr, ptr %type-name.addr.19, align 8
  %t27 = icmp eq ptr %t26, null
  br i1 %t27, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t28 = load ptr, ptr %cc.addr.0, align 8
  %t29 = getelementptr inbounds %Node, ptr %t28, i32 0, i32 4
  %t30 = load ptr, ptr %t29, align 8
  %t31 = call ptr @node-at(ptr %t30, i32 1)
  %t32 = getelementptr inbounds %Node, ptr %t31, i32 0, i32 1
  %t33 = load i32, ptr %t32, align 4
  %t34 = getelementptr inbounds [30 x i8], ptr @.str.270, i64 0, i64 0
  %t35 = load ptr, ptr %name.addr.18, align 8
  %t36 = call ptr @fmt-s(ptr %t34, ptr %t35)
  call void @die-at(i32 %t33, ptr %t36)
  br label %cond.end2
cond.end2:
  %t38 = load ptr, ptr %type-name.addr.19, align 8
  %t39 = load ptr, ptr %cc.addr.0, align 8
  %t40 = getelementptr inbounds %Node, ptr %t39, i32 0, i32 4
  %t41 = load ptr, ptr %t40, align 8
  %t42 = call ptr @node-at(ptr %t41, i32 1)
  %t43 = getelementptr inbounds %Node, ptr %t42, i32 0, i32 1
  %t44 = load i32, ptr %t43, align 4
  %t45 = call ptr @parse-type-name(ptr %t38, i32 %t44)
  store ptr %t45, ptr %ty.addr.37, align 8
  %t47 = getelementptr inbounds [4 x i8], ptr @.str.271, i64 0, i64 0
  %t48 = load ptr, ptr %name.addr.18, align 8
  %t49 = call ptr @fmt-s(ptr %t47, ptr %t48)
  store ptr %t49, ptr %ir-name.addr.46, align 8
  %t50 = load ptr, ptr @g-out, align 8
  %t51 = getelementptr inbounds [26 x i8], ptr @.str.272, i64 0, i64 0
  %t52 = load ptr, ptr %ir-name.addr.46, align 8
  %t53 = load ptr, ptr %ty.addr.37, align 8
  %t54 = call ptr @type-to-ir(ptr %t53)
  %t55 = call i32 (ptr, ptr, ...) @fprintf(ptr %t50, ptr %t51, ptr %t52, ptr %t54)
  %t56 = load ptr, ptr @g-globals, align 8
  %t57 = load ptr, ptr %name.addr.18, align 8
  %t58 = load ptr, ptr %ty.addr.37, align 8
  %t59 = load ptr, ptr %ir-name.addr.46, align 8
  %t60 = call ptr @scope-define(ptr %t56, ptr %t57, ptr %t58, ptr %t59, i32 1)
  ret void
}

define void @add-libc(ptr %module.arg, ptr %name.arg, i32 %ret.arg, i32 %p0.arg, i32 %p1.arg, i32 %p2.arg, i32 %p3.arg, i32 %np.arg, i32 %va.arg) {
entry:
  %module.addr = alloca ptr, align 8
  store ptr %module.arg, ptr %module.addr, align 8
  %name.addr = alloca ptr, align 8
  store ptr %name.arg, ptr %name.addr, align 8
  %ret.addr = alloca i32, align 4
  store i32 %ret.arg, ptr %ret.addr, align 4
  %p0.addr = alloca i32, align 4
  store i32 %p0.arg, ptr %p0.addr, align 4
  %p1.addr = alloca i32, align 4
  store i32 %p1.arg, ptr %p1.addr, align 4
  %p2.addr = alloca i32, align 4
  store i32 %p2.arg, ptr %p2.addr, align 4
  %p3.addr = alloca i32, align 4
  store i32 %p3.arg, ptr %p3.addr, align 4
  %np.addr = alloca i32, align 4
  store i32 %np.arg, ptr %np.addr, align 4
  %va.addr = alloca i32, align 4
  store i32 %va.arg, ptr %va.addr, align 4
  %d.addr.0 = alloca ptr, align 8
  %t1 = load ptr, ptr @g-libc, align 8
  %t2 = load i32, ptr @g-num-libc, align 4
  %t3 = sext i32 %t2 to i64
  %t4 = getelementptr inbounds %LibcDecl, ptr %t1, i64 %t3
  store ptr %t4, ptr %d.addr.0, align 8
  %t5 = load ptr, ptr %d.addr.0, align 8
  %t6 = load ptr, ptr %module.addr, align 8
  %t7 = getelementptr inbounds %LibcDecl, ptr %t5, i32 0, i32 0
  store ptr %t6, ptr %t7, align 8
  %t8 = load ptr, ptr %d.addr.0, align 8
  %t9 = load ptr, ptr %name.addr, align 8
  %t10 = getelementptr inbounds %LibcDecl, ptr %t8, i32 0, i32 1
  store ptr %t9, ptr %t10, align 8
  %t11 = load ptr, ptr %d.addr.0, align 8
  %t12 = load i32, ptr %ret.addr, align 4
  %t13 = getelementptr inbounds %LibcDecl, ptr %t11, i32 0, i32 2
  store i32 %t12, ptr %t13, align 4
  %t14 = load ptr, ptr %d.addr.0, align 8
  %t15 = load i32, ptr %p0.addr, align 4
  %t16 = getelementptr inbounds %LibcDecl, ptr %t14, i32 0, i32 3
  store i32 %t15, ptr %t16, align 4
  %t17 = load ptr, ptr %d.addr.0, align 8
  %t18 = load i32, ptr %p1.addr, align 4
  %t19 = getelementptr inbounds %LibcDecl, ptr %t17, i32 0, i32 4
  store i32 %t18, ptr %t19, align 4
  %t20 = load ptr, ptr %d.addr.0, align 8
  %t21 = load i32, ptr %p2.addr, align 4
  %t22 = getelementptr inbounds %LibcDecl, ptr %t20, i32 0, i32 5
  store i32 %t21, ptr %t22, align 4
  %t23 = load ptr, ptr %d.addr.0, align 8
  %t24 = load i32, ptr %p3.addr, align 4
  %t25 = getelementptr inbounds %LibcDecl, ptr %t23, i32 0, i32 6
  store i32 %t24, ptr %t25, align 4
  %t26 = load ptr, ptr %d.addr.0, align 8
  %t27 = load i32, ptr %np.addr, align 4
  %t28 = getelementptr inbounds %LibcDecl, ptr %t26, i32 0, i32 7
  store i32 %t27, ptr %t28, align 4
  %t29 = load ptr, ptr %d.addr.0, align 8
  %t30 = load i32, ptr %va.addr, align 4
  %t31 = getelementptr inbounds %LibcDecl, ptr %t29, i32 0, i32 8
  store i32 %t30, ptr %t31, align 4
  %t32 = load i32, ptr @g-num-libc, align 4
  %t33 = add nsw i32 %t32, 1
  store i32 %t33, ptr @g-num-libc, align 4
  ret void
}

define ptr @kind-to-type(i32 %k.arg) {
entry:
  %k.addr = alloca i32, align 4
  store i32 %k.arg, ptr %k.addr, align 4
  %t0 = load i32, ptr %k.addr, align 4
  %t1 = icmp eq i32 %t0, 0
  br i1 %t1, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t2 = load ptr, ptr @ty-void, align 8
  ret ptr %t2
cond.end0:
  %t3 = load i32, ptr %k.addr, align 4
  %t4 = icmp eq i32 %t3, 4
  br i1 %t4, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t5 = load ptr, ptr @ty-i32, align 8
  ret ptr %t5
cond.end1:
  %t6 = load i32, ptr %k.addr, align 4
  %t7 = icmp eq i32 %t6, 5
  br i1 %t7, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t8 = load ptr, ptr @ty-i64, align 8
  ret ptr %t8
cond.end2:
  %t9 = load i32, ptr %k.addr, align 4
  %t10 = icmp eq i32 %t9, 6
  br i1 %t10, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t11 = load ptr, ptr @ty-ptr, align 8
  ret ptr %t11
cond.end3:
  %t12 = load ptr, ptr @ty-void, align 8
  ret ptr %t12
}

define i32 @libc-param-kind(ptr %d.arg, i32 %idx.arg) {
entry:
  %d.addr = alloca ptr, align 8
  store ptr %d.arg, ptr %d.addr, align 8
  %idx.addr = alloca i32, align 4
  store i32 %idx.arg, ptr %idx.addr, align 4
  %dd.addr.0 = alloca ptr, align 8
  %t1 = load ptr, ptr %d.addr, align 8
  store ptr %t1, ptr %dd.addr.0, align 8
  %t2 = load i32, ptr %idx.addr, align 4
  %t3 = icmp eq i32 %t2, 0
  br i1 %t3, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t4 = load ptr, ptr %dd.addr.0, align 8
  %t5 = getelementptr inbounds %LibcDecl, ptr %t4, i32 0, i32 3
  %t6 = load i32, ptr %t5, align 4
  ret i32 %t6
cond.end0:
  %t7 = load i32, ptr %idx.addr, align 4
  %t8 = icmp eq i32 %t7, 1
  br i1 %t8, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t9 = load ptr, ptr %dd.addr.0, align 8
  %t10 = getelementptr inbounds %LibcDecl, ptr %t9, i32 0, i32 4
  %t11 = load i32, ptr %t10, align 4
  ret i32 %t11
cond.end1:
  %t12 = load i32, ptr %idx.addr, align 4
  %t13 = icmp eq i32 %t12, 2
  br i1 %t13, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t14 = load ptr, ptr %dd.addr.0, align 8
  %t15 = getelementptr inbounds %LibcDecl, ptr %t14, i32 0, i32 5
  %t16 = load i32, ptr %t15, align 4
  ret i32 %t16
cond.end2:
  %t17 = load i32, ptr %idx.addr, align 4
  %t18 = icmp eq i32 %t17, 3
  br i1 %t18, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t19 = load ptr, ptr %dd.addr.0, align 8
  %t20 = getelementptr inbounds %LibcDecl, ptr %t19, i32 0, i32 6
  %t21 = load i32, ptr %t20, align 4
  ret i32 %t21
cond.end3:
  ret i32 0
}

define void @init-libc() {
entry:
  %t0 = sext i32 40 to i64
  %t1 = getelementptr %LibcDecl, ptr null, i32 1
  %t2 = ptrtoint ptr %t1 to i64
  %t3 = mul nsw i64 %t0, %t2
  %t4 = call ptr @arena-alloc(i64 %t3)
  store ptr %t4, ptr @g-libc, align 8
  %t5 = getelementptr inbounds [6 x i8], ptr @.str.273, i64 0, i64 0
  %t6 = getelementptr inbounds [7 x i8], ptr @.str.274, i64 0, i64 0
  call void @add-libc(ptr %t5, ptr %t6, i32 4, i32 6, i32 0, i32 0, i32 0, i32 1, i32 1)
  %t7 = getelementptr inbounds [6 x i8], ptr @.str.275, i64 0, i64 0
  %t8 = getelementptr inbounds [8 x i8], ptr @.str.276, i64 0, i64 0
  call void @add-libc(ptr %t7, ptr %t8, i32 4, i32 6, i32 6, i32 0, i32 0, i32 2, i32 1)
  %t9 = getelementptr inbounds [6 x i8], ptr @.str.277, i64 0, i64 0
  %t10 = getelementptr inbounds [9 x i8], ptr @.str.278, i64 0, i64 0
  call void @add-libc(ptr %t9, ptr %t10, i32 4, i32 6, i32 5, i32 6, i32 0, i32 3, i32 1)
  %t11 = getelementptr inbounds [6 x i8], ptr @.str.279, i64 0, i64 0
  %t12 = getelementptr inbounds [6 x i8], ptr @.str.280, i64 0, i64 0
  call void @add-libc(ptr %t11, ptr %t12, i32 4, i32 4, i32 6, i32 0, i32 0, i32 2, i32 0)
  %t13 = getelementptr inbounds [6 x i8], ptr @.str.281, i64 0, i64 0
  %t14 = getelementptr inbounds [6 x i8], ptr @.str.282, i64 0, i64 0
  call void @add-libc(ptr %t13, ptr %t14, i32 4, i32 6, i32 6, i32 0, i32 0, i32 2, i32 0)
  %t15 = getelementptr inbounds [6 x i8], ptr @.str.283, i64 0, i64 0
  %t16 = getelementptr inbounds [6 x i8], ptr @.str.284, i64 0, i64 0
  call void @add-libc(ptr %t15, ptr %t16, i32 6, i32 6, i32 6, i32 0, i32 0, i32 2, i32 0)
  %t17 = getelementptr inbounds [6 x i8], ptr @.str.285, i64 0, i64 0
  %t18 = getelementptr inbounds [7 x i8], ptr @.str.286, i64 0, i64 0
  call void @add-libc(ptr %t17, ptr %t18, i32 4, i32 6, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t19 = getelementptr inbounds [6 x i8], ptr @.str.287, i64 0, i64 0
  %t20 = getelementptr inbounds [6 x i8], ptr @.str.288, i64 0, i64 0
  call void @add-libc(ptr %t19, ptr %t20, i32 5, i32 6, i32 5, i32 5, i32 6, i32 4, i32 0)
  %t21 = getelementptr inbounds [6 x i8], ptr @.str.289, i64 0, i64 0
  %t22 = getelementptr inbounds [7 x i8], ptr @.str.290, i64 0, i64 0
  call void @add-libc(ptr %t21, ptr %t22, i32 5, i32 6, i32 5, i32 5, i32 6, i32 4, i32 0)
  %t23 = getelementptr inbounds [6 x i8], ptr @.str.291, i64 0, i64 0
  %t24 = getelementptr inbounds [6 x i8], ptr @.str.292, i64 0, i64 0
  call void @add-libc(ptr %t23, ptr %t24, i32 4, i32 6, i32 5, i32 4, i32 0, i32 3, i32 0)
  %t25 = getelementptr inbounds [6 x i8], ptr @.str.293, i64 0, i64 0
  %t26 = getelementptr inbounds [6 x i8], ptr @.str.294, i64 0, i64 0
  call void @add-libc(ptr %t25, ptr %t26, i32 5, i32 6, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t27 = getelementptr inbounds [6 x i8], ptr @.str.295, i64 0, i64 0
  %t28 = getelementptr inbounds [7 x i8], ptr @.str.296, i64 0, i64 0
  call void @add-libc(ptr %t27, ptr %t28, i32 0, i32 6, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t29 = getelementptr inbounds [6 x i8], ptr @.str.297, i64 0, i64 0
  %t30 = getelementptr inbounds [7 x i8], ptr @.str.298, i64 0, i64 0
  call void @add-libc(ptr %t29, ptr %t30, i32 0, i32 6, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t31 = getelementptr inbounds [6 x i8], ptr @.str.299, i64 0, i64 0
  %t32 = getelementptr inbounds [15 x i8], ptr @.str.300, i64 0, i64 0
  call void @add-libc(ptr %t31, ptr %t32, i32 6, i32 6, i32 6, i32 0, i32 0, i32 2, i32 0)
  %t33 = getelementptr inbounds [7 x i8], ptr @.str.301, i64 0, i64 0
  %t34 = getelementptr inbounds [7 x i8], ptr @.str.302, i64 0, i64 0
  call void @add-libc(ptr %t33, ptr %t34, i32 6, i32 5, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t35 = getelementptr inbounds [7 x i8], ptr @.str.303, i64 0, i64 0
  %t36 = getelementptr inbounds [8 x i8], ptr @.str.304, i64 0, i64 0
  call void @add-libc(ptr %t35, ptr %t36, i32 6, i32 6, i32 5, i32 0, i32 0, i32 2, i32 0)
  %t37 = getelementptr inbounds [7 x i8], ptr @.str.305, i64 0, i64 0
  %t38 = getelementptr inbounds [5 x i8], ptr @.str.306, i64 0, i64 0
  call void @add-libc(ptr %t37, ptr %t38, i32 0, i32 6, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t39 = getelementptr inbounds [7 x i8], ptr @.str.307, i64 0, i64 0
  %t40 = getelementptr inbounds [5 x i8], ptr @.str.308, i64 0, i64 0
  call void @add-libc(ptr %t39, ptr %t40, i32 0, i32 4, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t41 = getelementptr inbounds [7 x i8], ptr @.str.309, i64 0, i64 0
  %t42 = getelementptr inbounds [7 x i8], ptr @.str.310, i64 0, i64 0
  call void @add-libc(ptr %t41, ptr %t42, i32 5, i32 6, i32 6, i32 4, i32 0, i32 3, i32 0)
  %t43 = getelementptr inbounds [7 x i8], ptr @.str.311, i64 0, i64 0
  %t44 = getelementptr inbounds [7 x i8], ptr @.str.312, i64 0, i64 0
  call void @add-libc(ptr %t43, ptr %t44, i32 6, i32 6, i32 6, i32 5, i32 0, i32 3, i32 0)
  %t45 = getelementptr inbounds [7 x i8], ptr @.str.313, i64 0, i64 0
  %t46 = getelementptr inbounds [7 x i8], ptr @.str.314, i64 0, i64 0
  call void @add-libc(ptr %t45, ptr %t46, i32 6, i32 6, i32 4, i32 5, i32 0, i32 3, i32 0)
  %t47 = getelementptr inbounds [7 x i8], ptr @.str.315, i64 0, i64 0
  %t48 = getelementptr inbounds [7 x i8], ptr @.str.316, i64 0, i64 0
  call void @add-libc(ptr %t47, ptr %t48, i32 4, i32 6, i32 6, i32 5, i32 0, i32 3, i32 0)
  %t49 = getelementptr inbounds [7 x i8], ptr @.str.317, i64 0, i64 0
  %t50 = getelementptr inbounds [7 x i8], ptr @.str.318, i64 0, i64 0
  call void @add-libc(ptr %t49, ptr %t50, i32 5, i32 6, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t51 = getelementptr inbounds [7 x i8], ptr @.str.319, i64 0, i64 0
  %t52 = getelementptr inbounds [7 x i8], ptr @.str.320, i64 0, i64 0
  call void @add-libc(ptr %t51, ptr %t52, i32 4, i32 6, i32 6, i32 0, i32 0, i32 2, i32 0)
  %t53 = getelementptr inbounds [7 x i8], ptr @.str.321, i64 0, i64 0
  %t54 = getelementptr inbounds [8 x i8], ptr @.str.322, i64 0, i64 0
  call void @add-libc(ptr %t53, ptr %t54, i32 4, i32 6, i32 6, i32 5, i32 0, i32 3, i32 0)
  %t55 = getelementptr inbounds [7 x i8], ptr @.str.323, i64 0, i64 0
  %t56 = getelementptr inbounds [7 x i8], ptr @.str.324, i64 0, i64 0
  call void @add-libc(ptr %t55, ptr %t56, i32 6, i32 6, i32 4, i32 0, i32 0, i32 2, i32 0)
  %t57 = getelementptr inbounds [7 x i8], ptr @.str.325, i64 0, i64 0
  %t58 = getelementptr inbounds [8 x i8], ptr @.str.326, i64 0, i64 0
  call void @add-libc(ptr %t57, ptr %t58, i32 6, i32 6, i32 5, i32 0, i32 0, i32 2, i32 0)
  %t59 = getelementptr inbounds [6 x i8], ptr @.str.327, i64 0, i64 0
  %t60 = getelementptr inbounds [8 x i8], ptr @.str.328, i64 0, i64 0
  call void @add-libc(ptr %t59, ptr %t60, i32 4, i32 4, i32 0, i32 0, i32 0, i32 1, i32 0)
  %t61 = getelementptr inbounds [6 x i8], ptr @.str.329, i64 0, i64 0
  %t62 = getelementptr inbounds [8 x i8], ptr @.str.330, i64 0, i64 0
  call void @add-libc(ptr %t61, ptr %t62, i32 4, i32 4, i32 0, i32 0, i32 0, i32 1, i32 0)
  ret void
}

define void @emit-include(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %or.val1 = alloca i1, align 1
  %mod.addr.18 = alloca ptr, align 8
  %found.addr.25 = alloca i32, align 4
  %i.addr.26 = alloca i32, align 4
  %d.addr.30 = alloca ptr, align 8
  %ft.addr.41 = alloca ptr, align 8
  %j.addr.43 = alloca i32, align 4
  %sep.addr.134 = alloca ptr, align 8
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp ne i32 %t4, 2
  store i1 %t5, ptr %or.val1, align 1
  br i1 %t5, label %or.end1, label %or.rhs1
or.rhs1:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 4
  %t8 = load ptr, ptr %t7, align 8
  %t9 = call ptr @node-at(ptr %t8, i32 1)
  %t10 = getelementptr inbounds %Node, ptr %t9, i32 0, i32 0
  %t11 = load i32, ptr %t10, align 4
  %t12 = icmp ne i32 %t11, 2
  store i1 %t12, ptr %or.val1, align 1
  br label %or.end1
or.end1:
  %t13 = load i1, ptr %or.val1, align 1
  br i1 %t13, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t14 = load ptr, ptr %cc.addr.0, align 8
  %t15 = getelementptr inbounds %Node, ptr %t14, i32 0, i32 1
  %t16 = load i32, ptr %t15, align 4
  %t17 = getelementptr inbounds [28 x i8], ptr @.str.331, i64 0, i64 0
  call void @die-at(i32 %t16, ptr %t17)
  br label %cond.end0
cond.end0:
  %t19 = load ptr, ptr %cc.addr.0, align 8
  %t20 = getelementptr inbounds %Node, ptr %t19, i32 0, i32 4
  %t21 = load ptr, ptr %t20, align 8
  %t22 = call ptr @node-at(ptr %t21, i32 1)
  %t23 = getelementptr inbounds %Node, ptr %t22, i32 0, i32 3
  %t24 = load ptr, ptr %t23, align 8
  store ptr %t24, ptr %mod.addr.18, align 8
  store i32 0, ptr %found.addr.25, align 4
  store i32 0, ptr %i.addr.26, align 4
  br label %while.cond2
while.cond2:
  %t27 = load i32, ptr %i.addr.26, align 4
  %t28 = load i32, ptr @g-num-libc, align 4
  %t29 = icmp slt i32 %t27, %t28
  br i1 %t29, label %while.body2, label %while.end2
while.body2:
  %t31 = load ptr, ptr @g-libc, align 8
  %t32 = load i32, ptr %i.addr.26, align 4
  %t33 = sext i32 %t32 to i64
  %t34 = getelementptr inbounds %LibcDecl, ptr %t31, i64 %t33
  store ptr %t34, ptr %d.addr.30, align 8
  %t35 = load ptr, ptr %d.addr.30, align 8
  %t36 = getelementptr inbounds %LibcDecl, ptr %t35, i32 0, i32 0
  %t37 = load ptr, ptr %t36, align 8
  %t38 = load ptr, ptr %mod.addr.18, align 8
  %t39 = call i32 @strcmp(ptr %t37, ptr %t38)
  %t40 = icmp eq i32 %t39, 0
  br i1 %t40, label %cond.then3.0, label %cond.end3
cond.then3.0:
  store i32 1, ptr %found.addr.25, align 4
  %t42 = call ptr @make-type(i32 7)
  store ptr %t42, ptr %ft.addr.41, align 8
  store i32 0, ptr %j.addr.43, align 4
  %t44 = load ptr, ptr %ft.addr.41, align 8
  %t45 = load ptr, ptr %d.addr.30, align 8
  %t46 = getelementptr inbounds %LibcDecl, ptr %t45, i32 0, i32 2
  %t47 = load i32, ptr %t46, align 4
  %t48 = call ptr @kind-to-type(i32 %t47)
  %t49 = getelementptr inbounds %Type, ptr %t44, i32 0, i32 1
  store ptr %t48, ptr %t49, align 8
  %t50 = load ptr, ptr %ft.addr.41, align 8
  %t51 = load ptr, ptr %d.addr.30, align 8
  %t52 = getelementptr inbounds %LibcDecl, ptr %t51, i32 0, i32 7
  %t53 = load i32, ptr %t52, align 4
  %t54 = getelementptr inbounds %Type, ptr %t50, i32 0, i32 3
  store i32 %t53, ptr %t54, align 4
  %t55 = load ptr, ptr %ft.addr.41, align 8
  %t56 = load ptr, ptr %d.addr.30, align 8
  %t57 = getelementptr inbounds %LibcDecl, ptr %t56, i32 0, i32 7
  %t58 = load i32, ptr %t57, align 4
  %t59 = call i64 @i64(i32 %t58)
  %t60 = call i64 @i64(i32 8)
  %t61 = mul nsw i64 %t59, %t60
  %t62 = call ptr @arena-alloc(i64 %t61)
  %t63 = getelementptr inbounds %Type, ptr %t55, i32 0, i32 2
  store ptr %t62, ptr %t63, align 8
  br label %while.cond4
while.cond4:
  %t64 = load i32, ptr %j.addr.43, align 4
  %t65 = load ptr, ptr %d.addr.30, align 8
  %t66 = getelementptr inbounds %LibcDecl, ptr %t65, i32 0, i32 7
  %t67 = load i32, ptr %t66, align 4
  %t68 = icmp slt i32 %t64, %t67
  br i1 %t68, label %while.body4, label %while.end4
while.body4:
  %t69 = load ptr, ptr %ft.addr.41, align 8
  %t70 = getelementptr inbounds %Type, ptr %t69, i32 0, i32 2
  %t71 = load ptr, ptr %t70, align 8
  %t72 = load i32, ptr %j.addr.43, align 4
  %t73 = sext i32 %t72 to i64
  %t74 = load ptr, ptr %d.addr.30, align 8
  %t75 = load i32, ptr %j.addr.43, align 4
  %t76 = call i32 @libc-param-kind(ptr %t74, i32 %t75)
  %t77 = call ptr @kind-to-type(i32 %t76)
  %t78 = getelementptr inbounds ptr, ptr %t71, i64 %t73
  store ptr %t77, ptr %t78, align 8
  %t79 = load i32, ptr %j.addr.43, align 4
  %t80 = add nsw i32 %t79, 1
  store i32 %t80, ptr %j.addr.43, align 4
  br label %while.cond4
while.end4:
  %t81 = load ptr, ptr %ft.addr.41, align 8
  %t82 = load ptr, ptr %d.addr.30, align 8
  %t83 = getelementptr inbounds %LibcDecl, ptr %t82, i32 0, i32 8
  %t84 = load i32, ptr %t83, align 4
  %t85 = getelementptr inbounds %Type, ptr %t81, i32 0, i32 4
  store i32 %t84, ptr %t85, align 4
  %t86 = load ptr, ptr @g-globals, align 8
  %t87 = load ptr, ptr %d.addr.30, align 8
  %t88 = getelementptr inbounds %LibcDecl, ptr %t87, i32 0, i32 1
  %t89 = load ptr, ptr %t88, align 8
  %t90 = load ptr, ptr %ft.addr.41, align 8
  %t91 = getelementptr inbounds [4 x i8], ptr @.str.332, i64 0, i64 0
  %t92 = load ptr, ptr %d.addr.30, align 8
  %t93 = getelementptr inbounds %LibcDecl, ptr %t92, i32 0, i32 1
  %t94 = load ptr, ptr %t93, align 8
  %t95 = call ptr @fmt-s(ptr %t91, ptr %t94)
  %t96 = call ptr @scope-define(ptr %t86, ptr %t89, ptr %t90, ptr %t95, i32 0)
  %t97 = load ptr, ptr @g-out, align 8
  %t98 = getelementptr inbounds [16 x i8], ptr @.str.333, i64 0, i64 0
  %t99 = load ptr, ptr %ft.addr.41, align 8
  %t100 = getelementptr inbounds %Type, ptr %t99, i32 0, i32 1
  %t101 = load ptr, ptr %t100, align 8
  %t102 = call ptr @type-to-ir(ptr %t101)
  %t103 = load ptr, ptr %d.addr.30, align 8
  %t104 = getelementptr inbounds %LibcDecl, ptr %t103, i32 0, i32 1
  %t105 = load ptr, ptr %t104, align 8
  %t106 = call i32 (ptr, ptr, ...) @fprintf(ptr %t97, ptr %t98, ptr %t102, ptr %t105)
  store i32 0, ptr %j.addr.43, align 4
  br label %while.cond5
while.cond5:
  %t107 = load i32, ptr %j.addr.43, align 4
  %t108 = load ptr, ptr %d.addr.30, align 8
  %t109 = getelementptr inbounds %LibcDecl, ptr %t108, i32 0, i32 7
  %t110 = load i32, ptr %t109, align 4
  %t111 = icmp slt i32 %t107, %t110
  br i1 %t111, label %while.body5, label %while.end5
while.body5:
  %t112 = load i32, ptr %j.addr.43, align 4
  %t113 = icmp ne i32 %t112, 0
  br i1 %t113, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t114 = load ptr, ptr @g-out, align 8
  %t115 = getelementptr inbounds [3 x i8], ptr @.str.334, i64 0, i64 0
  %t116 = call i32 (ptr, ptr, ...) @fprintf(ptr %t114, ptr %t115)
  br label %cond.end6
cond.end6:
  %t117 = load ptr, ptr @g-out, align 8
  %t118 = getelementptr inbounds [3 x i8], ptr @.str.335, i64 0, i64 0
  %t119 = load ptr, ptr %ft.addr.41, align 8
  %t120 = getelementptr inbounds %Type, ptr %t119, i32 0, i32 2
  %t121 = load ptr, ptr %t120, align 8
  %t122 = load i32, ptr %j.addr.43, align 4
  %t123 = sext i32 %t122 to i64
  %t124 = getelementptr inbounds ptr, ptr %t121, i64 %t123
  %t125 = load ptr, ptr %t124, align 8
  %t126 = call ptr @type-to-ir(ptr %t125)
  %t127 = call i32 (ptr, ptr, ...) @fprintf(ptr %t117, ptr %t118, ptr %t126)
  %t128 = load i32, ptr %j.addr.43, align 4
  %t129 = add nsw i32 %t128, 1
  store i32 %t129, ptr %j.addr.43, align 4
  br label %while.cond5
while.end5:
  %t130 = load ptr, ptr %d.addr.30, align 8
  %t131 = getelementptr inbounds %LibcDecl, ptr %t130, i32 0, i32 8
  %t132 = load i32, ptr %t131, align 4
  %t133 = icmp ne i32 %t132, 0
  br i1 %t133, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t135 = getelementptr inbounds [1 x i8], ptr @.str.336, i64 0, i64 0
  store ptr %t135, ptr %sep.addr.134, align 8
  %t136 = load ptr, ptr %d.addr.30, align 8
  %t137 = getelementptr inbounds %LibcDecl, ptr %t136, i32 0, i32 7
  %t138 = load i32, ptr %t137, align 4
  %t139 = icmp ne i32 %t138, 0
  br i1 %t139, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t140 = getelementptr inbounds [3 x i8], ptr @.str.337, i64 0, i64 0
  store ptr %t140, ptr %sep.addr.134, align 8
  br label %cond.end8
cond.end8:
  %t141 = load ptr, ptr @g-out, align 8
  %t142 = getelementptr inbounds [6 x i8], ptr @.str.338, i64 0, i64 0
  %t143 = load ptr, ptr %sep.addr.134, align 8
  %t144 = call i32 (ptr, ptr, ...) @fprintf(ptr %t141, ptr %t142, ptr %t143)
  br label %cond.end7
cond.end7:
  %t145 = load ptr, ptr @g-out, align 8
  %t146 = getelementptr inbounds [3 x i8], ptr @.str.339, i64 0, i64 0
  %t147 = call i32 (ptr, ptr, ...) @fprintf(ptr %t145, ptr %t146)
  br label %cond.end3
cond.end3:
  %t148 = load i32, ptr %i.addr.26, align 4
  %t149 = add nsw i32 %t148, 1
  store i32 %t149, ptr %i.addr.26, align 4
  br label %while.cond2
while.end2:
  %t150 = load i32, ptr %found.addr.25, align 4
  %t151 = icmp ne i32 %t150, 0
  br i1 %t151, label %cond.then9.0, label %cond.end9
cond.then9.0:
  %t152 = load ptr, ptr @g-out, align 8
  %t153 = getelementptr inbounds [2 x i8], ptr @.str.340, i64 0, i64 0
  %t154 = call i32 (ptr, ptr, ...) @fprintf(ptr %t152, ptr %t153)
  br label %cond.end9
cond.end9:
  %t155 = load i32, ptr %found.addr.25, align 4
  %t156 = icmp eq i32 %t155, 0
  br i1 %t156, label %cond.then10.0, label %cond.end10
cond.then10.0:
  %t157 = load ptr, ptr %cc.addr.0, align 8
  %t158 = getelementptr inbounds %Node, ptr %t157, i32 0, i32 1
  %t159 = load i32, ptr %t158, align 4
  %t160 = getelementptr inbounds [20 x i8], ptr @.str.341, i64 0, i64 0
  %t161 = load ptr, ptr %mod.addr.18, align 8
  %t162 = call ptr @fmt-s(ptr %t160, ptr %t161)
  call void @die-at(i32 %t159, ptr %t162)
  br label %cond.end10
cond.end10:
  ret void
}

define void @emit-defn(ptr %call.arg) {
entry:
  %call.addr = alloca ptr, align 8
  store ptr %call.arg, ptr %call.addr, align 8
  %cc.addr.0 = alloca ptr, align 8
  %name-node.addr.10 = alloca ptr, align 8
  %params-node.addr.15 = alloca ptr, align 8
  %fname.addr.36 = alloca ptr, align 8
  %ret-name.addr.37 = alloca ptr, align 8
  %ret.addr.49 = alloca ptr, align 8
  %nparams.addr.55 = alloca i32, align 4
  %param-types.addr.59 = alloca ptr, align 8
  %param-names.addr.60 = alloca ptr, align 8
  %i.addr.73 = alloca i32, align 4
  %p.addr.77 = alloca ptr, align 8
  %pname.addr.83 = alloca ptr, align 8
  %ptype-name.addr.84 = alloca ptr, align 8
  %ft.addr.120 = alloca ptr, align 8
  %fn-scope.addr.140 = alloca ptr, align 8
  %i.addr.143 = alloca i32, align 4
  %pname.addr.147 = alloca ptr, align 8
  %ptype.addr.153 = alloca ptr, align 8
  %slot.addr.159 = alloca ptr, align 8
  %arg.addr.163 = alloca ptr, align 8
  %palign.addr.167 = alloca i32, align 4
  %zero.addr.215 = alloca ptr, align 8
  %and.val16 = alloca i1, align 1
  %and.val18 = alloca i1, align 1
  %t1 = load ptr, ptr %call.addr, align 8
  store ptr %t1, ptr %cc.addr.0, align 8
  %t2 = load ptr, ptr %cc.addr.0, align 8
  %t3 = getelementptr inbounds %Node, ptr %t2, i32 0, i32 5
  %t4 = load i32, ptr %t3, align 4
  %t5 = icmp slt i32 %t4, 4
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %cc.addr.0, align 8
  %t7 = getelementptr inbounds %Node, ptr %t6, i32 0, i32 1
  %t8 = load i32, ptr %t7, align 4
  %t9 = getelementptr inbounds [15 x i8], ptr @.str.342, i64 0, i64 0
  call void @die-at(i32 %t8, ptr %t9)
  br label %cond.end0
cond.end0:
  %t11 = load ptr, ptr %cc.addr.0, align 8
  %t12 = getelementptr inbounds %Node, ptr %t11, i32 0, i32 4
  %t13 = load ptr, ptr %t12, align 8
  %t14 = call ptr @node-at(ptr %t13, i32 1)
  store ptr %t14, ptr %name-node.addr.10, align 8
  %t16 = load ptr, ptr %cc.addr.0, align 8
  %t17 = getelementptr inbounds %Node, ptr %t16, i32 0, i32 4
  %t18 = load ptr, ptr %t17, align 8
  %t19 = call ptr @node-at(ptr %t18, i32 2)
  store ptr %t19, ptr %params-node.addr.15, align 8
  %t20 = load ptr, ptr %name-node.addr.10, align 8
  %t21 = getelementptr inbounds %Node, ptr %t20, i32 0, i32 0
  %t22 = load i32, ptr %t21, align 4
  %t23 = icmp ne i32 %t22, 2
  br i1 %t23, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t24 = load ptr, ptr %name-node.addr.10, align 8
  %t25 = getelementptr inbounds %Node, ptr %t24, i32 0, i32 1
  %t26 = load i32, ptr %t25, align 4
  %t27 = getelementptr inbounds [26 x i8], ptr @.str.343, i64 0, i64 0
  call void @die-at(i32 %t26, ptr %t27)
  br label %cond.end1
cond.end1:
  %t28 = load ptr, ptr %params-node.addr.15, align 8
  %t29 = getelementptr inbounds %Node, ptr %t28, i32 0, i32 0
  %t30 = load i32, ptr %t29, align 4
  %t31 = icmp ne i32 %t30, 3
  br i1 %t31, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t32 = load ptr, ptr %params-node.addr.15, align 8
  %t33 = getelementptr inbounds %Node, ptr %t32, i32 0, i32 1
  %t34 = load i32, ptr %t33, align 4
  %t35 = getelementptr inbounds [26 x i8], ptr @.str.344, i64 0, i64 0
  call void @die-at(i32 %t34, ptr %t35)
  br label %cond.end2
cond.end2:
  store ptr null, ptr %fname.addr.36, align 8
  store ptr null, ptr %ret-name.addr.37, align 8
  %t38 = load ptr, ptr %name-node.addr.10, align 8
  %t39 = getelementptr inbounds %Node, ptr %t38, i32 0, i32 3
  %t40 = load ptr, ptr %t39, align 8
  call void @split-typed(ptr %t40, ptr %fname.addr.36, ptr %ret-name.addr.37)
  %t41 = load ptr, ptr %ret-name.addr.37, align 8
  %t42 = icmp eq ptr %t41, null
  br i1 %t42, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t43 = load ptr, ptr %name-node.addr.10, align 8
  %t44 = getelementptr inbounds %Node, ptr %t43, i32 0, i32 1
  %t45 = load i32, ptr %t44, align 4
  %t46 = getelementptr inbounds [28 x i8], ptr @.str.345, i64 0, i64 0
  %t47 = load ptr, ptr %fname.addr.36, align 8
  %t48 = call ptr @fmt-s(ptr %t46, ptr %t47)
  call void @die-at(i32 %t45, ptr %t48)
  br label %cond.end3
cond.end3:
  %t50 = load ptr, ptr %ret-name.addr.37, align 8
  %t51 = load ptr, ptr %name-node.addr.10, align 8
  %t52 = getelementptr inbounds %Node, ptr %t51, i32 0, i32 1
  %t53 = load i32, ptr %t52, align 4
  %t54 = call ptr @parse-type-name(ptr %t50, i32 %t53)
  store ptr %t54, ptr %ret.addr.49, align 8
  %t56 = load ptr, ptr %params-node.addr.15, align 8
  %t57 = getelementptr inbounds %Node, ptr %t56, i32 0, i32 5
  %t58 = load i32, ptr %t57, align 4
  store i32 %t58, ptr %nparams.addr.55, align 4
  store ptr null, ptr %param-types.addr.59, align 8
  store ptr null, ptr %param-names.addr.60, align 8
  %t61 = load i32, ptr %nparams.addr.55, align 4
  %t62 = icmp sgt i32 %t61, 0
  br i1 %t62, label %cond.then4.0, label %cond.end4
cond.then4.0:
  %t63 = load i32, ptr %nparams.addr.55, align 4
  %t64 = call i64 @i64(i32 %t63)
  %t65 = call i64 @i64(i32 8)
  %t66 = mul nsw i64 %t64, %t65
  %t67 = call ptr @arena-alloc(i64 %t66)
  store ptr %t67, ptr %param-types.addr.59, align 8
  %t68 = load i32, ptr %nparams.addr.55, align 4
  %t69 = call i64 @i64(i32 %t68)
  %t70 = call i64 @i64(i32 8)
  %t71 = mul nsw i64 %t69, %t70
  %t72 = call ptr @arena-alloc(i64 %t71)
  store ptr %t72, ptr %param-names.addr.60, align 8
  br label %cond.end4
cond.end4:
  store i32 0, ptr %i.addr.73, align 4
  br label %while.cond5
while.cond5:
  %t74 = load i32, ptr %i.addr.73, align 4
  %t75 = load i32, ptr %nparams.addr.55, align 4
  %t76 = icmp slt i32 %t74, %t75
  br i1 %t76, label %while.body5, label %while.end5
while.body5:
  %t78 = load ptr, ptr %params-node.addr.15, align 8
  %t79 = getelementptr inbounds %Node, ptr %t78, i32 0, i32 4
  %t80 = load ptr, ptr %t79, align 8
  %t81 = load i32, ptr %i.addr.73, align 4
  %t82 = call ptr @node-at(ptr %t80, i32 %t81)
  store ptr %t82, ptr %p.addr.77, align 8
  store ptr null, ptr %pname.addr.83, align 8
  store ptr null, ptr %ptype-name.addr.84, align 8
  %t85 = load ptr, ptr %p.addr.77, align 8
  %t86 = getelementptr inbounds %Node, ptr %t85, i32 0, i32 0
  %t87 = load i32, ptr %t86, align 4
  %t88 = icmp ne i32 %t87, 2
  br i1 %t88, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t89 = load ptr, ptr %p.addr.77, align 8
  %t90 = getelementptr inbounds %Node, ptr %t89, i32 0, i32 1
  %t91 = load i32, ptr %t90, align 4
  %t92 = getelementptr inbounds [27 x i8], ptr @.str.346, i64 0, i64 0
  call void @die-at(i32 %t91, ptr %t92)
  br label %cond.end6
cond.end6:
  %t93 = load ptr, ptr %p.addr.77, align 8
  %t94 = getelementptr inbounds %Node, ptr %t93, i32 0, i32 3
  %t95 = load ptr, ptr %t94, align 8
  call void @split-typed(ptr %t95, ptr %pname.addr.83, ptr %ptype-name.addr.84)
  %t96 = load ptr, ptr %ptype-name.addr.84, align 8
  %t97 = icmp eq ptr %t96, null
  br i1 %t97, label %cond.then7.0, label %cond.end7
cond.then7.0:
  %t98 = load ptr, ptr %p.addr.77, align 8
  %t99 = getelementptr inbounds %Node, ptr %t98, i32 0, i32 1
  %t100 = load i32, ptr %t99, align 4
  %t101 = getelementptr inbounds [34 x i8], ptr @.str.347, i64 0, i64 0
  %t102 = load ptr, ptr %pname.addr.83, align 8
  %t103 = call ptr @fmt-s(ptr %t101, ptr %t102)
  call void @die-at(i32 %t100, ptr %t103)
  br label %cond.end7
cond.end7:
  %t104 = load ptr, ptr %param-types.addr.59, align 8
  %t105 = load i32, ptr %i.addr.73, align 4
  %t106 = sext i32 %t105 to i64
  %t107 = load ptr, ptr %ptype-name.addr.84, align 8
  %t108 = load ptr, ptr %p.addr.77, align 8
  %t109 = getelementptr inbounds %Node, ptr %t108, i32 0, i32 1
  %t110 = load i32, ptr %t109, align 4
  %t111 = call ptr @parse-type-name(ptr %t107, i32 %t110)
  %t112 = getelementptr inbounds ptr, ptr %t104, i64 %t106
  store ptr %t111, ptr %t112, align 8
  %t113 = load ptr, ptr %param-names.addr.60, align 8
  %t114 = load i32, ptr %i.addr.73, align 4
  %t115 = sext i32 %t114 to i64
  %t116 = load ptr, ptr %pname.addr.83, align 8
  %t117 = getelementptr inbounds ptr, ptr %t113, i64 %t115
  store ptr %t116, ptr %t117, align 8
  %t118 = load i32, ptr %i.addr.73, align 4
  %t119 = add nsw i32 %t118, 1
  store i32 %t119, ptr %i.addr.73, align 4
  br label %while.cond5
while.end5:
  %t121 = call ptr @make-type(i32 7)
  store ptr %t121, ptr %ft.addr.120, align 8
  %t122 = load ptr, ptr %ft.addr.120, align 8
  %t123 = load ptr, ptr %ret.addr.49, align 8
  %t124 = getelementptr inbounds %Type, ptr %t122, i32 0, i32 1
  store ptr %t123, ptr %t124, align 8
  %t125 = load ptr, ptr %ft.addr.120, align 8
  %t126 = load i32, ptr %nparams.addr.55, align 4
  %t127 = getelementptr inbounds %Type, ptr %t125, i32 0, i32 3
  store i32 %t126, ptr %t127, align 4
  %t128 = load ptr, ptr %ft.addr.120, align 8
  %t129 = load ptr, ptr %param-types.addr.59, align 8
  %t130 = getelementptr inbounds %Type, ptr %t128, i32 0, i32 2
  store ptr %t129, ptr %t130, align 8
  %t131 = load ptr, ptr %ft.addr.120, align 8
  %t132 = getelementptr inbounds %Type, ptr %t131, i32 0, i32 4
  store i32 0, ptr %t132, align 4
  %t133 = load ptr, ptr @g-globals, align 8
  %t134 = load ptr, ptr %fname.addr.36, align 8
  %t135 = load ptr, ptr %ft.addr.120, align 8
  %t136 = getelementptr inbounds [4 x i8], ptr @.str.348, i64 0, i64 0
  %t137 = load ptr, ptr %fname.addr.36, align 8
  %t138 = call ptr @fmt-s(ptr %t136, ptr %t137)
  %t139 = call ptr @scope-define(ptr %t133, ptr %t134, ptr %t135, ptr %t138, i32 0)
  call void @reset-function-state()
  %t141 = load ptr, ptr @g-globals, align 8
  %t142 = call ptr @scope-new(ptr %t141)
  store ptr %t142, ptr %fn-scope.addr.140, align 8
  store i32 0, ptr %i.addr.143, align 4
  br label %while.cond8
while.cond8:
  %t144 = load i32, ptr %i.addr.143, align 4
  %t145 = load i32, ptr %nparams.addr.55, align 4
  %t146 = icmp slt i32 %t144, %t145
  br i1 %t146, label %while.body8, label %while.end8
while.body8:
  %t148 = load ptr, ptr %param-names.addr.60, align 8
  %t149 = load i32, ptr %i.addr.143, align 4
  %t150 = sext i32 %t149 to i64
  %t151 = getelementptr inbounds ptr, ptr %t148, i64 %t150
  %t152 = load ptr, ptr %t151, align 8
  store ptr %t152, ptr %pname.addr.147, align 8
  %t154 = load ptr, ptr %param-types.addr.59, align 8
  %t155 = load i32, ptr %i.addr.143, align 4
  %t156 = sext i32 %t155 to i64
  %t157 = getelementptr inbounds ptr, ptr %t154, i64 %t156
  %t158 = load ptr, ptr %t157, align 8
  store ptr %t158, ptr %ptype.addr.153, align 8
  %t160 = getelementptr inbounds [10 x i8], ptr @.str.349, i64 0, i64 0
  %t161 = load ptr, ptr %pname.addr.147, align 8
  %t162 = call ptr @fmt-s(ptr %t160, ptr %t161)
  store ptr %t162, ptr %slot.addr.159, align 8
  %t164 = getelementptr inbounds [9 x i8], ptr @.str.350, i64 0, i64 0
  %t165 = load ptr, ptr %pname.addr.147, align 8
  %t166 = call ptr @fmt-s(ptr %t164, ptr %t165)
  store ptr %t166, ptr %arg.addr.163, align 8
  %t168 = load ptr, ptr %ptype.addr.153, align 8
  %t169 = call i32 @type-size(ptr %t168)
  store i32 %t169, ptr %palign.addr.167, align 4
  %t170 = load ptr, ptr @g-entry-stream, align 8
  %t171 = getelementptr inbounds [28 x i8], ptr @.str.351, i64 0, i64 0
  %t172 = load ptr, ptr %slot.addr.159, align 8
  %t173 = load ptr, ptr %ptype.addr.153, align 8
  %t174 = call ptr @type-to-ir(ptr %t173)
  %t175 = load i32, ptr %palign.addr.167, align 4
  %t176 = call i32 (ptr, ptr, ...) @fprintf(ptr %t170, ptr %t171, ptr %t172, ptr %t174, i32 %t175)
  %t177 = load ptr, ptr @g-entry-stream, align 8
  %t178 = getelementptr inbounds [33 x i8], ptr @.str.352, i64 0, i64 0
  %t179 = load ptr, ptr %ptype.addr.153, align 8
  %t180 = call ptr @type-to-ir(ptr %t179)
  %t181 = load ptr, ptr %arg.addr.163, align 8
  %t182 = load ptr, ptr %slot.addr.159, align 8
  %t183 = load i32, ptr %palign.addr.167, align 4
  %t184 = call i32 (ptr, ptr, ...) @fprintf(ptr %t177, ptr %t178, ptr %t180, ptr %t181, ptr %t182, i32 %t183)
  %t185 = load ptr, ptr %fn-scope.addr.140, align 8
  %t186 = load ptr, ptr %pname.addr.147, align 8
  %t187 = load ptr, ptr %ptype.addr.153, align 8
  %t188 = load ptr, ptr %slot.addr.159, align 8
  %t189 = call ptr @scope-define(ptr %t185, ptr %t186, ptr %t187, ptr %t188, i32 1)
  %t190 = load i32, ptr %i.addr.143, align 4
  %t191 = add nsw i32 %t190, 1
  store i32 %t191, ptr %i.addr.143, align 4
  br label %while.cond8
while.end8:
  store i32 3, ptr %i.addr.143, align 4
  br label %while.cond9
while.cond9:
  %t192 = load i32, ptr %i.addr.143, align 4
  %t193 = load ptr, ptr %cc.addr.0, align 8
  %t194 = getelementptr inbounds %Node, ptr %t193, i32 0, i32 5
  %t195 = load i32, ptr %t194, align 4
  %t196 = icmp slt i32 %t192, %t195
  br i1 %t196, label %while.body9, label %while.end9
while.body9:
  %t197 = load ptr, ptr %cc.addr.0, align 8
  %t198 = getelementptr inbounds %Node, ptr %t197, i32 0, i32 4
  %t199 = load ptr, ptr %t198, align 8
  %t200 = load i32, ptr %i.addr.143, align 4
  %t201 = call ptr @node-at(ptr %t199, i32 %t200)
  %t202 = load ptr, ptr %fn-scope.addr.140, align 8
  %t203 = call ptr @emit-node(ptr %t201, ptr %t202)
  %t204 = load i32, ptr %i.addr.143, align 4
  %t205 = add nsw i32 %t204, 1
  store i32 %t205, ptr %i.addr.143, align 4
  br label %while.cond9
while.end9:
  %t206 = load i32, ptr @g-block-term, align 4
  %t207 = icmp eq i32 %t206, 0
  br i1 %t207, label %cond.then10.0, label %cond.end10
cond.then10.0:
  %t208 = load ptr, ptr %ret.addr.49, align 8
  %t209 = getelementptr inbounds %Type, ptr %t208, i32 0, i32 0
  %t210 = load i32, ptr %t209, align 4
  %t211 = icmp eq i32 %t210, 0
  br i1 %t211, label %cond.then11.0, label %cond.test11.1
cond.then11.0:
  %t212 = load ptr, ptr @g-body-stream, align 8
  %t213 = getelementptr inbounds [12 x i8], ptr @.str.353, i64 0, i64 0
  %t214 = call i32 (ptr, ptr, ...) @fprintf(ptr %t212, ptr %t213)
  br label %cond.end11
cond.test11.1:
  br i1 1, label %cond.then11.1, label %cond.end11
cond.then11.1:
  %t216 = getelementptr inbounds [2 x i8], ptr @.str.354, i64 0, i64 0
  store ptr %t216, ptr %zero.addr.215, align 8
  %t217 = load ptr, ptr %ret.addr.49, align 8
  %t218 = getelementptr inbounds %Type, ptr %t217, i32 0, i32 0
  %t219 = load i32, ptr %t218, align 4
  %t220 = icmp eq i32 %t219, 6
  br i1 %t220, label %cond.then12.0, label %cond.end12
cond.then12.0:
  %t221 = getelementptr inbounds [5 x i8], ptr @.str.355, i64 0, i64 0
  store ptr %t221, ptr %zero.addr.215, align 8
  br label %cond.end12
cond.end12:
  %t222 = load ptr, ptr @g-body-stream, align 8
  %t223 = getelementptr inbounds [13 x i8], ptr @.str.356, i64 0, i64 0
  %t224 = load ptr, ptr %ret.addr.49, align 8
  %t225 = call ptr @type-to-ir(ptr %t224)
  %t226 = load ptr, ptr %zero.addr.215, align 8
  %t227 = call i32 (ptr, ptr, ...) @fprintf(ptr %t222, ptr %t223, ptr %t225, ptr %t226)
  br label %cond.end11
cond.end11:
  br label %cond.end10
cond.end10:
  %t228 = load ptr, ptr @g-entry-stream, align 8
  %t229 = call i32 @fclose(ptr %t228)
  %t230 = load ptr, ptr @g-body-stream, align 8
  %t231 = call i32 @fclose(ptr %t230)
  %t232 = load ptr, ptr @g-out, align 8
  %t233 = getelementptr inbounds [15 x i8], ptr @.str.357, i64 0, i64 0
  %t234 = load ptr, ptr %ret.addr.49, align 8
  %t235 = call ptr @type-to-ir(ptr %t234)
  %t236 = load ptr, ptr %fname.addr.36, align 8
  %t237 = call i32 (ptr, ptr, ...) @fprintf(ptr %t232, ptr %t233, ptr %t235, ptr %t236)
  store i32 0, ptr %i.addr.143, align 4
  br label %while.cond13
while.cond13:
  %t238 = load i32, ptr %i.addr.143, align 4
  %t239 = load i32, ptr %nparams.addr.55, align 4
  %t240 = icmp slt i32 %t238, %t239
  br i1 %t240, label %while.body13, label %while.end13
while.body13:
  %t241 = load i32, ptr %i.addr.143, align 4
  %t242 = icmp ne i32 %t241, 0
  br i1 %t242, label %cond.then14.0, label %cond.end14
cond.then14.0:
  %t243 = load ptr, ptr @g-out, align 8
  %t244 = getelementptr inbounds [3 x i8], ptr @.str.358, i64 0, i64 0
  %t245 = call i32 (ptr, ptr, ...) @fprintf(ptr %t243, ptr %t244)
  br label %cond.end14
cond.end14:
  %t246 = load ptr, ptr @g-out, align 8
  %t247 = getelementptr inbounds [12 x i8], ptr @.str.359, i64 0, i64 0
  %t248 = load ptr, ptr %param-types.addr.59, align 8
  %t249 = load i32, ptr %i.addr.143, align 4
  %t250 = sext i32 %t249 to i64
  %t251 = getelementptr inbounds ptr, ptr %t248, i64 %t250
  %t252 = load ptr, ptr %t251, align 8
  %t253 = call ptr @type-to-ir(ptr %t252)
  %t254 = load ptr, ptr %param-names.addr.60, align 8
  %t255 = load i32, ptr %i.addr.143, align 4
  %t256 = sext i32 %t255 to i64
  %t257 = getelementptr inbounds ptr, ptr %t254, i64 %t256
  %t258 = load ptr, ptr %t257, align 8
  %t259 = call i32 (ptr, ptr, ...) @fprintf(ptr %t246, ptr %t247, ptr %t253, ptr %t258)
  %t260 = load i32, ptr %i.addr.143, align 4
  %t261 = add nsw i32 %t260, 1
  store i32 %t261, ptr %i.addr.143, align 4
  br label %while.cond13
while.end13:
  %t262 = load ptr, ptr @g-out, align 8
  %t263 = getelementptr inbounds [5 x i8], ptr @.str.360, i64 0, i64 0
  %t264 = call i32 (ptr, ptr, ...) @fprintf(ptr %t262, ptr %t263)
  %t265 = load ptr, ptr @g-out, align 8
  %t266 = getelementptr inbounds [8 x i8], ptr @.str.361, i64 0, i64 0
  %t267 = call i32 (ptr, ptr, ...) @fprintf(ptr %t265, ptr %t266)
  %t268 = load ptr, ptr @g-entry-bufp, align 8
  %t269 = icmp ne ptr %t268, null
  store i1 %t269, ptr %and.val16, align 1
  br i1 %t269, label %and.rhs16, label %and.end16
and.rhs16:
  %t270 = load ptr, ptr @g-entry-bufp, align 8
  %t271 = sext i32 0 to i64
  %t272 = call i32 @char-at(ptr %t270, i64 %t271)
  %t273 = icmp ne i32 %t272, 0
  store i1 %t273, ptr %and.val16, align 1
  br label %and.end16
and.end16:
  %t274 = load i1, ptr %and.val16, align 1
  br i1 %t274, label %cond.then15.0, label %cond.end15
cond.then15.0:
  %t275 = load ptr, ptr @g-entry-bufp, align 8
  %t276 = load ptr, ptr @g-out, align 8
  %t277 = call i32 @fputs(ptr %t275, ptr %t276)
  br label %cond.end15
cond.end15:
  %t278 = load ptr, ptr @g-body-bufp, align 8
  %t279 = icmp ne ptr %t278, null
  store i1 %t279, ptr %and.val18, align 1
  br i1 %t279, label %and.rhs18, label %and.end18
and.rhs18:
  %t280 = load ptr, ptr @g-body-bufp, align 8
  %t281 = sext i32 0 to i64
  %t282 = call i32 @char-at(ptr %t280, i64 %t281)
  %t283 = icmp ne i32 %t282, 0
  store i1 %t283, ptr %and.val18, align 1
  br label %and.end18
and.end18:
  %t284 = load i1, ptr %and.val18, align 1
  br i1 %t284, label %cond.then17.0, label %cond.end17
cond.then17.0:
  %t285 = load ptr, ptr @g-body-bufp, align 8
  %t286 = load ptr, ptr @g-out, align 8
  %t287 = call i32 @fputs(ptr %t285, ptr %t286)
  br label %cond.end17
cond.end17:
  %t288 = load ptr, ptr @g-out, align 8
  %t289 = getelementptr inbounds [4 x i8], ptr @.str.362, i64 0, i64 0
  %t290 = call i32 (ptr, ptr, ...) @fprintf(ptr %t288, ptr %t289)
  %t291 = load ptr, ptr @g-entry-bufp, align 8
  call void @free(ptr %t291)
  %t292 = load ptr, ptr @g-body-bufp, align 8
  call void @free(ptr %t292)
  store ptr null, ptr @g-entry-bufp, align 8
  store ptr null, ptr @g-body-bufp, align 8
  ret void
}

define void @emit-string-table(ptr %out.arg) {
entry:
  %out.addr = alloca ptr, align 8
  store ptr %out.arg, ptr %out.addr, align 8
  %i.addr.0 = alloca i32, align 4
  %sl.addr.4 = alloca ptr, align 8
  %ir-len.addr.9 = alloca i32, align 4
  %j.addr.21 = alloca i32, align 4
  %c.addr.27 = alloca i32, align 4
  %or.val3 = alloca i1, align 1
  %or.val4 = alloca i1, align 1
  %or.val5 = alloca i1, align 1
  store i32 0, ptr %i.addr.0, align 4
  br label %while.cond0
while.cond0:
  %t1 = load i32, ptr %i.addr.0, align 4
  %t2 = load i32, ptr @g-strs-len, align 4
  %t3 = icmp slt i32 %t1, %t2
  br i1 %t3, label %while.body0, label %while.end0
while.body0:
  %t5 = load ptr, ptr @g-strs, align 8
  %t6 = load i32, ptr %i.addr.0, align 4
  %t7 = sext i32 %t6 to i64
  %t8 = getelementptr inbounds %StrLit, ptr %t5, i64 %t7
  store ptr %t8, ptr %sl.addr.4, align 8
  %t10 = load ptr, ptr %sl.addr.4, align 8
  %t11 = getelementptr inbounds %StrLit, ptr %t10, i32 0, i32 1
  %t12 = load i32, ptr %t11, align 4
  %t13 = add nsw i32 %t12, 1
  store i32 %t13, ptr %ir-len.addr.9, align 4
  %t14 = load ptr, ptr %out.addr, align 8
  %t15 = getelementptr inbounds [54 x i8], ptr @.str.363, i64 0, i64 0
  %t16 = load ptr, ptr %sl.addr.4, align 8
  %t17 = getelementptr inbounds %StrLit, ptr %t16, i32 0, i32 2
  %t18 = load i32, ptr %t17, align 4
  %t19 = load i32, ptr %ir-len.addr.9, align 4
  %t20 = call i32 (ptr, ptr, ...) @fprintf(ptr %t14, ptr %t15, i32 %t18, i32 %t19)
  store i32 0, ptr %j.addr.21, align 4
  br label %while.cond1
while.cond1:
  %t22 = load i32, ptr %j.addr.21, align 4
  %t23 = load ptr, ptr %sl.addr.4, align 8
  %t24 = getelementptr inbounds %StrLit, ptr %t23, i32 0, i32 1
  %t25 = load i32, ptr %t24, align 4
  %t26 = icmp slt i32 %t22, %t25
  br i1 %t26, label %while.body1, label %while.end1
while.body1:
  %t28 = load ptr, ptr %sl.addr.4, align 8
  %t29 = getelementptr inbounds %StrLit, ptr %t28, i32 0, i32 0
  %t30 = load ptr, ptr %t29, align 8
  %t31 = load i32, ptr %j.addr.21, align 4
  %t32 = call i64 @i64(i32 %t31)
  %t33 = call i32 @char-at(ptr %t30, i64 %t32)
  store i32 %t33, ptr %c.addr.27, align 4
  %t34 = load i32, ptr %c.addr.27, align 4
  %t35 = icmp eq i32 %t34, 92
  store i1 %t35, ptr %or.val4, align 1
  br i1 %t35, label %or.end4, label %or.rhs4
or.rhs4:
  %t36 = load i32, ptr %c.addr.27, align 4
  %t37 = icmp eq i32 %t36, 34
  store i1 %t37, ptr %or.val4, align 1
  br label %or.end4
or.end4:
  %t38 = load i1, ptr %or.val4, align 1
  store i1 %t38, ptr %or.val3, align 1
  br i1 %t38, label %or.end3, label %or.rhs3
or.rhs3:
  %t39 = load i32, ptr %c.addr.27, align 4
  %t40 = icmp slt i32 %t39, 32
  store i1 %t40, ptr %or.val5, align 1
  br i1 %t40, label %or.end5, label %or.rhs5
or.rhs5:
  %t41 = load i32, ptr %c.addr.27, align 4
  %t42 = icmp sge i32 %t41, 127
  store i1 %t42, ptr %or.val5, align 1
  br label %or.end5
or.end5:
  %t43 = load i1, ptr %or.val5, align 1
  store i1 %t43, ptr %or.val3, align 1
  br label %or.end3
or.end3:
  %t44 = load i1, ptr %or.val3, align 1
  br i1 %t44, label %cond.then2.0, label %cond.test2.1
cond.then2.0:
  %t45 = load ptr, ptr %out.addr, align 8
  %t46 = getelementptr inbounds [6 x i8], ptr @.str.364, i64 0, i64 0
  %t47 = load i32, ptr %c.addr.27, align 4
  %t48 = call i32 (ptr, ptr, ...) @fprintf(ptr %t45, ptr %t46, i32 %t47)
  br label %cond.end2
cond.test2.1:
  br i1 1, label %cond.then2.1, label %cond.end2
cond.then2.1:
  %t49 = load i32, ptr %c.addr.27, align 4
  %t50 = load ptr, ptr %out.addr, align 8
  %t51 = call i32 @fputc(i32 %t49, ptr %t50)
  br label %cond.end2
cond.end2:
  %t52 = load i32, ptr %j.addr.21, align 4
  %t53 = add nsw i32 %t52, 1
  store i32 %t53, ptr %j.addr.21, align 4
  br label %while.cond1
while.end1:
  %t54 = load ptr, ptr %out.addr, align 8
  %t55 = getelementptr inbounds [15 x i8], ptr @.str.365, i64 0, i64 0
  %t56 = call i32 (ptr, ptr, ...) @fprintf(ptr %t54, ptr %t55)
  %t57 = load i32, ptr %i.addr.0, align 4
  %t58 = add nsw i32 %t57, 1
  store i32 %t58, ptr %i.addr.0, align 4
  br label %while.cond0
while.end0:
  %t59 = load i32, ptr @g-strs-len, align 4
  %t60 = icmp ne i32 %t59, 0
  br i1 %t60, label %cond.then6.0, label %cond.end6
cond.then6.0:
  %t61 = load ptr, ptr %out.addr, align 8
  %t62 = call i32 @fputc(i32 10, ptr %t61)
  br label %cond.end6
cond.end6:
  ret void
}

define ptr @read-file(ptr %path.arg) {
entry:
  %path.addr = alloca ptr, align 8
  store ptr %path.arg, ptr %path.addr, align 8
  %f.addr.0 = alloca ptr, align 8
  %sz.addr.12 = alloca i64, align 8
  %buf.addr.20 = alloca ptr, align 8
  %nr.addr.28 = alloca i64, align 8
  %t1 = load ptr, ptr %path.addr, align 8
  %t2 = getelementptr inbounds [3 x i8], ptr @.str.366, i64 0, i64 0
  %t3 = call ptr @fopen(ptr %t1, ptr %t2)
  store ptr %t3, ptr %f.addr.0, align 8
  %t4 = load ptr, ptr %f.addr.0, align 8
  %t5 = icmp eq ptr %t4, null
  br i1 %t5, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t6 = load ptr, ptr %path.addr, align 8
  call void @perror(ptr %t6)
  call void @exit(i32 1)
  br label %cond.end0
cond.end0:
  %t7 = load ptr, ptr %f.addr.0, align 8
  %t8 = sext i32 0 to i64
  %t9 = call i32 @fseek(ptr %t7, i64 %t8, i32 2)
  %t10 = icmp ne i32 %t9, 0
  br i1 %t10, label %cond.then1.0, label %cond.end1
cond.then1.0:
  %t11 = getelementptr inbounds [6 x i8], ptr @.str.367, i64 0, i64 0
  call void @perror(ptr %t11)
  call void @exit(i32 1)
  br label %cond.end1
cond.end1:
  %t13 = load ptr, ptr %f.addr.0, align 8
  %t14 = call i64 @ftell(ptr %t13)
  store i64 %t14, ptr %sz.addr.12, align 8
  %t15 = load i64, ptr %sz.addr.12, align 8
  %t16 = sext i32 0 to i64
  %t17 = icmp slt i64 %t15, %t16
  br i1 %t17, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t18 = getelementptr inbounds [6 x i8], ptr @.str.368, i64 0, i64 0
  call void @perror(ptr %t18)
  call void @exit(i32 1)
  br label %cond.end2
cond.end2:
  %t19 = load ptr, ptr %f.addr.0, align 8
  call void @rewind(ptr %t19)
  %t21 = load i64, ptr %sz.addr.12, align 8
  %t22 = sext i32 1 to i64
  %t23 = add nsw i64 %t21, %t22
  %t24 = call ptr @malloc(i64 %t23)
  store ptr %t24, ptr %buf.addr.20, align 8
  %t25 = load ptr, ptr %buf.addr.20, align 8
  %t26 = icmp eq ptr %t25, null
  br i1 %t26, label %cond.then3.0, label %cond.end3
cond.then3.0:
  %t27 = getelementptr inbounds [7 x i8], ptr @.str.369, i64 0, i64 0
  call void @perror(ptr %t27)
  call void @exit(i32 1)
  br label %cond.end3
cond.end3:
  %t29 = load ptr, ptr %buf.addr.20, align 8
  %t30 = sext i32 1 to i64
  %t31 = load i64, ptr %sz.addr.12, align 8
  %t32 = load ptr, ptr %f.addr.0, align 8
  %t33 = call i64 @fread(ptr %t29, i64 %t30, i64 %t31, ptr %t32)
  store i64 %t33, ptr %nr.addr.28, align 8
  %t34 = load ptr, ptr %buf.addr.20, align 8
  %t35 = load i64, ptr %nr.addr.28, align 8
  %t36 = trunc i32 0 to i8
  %t37 = getelementptr inbounds i8, ptr %t34, i64 %t35
  store i8 %t36, ptr %t37, align 1
  %t38 = load ptr, ptr %f.addr.0, align 8
  %t39 = call i32 @fclose(ptr %t38)
  %t40 = load ptr, ptr %buf.addr.20, align 8
  ret ptr %t40
}

define i32 @main(i32 %argc.arg, ptr %argv.arg) {
entry:
  %argc.addr = alloca i32, align 4
  store i32 %argc.arg, ptr %argc.addr, align 4
  %argv.addr = alloca ptr, align 8
  store ptr %argv.arg, ptr %argv.addr, align 8
  %source-file.addr.5 = alloca ptr, align 8
  %src.addr.11 = alloca ptr, align 8
  %nforms.addr.21 = alloca i32, align 4
  %forms.addr.22 = alloca ptr, align 8
  %type-bufp.addr.25 = alloca ptr, align 8
  %type-sizep.addr.26 = alloca i64, align 8
  %decl-bufp.addr.28 = alloca ptr, align 8
  %decl-sizep.addr.29 = alloca i64, align 8
  %def-bufp.addr.31 = alloca ptr, align 8
  %def-sizep.addr.32 = alloca i64, align 8
  %type-stream.addr.34 = alloca ptr, align 8
  %decl-stream.addr.36 = alloca ptr, align 8
  %def-stream.addr.38 = alloca ptr, align 8
  %i.addr.40 = alloca i32, align 4
  %f.addr.44 = alloca ptr, align 8
  %and.val3 = alloca i1, align 1
  %and.val4 = alloca i1, align 1
  %and.val5 = alloca i1, align 1
  %name-node.addr.75 = alloca ptr, align 8
  %params-node.addr.80 = alloca ptr, align 8
  %and.val7 = alloca i1, align 1
  %fname.addr.94 = alloca ptr, align 8
  %ret-name.addr.95 = alloca ptr, align 8
  %ret.addr.101 = alloca ptr, align 8
  %nparams.addr.107 = alloca i32, align 4
  %ptypes.addr.111 = alloca ptr, align 8
  %j.addr.119 = alloca i32, align 4
  %p.addr.123 = alloca ptr, align 8
  %pn.addr.133 = alloca ptr, align 8
  %pt-name.addr.134 = alloca ptr, align 8
  %ft.addr.156 = alloca ptr, align 8
  %i.addr.176 = alloca i32, align 4
  %f.addr.180 = alloca ptr, align 8
  %or.val15 = alloca i1, align 1
  %or.val16 = alloca i1, align 1
  %h.addr.205 = alloca ptr, align 8
  %and.val19 = alloca i1, align 1
  %and.val21 = alloca i1, align 1
  %and.val23 = alloca i1, align 1
  %t0 = load i32, ptr %argc.addr, align 4
  %t1 = icmp ne i32 %t0, 2
  br i1 %t1, label %cond.then0.0, label %cond.end0
cond.then0.0:
  %t2 = load ptr, ptr @stderr, align 8
  %t3 = getelementptr inbounds [28 x i8], ptr @.str.370, i64 0, i64 0
  %t4 = call i32 (ptr, ptr, ...) @fprintf(ptr %t2, ptr %t3)
  ret i32 2
cond.end0:
  %t6 = load ptr, ptr %argv.addr, align 8
  %t7 = sext i32 1 to i64
  %t8 = getelementptr inbounds ptr, ptr %t6, i64 %t7
  %t9 = load ptr, ptr %t8, align 8
  store ptr %t9, ptr %source-file.addr.5, align 8
  %t10 = load ptr, ptr %source-file.addr.5, align 8
  store ptr %t10, ptr @g-source-path, align 8
  %t12 = load ptr, ptr %source-file.addr.5, align 8
  %t13 = call ptr @read-file(ptr %t12)
  store ptr %t13, ptr %src.addr.11, align 8
  call void @arena-init()
  call void @types-init()
  call void @init-binops()
  call void @init-libc()
  %t14 = sext i32 64 to i64
  %t15 = getelementptr %StructDef, ptr null, i32 1
  %t16 = ptrtoint ptr %t15 to i64
  %t17 = mul nsw i64 %t14, %t16
  %t18 = call ptr @arena-alloc(i64 %t17)
  store ptr %t18, ptr @g-structs, align 8
  %t19 = load ptr, ptr %src.addr.11, align 8
  store ptr %t19, ptr @g-src, align 8
  %t20 = sext i32 0 to i64
  store i64 %t20, ptr @g-pos, align 8
  store i32 1, ptr @g-line, align 4
  store i32 0, ptr %nforms.addr.21, align 4
  %t23 = call ptr @read-program(ptr %nforms.addr.21)
  store ptr %t23, ptr %forms.addr.22, align 8
  %t24 = call ptr @scope-new(ptr null)
  store ptr %t24, ptr @g-globals, align 8
  store ptr null, ptr %type-bufp.addr.25, align 8
  %t27 = sext i32 0 to i64
  store i64 %t27, ptr %type-sizep.addr.26, align 8
  store ptr null, ptr %decl-bufp.addr.28, align 8
  %t30 = sext i32 0 to i64
  store i64 %t30, ptr %decl-sizep.addr.29, align 8
  store ptr null, ptr %def-bufp.addr.31, align 8
  %t33 = sext i32 0 to i64
  store i64 %t33, ptr %def-sizep.addr.32, align 8
  %t35 = call ptr @open_memstream(ptr %type-bufp.addr.25, ptr %type-sizep.addr.26)
  store ptr %t35, ptr %type-stream.addr.34, align 8
  %t37 = call ptr @open_memstream(ptr %decl-bufp.addr.28, ptr %decl-sizep.addr.29)
  store ptr %t37, ptr %decl-stream.addr.36, align 8
  %t39 = call ptr @open_memstream(ptr %def-bufp.addr.31, ptr %def-sizep.addr.32)
  store ptr %t39, ptr %def-stream.addr.38, align 8
  store i32 0, ptr %i.addr.40, align 4
  br label %while.cond1
while.cond1:
  %t41 = load i32, ptr %i.addr.40, align 4
  %t42 = load i32, ptr %nforms.addr.21, align 4
  %t43 = icmp slt i32 %t41, %t42
  br i1 %t43, label %while.body1, label %while.end1
while.body1:
  %t45 = load ptr, ptr %forms.addr.22, align 8
  %t46 = load i32, ptr %i.addr.40, align 4
  %t47 = call ptr @node-at(ptr %t45, i32 %t46)
  store ptr %t47, ptr %f.addr.44, align 8
  %t48 = load ptr, ptr %f.addr.44, align 8
  %t49 = getelementptr inbounds %Node, ptr %t48, i32 0, i32 0
  %t50 = load i32, ptr %t49, align 4
  %t51 = icmp eq i32 %t50, 3
  store i1 %t51, ptr %and.val4, align 1
  br i1 %t51, label %and.rhs4, label %and.end4
and.rhs4:
  %t52 = load ptr, ptr %f.addr.44, align 8
  %t53 = getelementptr inbounds %Node, ptr %t52, i32 0, i32 5
  %t54 = load i32, ptr %t53, align 4
  %t55 = icmp sge i32 %t54, 4
  store i1 %t55, ptr %and.val4, align 1
  br label %and.end4
and.end4:
  %t56 = load i1, ptr %and.val4, align 1
  store i1 %t56, ptr %and.val3, align 1
  br i1 %t56, label %and.rhs3, label %and.end3
and.rhs3:
  %t57 = load ptr, ptr %f.addr.44, align 8
  %t58 = getelementptr inbounds %Node, ptr %t57, i32 0, i32 4
  %t59 = load ptr, ptr %t58, align 8
  %t60 = call ptr @node-at(ptr %t59, i32 0)
  %t61 = getelementptr inbounds %Node, ptr %t60, i32 0, i32 0
  %t62 = load i32, ptr %t61, align 4
  %t63 = icmp eq i32 %t62, 2
  store i1 %t63, ptr %and.val5, align 1
  br i1 %t63, label %and.rhs5, label %and.end5
and.rhs5:
  %t64 = load ptr, ptr %f.addr.44, align 8
  %t65 = getelementptr inbounds %Node, ptr %t64, i32 0, i32 4
  %t66 = load ptr, ptr %t65, align 8
  %t67 = call ptr @node-at(ptr %t66, i32 0)
  %t68 = getelementptr inbounds %Node, ptr %t67, i32 0, i32 3
  %t69 = load ptr, ptr %t68, align 8
  %t70 = getelementptr inbounds [5 x i8], ptr @.str.371, i64 0, i64 0
  %t71 = call i32 @strcmp(ptr %t69, ptr %t70)
  %t72 = icmp eq i32 %t71, 0
  store i1 %t72, ptr %and.val5, align 1
  br label %and.end5
and.end5:
  %t73 = load i1, ptr %and.val5, align 1
  store i1 %t73, ptr %and.val3, align 1
  br label %and.end3
and.end3:
  %t74 = load i1, ptr %and.val3, align 1
  br i1 %t74, label %cond.then2.0, label %cond.end2
cond.then2.0:
  %t76 = load ptr, ptr %f.addr.44, align 8
  %t77 = getelementptr inbounds %Node, ptr %t76, i32 0, i32 4
  %t78 = load ptr, ptr %t77, align 8
  %t79 = call ptr @node-at(ptr %t78, i32 1)
  store ptr %t79, ptr %name-node.addr.75, align 8
  %t81 = load ptr, ptr %f.addr.44, align 8
  %t82 = getelementptr inbounds %Node, ptr %t81, i32 0, i32 4
  %t83 = load ptr, ptr %t82, align 8
  %t84 = call ptr @node-at(ptr %t83, i32 2)
  store ptr %t84, ptr %params-node.addr.80, align 8
  %t85 = load ptr, ptr %name-node.addr.75, align 8
  %t86 = getelementptr inbounds %Node, ptr %t85, i32 0, i32 0
  %t87 = load i32, ptr %t86, align 4
  %t88 = icmp eq i32 %t87, 2
  store i1 %t88, ptr %and.val7, align 1
  br i1 %t88, label %and.rhs7, label %and.end7
and.rhs7:
  %t89 = load ptr, ptr %params-node.addr.80, align 8
  %t90 = getelementptr inbounds %Node, ptr %t89, i32 0, i32 0
  %t91 = load i32, ptr %t90, align 4
  %t92 = icmp eq i32 %t91, 3
  store i1 %t92, ptr %and.val7, align 1
  br label %and.end7
and.end7:
  %t93 = load i1, ptr %and.val7, align 1
  br i1 %t93, label %cond.then6.0, label %cond.end6
cond.then6.0:
  store ptr null, ptr %fname.addr.94, align 8
  store ptr null, ptr %ret-name.addr.95, align 8
  %t96 = load ptr, ptr %name-node.addr.75, align 8
  %t97 = getelementptr inbounds %Node, ptr %t96, i32 0, i32 3
  %t98 = load ptr, ptr %t97, align 8
  call void @split-typed(ptr %t98, ptr %fname.addr.94, ptr %ret-name.addr.95)
  %t99 = load ptr, ptr %ret-name.addr.95, align 8
  %t100 = icmp ne ptr %t99, null
  br i1 %t100, label %cond.then8.0, label %cond.end8
cond.then8.0:
  %t102 = load ptr, ptr %ret-name.addr.95, align 8
  %t103 = load ptr, ptr %name-node.addr.75, align 8
  %t104 = getelementptr inbounds %Node, ptr %t103, i32 0, i32 1
  %t105 = load i32, ptr %t104, align 4
  %t106 = call ptr @parse-type-name(ptr %t102, i32 %t105)
  store ptr %t106, ptr %ret.addr.101, align 8
  %t108 = load ptr, ptr %params-node.addr.80, align 8
  %t109 = getelementptr inbounds %Node, ptr %t108, i32 0, i32 5
  %t110 = load i32, ptr %t109, align 4
  store i32 %t110, ptr %nparams.addr.107, align 4
  store ptr null, ptr %ptypes.addr.111, align 8
  %t112 = load i32, ptr %nparams.addr.107, align 4
  %t113 = icmp sgt i32 %t112, 0
  br i1 %t113, label %cond.then9.0, label %cond.end9
cond.then9.0:
  %t114 = load i32, ptr %nparams.addr.107, align 4
  %t115 = call i64 @i64(i32 %t114)
  %t116 = call i64 @i64(i32 8)
  %t117 = mul nsw i64 %t115, %t116
  %t118 = call ptr @arena-alloc(i64 %t117)
  store ptr %t118, ptr %ptypes.addr.111, align 8
  br label %cond.end9
cond.end9:
  store i32 0, ptr %j.addr.119, align 4
  br label %while.cond10
while.cond10:
  %t120 = load i32, ptr %j.addr.119, align 4
  %t121 = load i32, ptr %nparams.addr.107, align 4
  %t122 = icmp slt i32 %t120, %t121
  br i1 %t122, label %while.body10, label %while.end10
while.body10:
  %t124 = load ptr, ptr %params-node.addr.80, align 8
  %t125 = getelementptr inbounds %Node, ptr %t124, i32 0, i32 4
  %t126 = load ptr, ptr %t125, align 8
  %t127 = load i32, ptr %j.addr.119, align 4
  %t128 = call ptr @node-at(ptr %t126, i32 %t127)
  store ptr %t128, ptr %p.addr.123, align 8
  %t129 = load ptr, ptr %p.addr.123, align 8
  %t130 = getelementptr inbounds %Node, ptr %t129, i32 0, i32 0
  %t131 = load i32, ptr %t130, align 4
  %t132 = icmp eq i32 %t131, 2
  br i1 %t132, label %cond.then11.0, label %cond.end11
cond.then11.0:
  store ptr null, ptr %pn.addr.133, align 8
  store ptr null, ptr %pt-name.addr.134, align 8
  %t135 = load ptr, ptr %p.addr.123, align 8
  %t136 = getelementptr inbounds %Node, ptr %t135, i32 0, i32 3
  %t137 = load ptr, ptr %t136, align 8
  call void @split-typed(ptr %t137, ptr %pn.addr.133, ptr %pt-name.addr.134)
  %t138 = load ptr, ptr %pt-name.addr.134, align 8
  %t139 = icmp ne ptr %t138, null
  br i1 %t139, label %cond.then12.0, label %cond.test12.1
cond.then12.0:
  %t140 = load ptr, ptr %ptypes.addr.111, align 8
  %t141 = load i32, ptr %j.addr.119, align 4
  %t142 = sext i32 %t141 to i64
  %t143 = load ptr, ptr %pt-name.addr.134, align 8
  %t144 = load ptr, ptr %p.addr.123, align 8
  %t145 = getelementptr inbounds %Node, ptr %t144, i32 0, i32 1
  %t146 = load i32, ptr %t145, align 4
  %t147 = call ptr @parse-type-name(ptr %t143, i32 %t146)
  %t148 = getelementptr inbounds ptr, ptr %t140, i64 %t142
  store ptr %t147, ptr %t148, align 8
  br label %cond.end12
cond.test12.1:
  br i1 1, label %cond.then12.1, label %cond.end12
cond.then12.1:
  %t149 = load ptr, ptr %ptypes.addr.111, align 8
  %t150 = load i32, ptr %j.addr.119, align 4
  %t151 = sext i32 %t150 to i64
  %t152 = load ptr, ptr @ty-i32, align 8
  %t153 = getelementptr inbounds ptr, ptr %t149, i64 %t151
  store ptr %t152, ptr %t153, align 8
  br label %cond.end12
cond.end12:
  br label %cond.end11
cond.end11:
  %t154 = load i32, ptr %j.addr.119, align 4
  %t155 = add nsw i32 %t154, 1
  store i32 %t155, ptr %j.addr.119, align 4
  br label %while.cond10
while.end10:
  %t157 = call ptr @make-type(i32 7)
  store ptr %t157, ptr %ft.addr.156, align 8
  %t158 = load ptr, ptr %ft.addr.156, align 8
  %t159 = load ptr, ptr %ret.addr.101, align 8
  %t160 = getelementptr inbounds %Type, ptr %t158, i32 0, i32 1
  store ptr %t159, ptr %t160, align 8
  %t161 = load ptr, ptr %ft.addr.156, align 8
  %t162 = load i32, ptr %nparams.addr.107, align 4
  %t163 = getelementptr inbounds %Type, ptr %t161, i32 0, i32 3
  store i32 %t162, ptr %t163, align 4
  %t164 = load ptr, ptr %ft.addr.156, align 8
  %t165 = load ptr, ptr %ptypes.addr.111, align 8
  %t166 = getelementptr inbounds %Type, ptr %t164, i32 0, i32 2
  store ptr %t165, ptr %t166, align 8
  %t167 = load ptr, ptr @g-globals, align 8
  %t168 = load ptr, ptr %fname.addr.94, align 8
  %t169 = load ptr, ptr %ft.addr.156, align 8
  %t170 = getelementptr inbounds [4 x i8], ptr @.str.372, i64 0, i64 0
  %t171 = load ptr, ptr %fname.addr.94, align 8
  %t172 = call ptr @fmt-s(ptr %t170, ptr %t171)
  %t173 = call ptr @scope-define(ptr %t167, ptr %t168, ptr %t169, ptr %t172, i32 0)
  br label %cond.end8
cond.end8:
  br label %cond.end6
cond.end6:
  br label %cond.end2
cond.end2:
  %t174 = load i32, ptr %i.addr.40, align 4
  %t175 = add nsw i32 %t174, 1
  store i32 %t175, ptr %i.addr.40, align 4
  br label %while.cond1
while.end1:
  store i32 0, ptr %i.addr.176, align 4
  br label %while.cond13
while.cond13:
  %t177 = load i32, ptr %i.addr.176, align 4
  %t178 = load i32, ptr %nforms.addr.21, align 4
  %t179 = icmp slt i32 %t177, %t178
  br i1 %t179, label %while.body13, label %while.end13
while.body13:
  %t181 = load ptr, ptr %forms.addr.22, align 8
  %t182 = load i32, ptr %i.addr.176, align 4
  %t183 = call ptr @node-at(ptr %t181, i32 %t182)
  store ptr %t183, ptr %f.addr.180, align 8
  %t184 = load ptr, ptr %f.addr.180, align 8
  %t185 = getelementptr inbounds %Node, ptr %t184, i32 0, i32 0
  %t186 = load i32, ptr %t185, align 4
  %t187 = icmp ne i32 %t186, 3
  store i1 %t187, ptr %or.val16, align 1
  br i1 %t187, label %or.end16, label %or.rhs16
or.rhs16:
  %t188 = load ptr, ptr %f.addr.180, align 8
  %t189 = getelementptr inbounds %Node, ptr %t188, i32 0, i32 5
  %t190 = load i32, ptr %t189, align 4
  %t191 = icmp eq i32 %t190, 0
  store i1 %t191, ptr %or.val16, align 1
  br label %or.end16
or.end16:
  %t192 = load i1, ptr %or.val16, align 1
  store i1 %t192, ptr %or.val15, align 1
  br i1 %t192, label %or.end15, label %or.rhs15
or.rhs15:
  %t193 = load ptr, ptr %f.addr.180, align 8
  %t194 = getelementptr inbounds %Node, ptr %t193, i32 0, i32 4
  %t195 = load ptr, ptr %t194, align 8
  %t196 = call ptr @node-at(ptr %t195, i32 0)
  %t197 = getelementptr inbounds %Node, ptr %t196, i32 0, i32 0
  %t198 = load i32, ptr %t197, align 4
  %t199 = icmp ne i32 %t198, 2
  store i1 %t199, ptr %or.val15, align 1
  br label %or.end15
or.end15:
  %t200 = load i1, ptr %or.val15, align 1
  br i1 %t200, label %cond.then14.0, label %cond.end14
cond.then14.0:
  %t201 = load ptr, ptr %f.addr.180, align 8
  %t202 = getelementptr inbounds %Node, ptr %t201, i32 0, i32 1
  %t203 = load i32, ptr %t202, align 4
  %t204 = getelementptr inbounds [53 x i8], ptr @.str.373, i64 0, i64 0
  call void @die-at(i32 %t203, ptr %t204)
  br label %cond.end14
cond.end14:
  %t206 = load ptr, ptr %f.addr.180, align 8
  %t207 = getelementptr inbounds %Node, ptr %t206, i32 0, i32 4
  %t208 = load ptr, ptr %t207, align 8
  %t209 = call ptr @node-at(ptr %t208, i32 0)
  %t210 = getelementptr inbounds %Node, ptr %t209, i32 0, i32 3
  %t211 = load ptr, ptr %t210, align 8
  store ptr %t211, ptr %h.addr.205, align 8
  %t212 = load ptr, ptr %h.addr.205, align 8
  %t213 = getelementptr inbounds [9 x i8], ptr @.str.374, i64 0, i64 0
  %t214 = call i32 @strcmp(ptr %t212, ptr %t213)
  %t215 = icmp eq i32 %t214, 0
  br i1 %t215, label %cond.then17.0, label %cond.test17.1
cond.then17.0:
  %t216 = load ptr, ptr %f.addr.180, align 8
  call void @emit-defconst(ptr %t216)
  br label %cond.end17
cond.test17.1:
  %t217 = load ptr, ptr %h.addr.205, align 8
  %t218 = getelementptr inbounds [8 x i8], ptr @.str.375, i64 0, i64 0
  %t219 = call i32 @strcmp(ptr %t217, ptr %t218)
  %t220 = icmp eq i32 %t219, 0
  br i1 %t220, label %cond.then17.1, label %cond.test17.2
cond.then17.1:
  %t221 = load ptr, ptr %f.addr.180, align 8
  call void @emit-defenum(ptr %t221)
  br label %cond.end17
cond.test17.2:
  %t222 = load ptr, ptr %h.addr.205, align 8
  %t223 = getelementptr inbounds [7 x i8], ptr @.str.376, i64 0, i64 0
  %t224 = call i32 @strcmp(ptr %t222, ptr %t223)
  %t225 = icmp eq i32 %t224, 0
  br i1 %t225, label %cond.then17.2, label %cond.test17.3
cond.then17.2:
  %t226 = load ptr, ptr %decl-stream.addr.36, align 8
  store ptr %t226, ptr @g-out, align 8
  %t227 = load ptr, ptr %f.addr.180, align 8
  call void @emit-defvar(ptr %t227)
  br label %cond.end17
cond.test17.3:
  %t228 = load ptr, ptr %h.addr.205, align 8
  %t229 = getelementptr inbounds [10 x i8], ptr @.str.377, i64 0, i64 0
  %t230 = call i32 @strcmp(ptr %t228, ptr %t229)
  %t231 = icmp eq i32 %t230, 0
  br i1 %t231, label %cond.then17.3, label %cond.test17.4
cond.then17.3:
  %t232 = load ptr, ptr %type-stream.addr.34, align 8
  store ptr %t232, ptr @g-out, align 8
  %t233 = load ptr, ptr %f.addr.180, align 8
  call void @emit-defstruct(ptr %t233)
  br label %cond.end17
cond.test17.4:
  %t234 = load ptr, ptr %h.addr.205, align 8
  %t235 = getelementptr inbounds [8 x i8], ptr @.str.378, i64 0, i64 0
  %t236 = call i32 @strcmp(ptr %t234, ptr %t235)
  %t237 = icmp eq i32 %t236, 0
  br i1 %t237, label %cond.then17.4, label %cond.test17.5
cond.then17.4:
  %t238 = load ptr, ptr %decl-stream.addr.36, align 8
  store ptr %t238, ptr @g-out, align 8
  %t239 = load ptr, ptr %f.addr.180, align 8
  call void @emit-include(ptr %t239)
  br label %cond.end17
cond.test17.5:
  %t240 = load ptr, ptr %h.addr.205, align 8
  %t241 = getelementptr inbounds [7 x i8], ptr @.str.379, i64 0, i64 0
  %t242 = call i32 @strcmp(ptr %t240, ptr %t241)
  %t243 = icmp eq i32 %t242, 0
  br i1 %t243, label %cond.then17.5, label %cond.test17.6
cond.then17.5:
  %t244 = load ptr, ptr %decl-stream.addr.36, align 8
  store ptr %t244, ptr @g-out, align 8
  %t245 = load ptr, ptr %f.addr.180, align 8
  call void @emit-extern(ptr %t245)
  br label %cond.end17
cond.test17.6:
  %t246 = load ptr, ptr %h.addr.205, align 8
  %t247 = getelementptr inbounds [5 x i8], ptr @.str.380, i64 0, i64 0
  %t248 = call i32 @strcmp(ptr %t246, ptr %t247)
  %t249 = icmp eq i32 %t248, 0
  br i1 %t249, label %cond.then17.6, label %cond.test17.7
cond.then17.6:
  %t250 = load ptr, ptr %def-stream.addr.38, align 8
  store ptr %t250, ptr @g-out, align 8
  %t251 = load ptr, ptr %f.addr.180, align 8
  call void @emit-defn(ptr %t251)
  br label %cond.end17
cond.test17.7:
  br i1 1, label %cond.then17.7, label %cond.end17
cond.then17.7:
  %t252 = load ptr, ptr %f.addr.180, align 8
  %t253 = getelementptr inbounds %Node, ptr %t252, i32 0, i32 1
  %t254 = load i32, ptr %t253, align 4
  %t255 = getelementptr inbounds [27 x i8], ptr @.str.381, i64 0, i64 0
  %t256 = load ptr, ptr %h.addr.205, align 8
  %t257 = call ptr @fmt-s(ptr %t255, ptr %t256)
  call void @die-at(i32 %t254, ptr %t257)
  br label %cond.end17
cond.end17:
  %t258 = load i32, ptr %i.addr.176, align 4
  %t259 = add nsw i32 %t258, 1
  store i32 %t259, ptr %i.addr.176, align 4
  br label %while.cond13
while.end13:
  %t260 = load ptr, ptr %type-stream.addr.34, align 8
  %t261 = call i32 @fclose(ptr %t260)
  %t262 = load ptr, ptr %decl-stream.addr.36, align 8
  %t263 = call i32 @fclose(ptr %t262)
  %t264 = load ptr, ptr %def-stream.addr.38, align 8
  %t265 = call i32 @fclose(ptr %t264)
  %t266 = getelementptr inbounds [19 x i8], ptr @.str.382, i64 0, i64 0
  %t267 = load ptr, ptr %source-file.addr.5, align 8
  %t268 = call i32 (ptr, ...) @printf(ptr %t266, ptr %t267)
  %t269 = getelementptr inbounds [24 x i8], ptr @.str.383, i64 0, i64 0
  %t270 = load ptr, ptr %source-file.addr.5, align 8
  %t271 = call i32 (ptr, ...) @printf(ptr %t269, ptr %t270)
  %t272 = getelementptr inbounds [40 x i8], ptr @.str.384, i64 0, i64 0
  %t273 = call i32 (ptr, ...) @printf(ptr %t272)
  %t274 = load ptr, ptr %type-bufp.addr.25, align 8
  %t275 = icmp ne ptr %t274, null
  store i1 %t275, ptr %and.val19, align 1
  br i1 %t275, label %and.rhs19, label %and.end19
and.rhs19:
  %t276 = load ptr, ptr %type-bufp.addr.25, align 8
  %t277 = sext i32 0 to i64
  %t278 = call i32 @char-at(ptr %t276, i64 %t277)
  %t279 = icmp ne i32 %t278, 0
  store i1 %t279, ptr %and.val19, align 1
  br label %and.end19
and.end19:
  %t280 = load i1, ptr %and.val19, align 1
  br i1 %t280, label %cond.then18.0, label %cond.end18
cond.then18.0:
  %t281 = load ptr, ptr %type-bufp.addr.25, align 8
  %t282 = load ptr, ptr @stdout, align 8
  %t283 = call i32 @fputs(ptr %t281, ptr %t282)
  br label %cond.end18
cond.end18:
  %t284 = load ptr, ptr @stdout, align 8
  call void @emit-string-table(ptr %t284)
  %t285 = load ptr, ptr %decl-bufp.addr.28, align 8
  %t286 = icmp ne ptr %t285, null
  store i1 %t286, ptr %and.val21, align 1
  br i1 %t286, label %and.rhs21, label %and.end21
and.rhs21:
  %t287 = load ptr, ptr %decl-bufp.addr.28, align 8
  %t288 = sext i32 0 to i64
  %t289 = call i32 @char-at(ptr %t287, i64 %t288)
  %t290 = icmp ne i32 %t289, 0
  store i1 %t290, ptr %and.val21, align 1
  br label %and.end21
and.end21:
  %t291 = load i1, ptr %and.val21, align 1
  br i1 %t291, label %cond.then20.0, label %cond.end20
cond.then20.0:
  %t292 = load ptr, ptr %decl-bufp.addr.28, align 8
  %t293 = load ptr, ptr @stdout, align 8
  %t294 = call i32 @fputs(ptr %t292, ptr %t293)
  br label %cond.end20
cond.end20:
  %t295 = load ptr, ptr %def-bufp.addr.31, align 8
  %t296 = icmp ne ptr %t295, null
  store i1 %t296, ptr %and.val23, align 1
  br i1 %t296, label %and.rhs23, label %and.end23
and.rhs23:
  %t297 = load ptr, ptr %def-bufp.addr.31, align 8
  %t298 = sext i32 0 to i64
  %t299 = call i32 @char-at(ptr %t297, i64 %t298)
  %t300 = icmp ne i32 %t299, 0
  store i1 %t300, ptr %and.val23, align 1
  br label %and.end23
and.end23:
  %t301 = load i1, ptr %and.val23, align 1
  br i1 %t301, label %cond.then22.0, label %cond.end22
cond.then22.0:
  %t302 = load ptr, ptr %def-bufp.addr.31, align 8
  %t303 = load ptr, ptr @stdout, align 8
  %t304 = call i32 @fputs(ptr %t302, ptr %t303)
  br label %cond.end22
cond.end22:
  %t305 = load ptr, ptr %type-bufp.addr.25, align 8
  call void @free(ptr %t305)
  %t306 = load ptr, ptr %decl-bufp.addr.28, align 8
  call void @free(ptr %t306)
  %t307 = load ptr, ptr %def-bufp.addr.31, align 8
  call void @free(ptr %t307)
  ret i32 0
}

