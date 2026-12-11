
# apl-source:1
# مثال 2011 — أرقام هندية جوه الكود
# apl-source:2
# Arabic-Indic digits in source code
# apl-source:3
# Demonstrates: أرقام عربية، حساب، مقارنة
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2011-arabic-indic-literals-arithmetic.apl
# apl-source:6

# apl-source:7
# الأرقام الهندية (٣ ٤ ٥) أرقام حقيقية جوه الكود، مش نص.
# apl-source:8
# ٣ + ٢ = 5، وبتتستخدم في أي مكان رقم بيتستخدم فيه.
# apl-source:9

# apl-source:10
print(5)
# apl-source:11
print(56)
# apl-source:12
print(3, 1)
# apl-source:13

# apl-source:14
def ضعف(ن):
    # apl-source:15
    return ن * 2
# apl-source:16

# apl-source:17
print(ضعف(5))
# apl-source:18

# apl-source:19
# في النص بتفضل زي ما هي، مش بتتحول لرقم
# apl-source:20
print("الرقم اللي في النص: ٣")
# apl-source:21

# apl-source:22
# والمقارنة بين الشكلين بتشتغل لأن الاتنين نفس القيمة
# apl-source:23
if 3 == 3:
    # apl-source:24
    print("نفس الرقم")
# apl-source:25

# apl-source:26
مجموع = sum([1, 2, 3, 4])
# apl-source:27
print("المجموع:", مجموع)
# apl-source:28
