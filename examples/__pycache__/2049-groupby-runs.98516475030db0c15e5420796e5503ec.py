
# apl-source:1
# مثال 2049 — ضغط التكرار المتتالي
# apl-source:2
# Run-length encoding with groupby
# apl-source:3
# Demonstrates: groupby، تجميع المتتالي، ضغط
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2049-groupby-runs.apl
# apl-source:6

# apl-source:7
# groupby بتقسّم أي تسلسل لمجموعات متتالية بنفس المفتاح.
# apl-source:8
# لازم المدخل يكون مرتب بالمفتاح لو عايز تجميع كلي.
# apl-source:9

# apl-source:10
from itertools import groupby
# apl-source:11

# apl-source:12
سلسلة = "aaabbbcccd"
# apl-source:13
أزواج = [(k, len(list(g))) for k, g in groupby(سلسلة)]
# apl-source:14
print(أزواج)
# apl-source:15

# apl-source:16
# نفس الحاجة بصيغة أوضح
# apl-source:17
نتيجة = []
# apl-source:18
for حرف, مجموعة in groupby(سلسلة):
    # apl-source:19
    نتيجة.append(حرف + str(len(list(مجموعة))))
# apl-source:20
print("".join(نتيجة))
# apl-source:21

# apl-source:22
# فك الضغط: نكرر كل حرف بعدد المرات
# apl-source:23
مضغوط = [("a", 3), ("b", 2), ("c", 1)]
# apl-source:24
مفكوك = []
# apl-source:25
for حرف, عدد in مضغوط:
    # apl-source:26
    مفكوك.append(حرف * عدد)
# apl-source:27
print("".join(مفكوك))
# apl-source:28

# apl-source:29
# المتتاليات على قائمة أرقام
# apl-source:30
print([(k, list(g)) for k, g in groupby([1, 1, 2, 3, 3, 3])])
# apl-source:31
