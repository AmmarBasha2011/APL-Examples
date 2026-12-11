
# apl-source:1
# مثال 2078 — التحويل بين الأنظمة العددية
# apl-source:2
# Converting between number bases
# apl-source:3
# Demonstrates: int(s, base)، bin، oct، hex، تنسيق
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2078-number-bases.apl
# apl-source:6

# apl-source:7
# int(نص, أساس) بتقرا الرقم في أي أساس من 2 لـ36.
# apl-source:8
# bin و oct و hex بترجع النص بالبادئة، والتنسيق بيرجع من غيرها.
# apl-source:9

# apl-source:10
print(int("1011", 2))
# apl-source:11
print(int("ff", 16), int("777", 8))
# apl-source:12
print(int("z", 36))
# apl-source:13

# apl-source:14
print(bin(11), oct(11), hex(11))
# apl-source:15

# apl-source:16
# من غير البادئة
# apl-source:17
print(format(11, "b"), format(11, "o"), format(11, "x"), format(11, "X"))
# apl-source:18

# apl-source:19
# التحقق من نص إنه رقم في أساس معين
# apl-source:20
def رقم_صحيح(نص_):
    # apl-source:21
    try:
        # apl-source:22
        int(نص_, 2)
        # apl-source:23
        return True
    # apl-source:24
    except ValueError:
        # apl-source:25
        return False
# apl-source:26

# apl-source:27
for نص_ in ["1010", "1020", "abc"]:
    # apl-source:28
    print(نص_, رقم_صحيح(نص_))
# apl-source:29

# apl-source:30
# رقم من 0 لـ15 بكل الأنظمة
# apl-source:31
for ن in [0, 5, 10, 15]:
    # apl-source:32
    print(ن, format(ن, "b"), format(ن, "o"), format(ن, "x"))
# apl-source:33
