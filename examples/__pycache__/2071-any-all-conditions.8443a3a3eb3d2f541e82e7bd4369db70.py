
# apl-source:1
# مثال 2071 — any و all على مولدات
# apl-source:2
# any and all over generators
# apl-source:3
# Demonstrates: any، all، توقف مبكر، شروط
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2071-any-all-conditions.apl
# apl-source:6

# apl-source:7
# any بتوقف عند أول صواب، و all بتوقف عند أول خطأ.
# apl-source:8
# ده بيخليهم أسرع من بناء قائمة كاملة الأول.
# apl-source:9

# apl-source:10
أرقام = [2, 4, 6, 7, 8]
# apl-source:11

# apl-source:12
print(any([ن % 2 == 1 for ن in أرقام]))
# apl-source:13
print(all([ن % 2 == 0 for ن in أرقام]))
# apl-source:14
print(all([ن > 0 for ن in أرقام]))
# apl-source:15

# apl-source:16
# القائمة الفاضية: any خطأ، all صواب
# apl-source:17
print(any([True for _ in []]), all([True for _ in []]))
# apl-source:18

# apl-source:19
# استعلام: هل فيه طالب راسب؟
# apl-source:20
درجات = {"سارة": 90, "علي": 45, "بدر": 70}
# apl-source:21
print(any([د < 50 for د in درجات.values()]))
# apl-source:22

# apl-source:23
# هل كل الطلاب فوق 40؟
# apl-source:24
print(all([د >= 40 for د in درجات.values()]))
# apl-source:25

# apl-source:26
# التوقف المبكر: الدالة دي بتتنفذ لعدد محدود من المرات
# apl-source:27
نداءات = []
# apl-source:28
def فحص(ن):
    # apl-source:29
    نداءات.append(ن)
    # apl-source:30
    return ن > 2
# apl-source:31

# apl-source:32
print(any([فحص(ن) for ن in [1, 2, 3, 4, 5]]))
# apl-source:33
print(نداءات)
# apl-source:34
