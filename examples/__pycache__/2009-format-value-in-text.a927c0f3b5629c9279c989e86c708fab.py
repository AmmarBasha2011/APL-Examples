
# apl-source:1
# مثال 2009 — تنسيق القيمة جوه النص بعرض ثابت
# apl-source:2
# Format a value inside a string with a fixed width
# apl-source:3
# Demonstrates: تنسيق داخل النص، محاذاة، نسبة مئوية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2009-format-value-in-text.apl
# apl-source:6

# apl-source:7
# جوه أي نص، {اسم} بيتعوّض بقيمة المتغير من غير f.
# apl-source:8
# ولو بعده : ومواصفة، القيمة بتتنسّق على طول: عرض، محاذاة، أو نسبة.
# apl-source:9

# apl-source:10
سعر = 42
# apl-source:11
نسبة = 0.732
# apl-source:12

# apl-source:13
print(f"السعر: [{سعر:>6}]")
# apl-source:14
print(f"السعر: [{سعر:^6}]")
# apl-source:15
print(f"النسبة: {نسبة:.1%}")
# apl-source:16

# apl-source:17
# الأقواس اللي مش اسم متغير بتفضل زي ما هي
# apl-source:18
print("قاموس فاضي {} ومفتاح {1, 2}")
# apl-source:19

# apl-source:20
# المواصفة بتشتغل جوه نص طويل كمان، ومش محتاجة f
# apl-source:21
صف = f"الصنف: {سعر:>4} | النسبة: {{نسبة:>6.2f}}"
# apl-source:22
print(صف)
# apl-source:23

# apl-source:24
# ولو عايز حساب جوه النص، استخدم f
# apl-source:25
print(f"بعد الضريبة: {سعر * 1.14:.2f}")
# apl-source:26
