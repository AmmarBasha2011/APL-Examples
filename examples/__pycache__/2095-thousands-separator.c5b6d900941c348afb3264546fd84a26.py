
# apl-source:1
# مثال 2095 — فاصل الآلاف في الأرقام
# apl-source:2
# Thousands separators
# apl-source:3
# Demonstrates: تنسيق، فاصلة، أرقام كبيرة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2095-thousands-separator.apl
# apl-source:6

# apl-source:7
# التنسيق بفاصلة بيحط فاصل كل ثلاث خانات.
# apl-source:8
# الطريقة اليدوية بتوريك نفس المنطق لو احتجت فاصل مختلف.
# apl-source:9

# apl-source:10
for ن in [7, 1234, 1000000, -9876543]:
    # apl-source:11
    print(n := ن, "->", format(ن, ","))
# apl-source:12

# apl-source:13
# بعشري
# apl-source:14
print(format(1234567.891, ",.2f"))
# apl-source:15

# apl-source:16
# فاصل يدوي بمجموعات من الآخر
# apl-source:17
def فاصل(رقم, فاصل_=","):
    # apl-source:18
    نص = str(abs(رقم))
    # apl-source:19
    مجموعات = []
    # apl-source:20
    for ب in range(len(نص), 0, -3):
        # apl-source:21
        مجموعات.append(نص[max(0, ب - 3):ب])
    # apl-source:22
    خارج = فاصل_.join(مجموعات[::-1])
    # apl-source:23
    return ("-" if رقم < 0 else "") + خارج
# apl-source:24

# apl-source:25
print(فاصل(1234567))
# apl-source:26
print(فاصل(-1234))
# apl-source:27

# apl-source:28
# فاصل عربي
# apl-source:29
print(فاصل(9876543, "٬"))
# apl-source:30
