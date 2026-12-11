
# apl-source:1
# مثال 2044 — القاسم المشترك والمضاعف المشترك
# apl-source:2
# GCD and LCM
# apl-source:3
# Demonstrates: gcd، lcm، أكثر من رقم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2044-gcd-lcm-multiple.apl
# apl-source:6

# apl-source:7
# math.gcd بتاخد رقمين أو أكتر، و lcm نفس الحكاية.
# apl-source:8
# من غير مكتبة: gcd بالطرح المتكرر بسيط ومفهوم.
# apl-source:9

# apl-source:10
import math
# apl-source:11

# apl-source:12
print(math.gcd(12, 18))
# apl-source:13
print(math.gcd(12, 18, 24))
# apl-source:14
print(math.lcm(4, 6))
# apl-source:15
print(math.lcm(2, 3, 4))
# apl-source:16

# apl-source:17
def قاسم(أ, ب):
    # apl-source:18
    بينما_ب = ب
    # apl-source:19
    while بينما_ب:
        # apl-source:20
        أ, بينما_ب = بينما_ب, أ % بينما_ب
    # apl-source:21
    return أ
# apl-source:22

# apl-source:23
print(قاسم(48, 18))
# apl-source:24

# apl-source:25
# تبسيط كسر
# apl-source:26
def بسط(بسط_, مقام):
    # apl-source:27
    ق = math.gcd(بسط_, مقام)
    # apl-source:28
    return (بسط_ // ق, مقام // ق)
# apl-source:29

# apl-source:30
print(بسط(18, 24))
# apl-source:31

# apl-source:32
# المضاعف المشترك من القاسم: أ*ب/ق
# apl-source:33
print(12 * 18 // math.gcd(12, 18))
# apl-source:34
