
# apl-source:1
# مثال 2117 — عد الحروف المختلفة
# apl-source:2
# Count the distinct letters
# apl-source:3
# Demonstrates: مصفوفة، عد، ترتيب بالتكرار
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2117-distinct-letters.apl
# apl-source:6

# apl-source:7
# مجموعة الحروف بتشيل التكرار، وطولها بيقول كم حرف مختلف.
# apl-source:8
# والقاموس بيقول كل حرف اتكرر كام مرة.
# apl-source:9

# apl-source:10
كلمة = "البرمجة"
# apl-source:11
حروف = [ح for ح in كلمة]
# apl-source:12
print(حروف)
# apl-source:13
print(len(حروف), len(set(حروف)))
# apl-source:14

# apl-source:15
عدّ = {}
# apl-source:16
for ح in كلمة:
    # apl-source:17
    عدّ[ح] = عدّ.get(ح, 0) + 1
# apl-source:18
print(عدّ)
# apl-source:19

# apl-source:20
# الحروف اللي اتكررت
# apl-source:21
print([ح for ح, ن in عدّ.items() if ن > 1])
# apl-source:22

# apl-source:23
# ترتيب بالتكرار ثم بالحرف
# apl-source:24
print(sorted(عدّ.items(), key=lambda ز: (-ز[1], ز[0])))
# apl-source:25

# apl-source:26
# حروف مش موجودة في الكلمة
# apl-source:27
الأبجدية = "ابتثجحخدذرزسشصضطظعغفقكلمنهوي"
# apl-source:28
print([ح for ح in الأبجدية if ح not in كلمة])
# apl-source:29
