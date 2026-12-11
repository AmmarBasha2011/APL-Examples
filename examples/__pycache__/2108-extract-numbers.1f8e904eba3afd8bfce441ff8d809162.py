
# apl-source:1
# مثال 2108 — استخراج الأرقام من نص
# apl-source:2
# Pull the numbers out of a text
# apl-source:3
# Demonstrates: re.findall، تحويل، مجموع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2108-extract-numbers.apl
# apl-source:6

# apl-source:7
# findall بترجع كل المطابقات كنصوص، فبنحولها لأرقام قبل الحساب.
# apl-source:8
# النمط r"\d+" بيلقط كل سلسلة أرقام.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
نص = "اشتريت 3 كتب بـ 120 جنيه، وبعت 2 بـ 45.5 جنيه"
# apl-source:13
أرقام = re.findall(r"\d+\.?\d*", نص)
# apl-source:14
print(أرقام)
# apl-source:15
print([float(ر) for ر in أرقام])
# apl-source:16
print(sum([float(ر) for ر in أرقام]))
# apl-source:17

# apl-source:18
# الأعداد الصحيحة بس
# apl-source:19
print([int(ر) for ر in re.findall(r"\d+", نص)])
# apl-source:20

# apl-source:21
# الأرقام اللي بعد كلمة معينة
# apl-source:22
print(re.findall(r"بـ (\d+\.?\d*)", نص))
# apl-source:23

# apl-source:24
# الأرقام السالبة كمان
# apl-source:25
print(re.findall(r"-?\d+", "درجات: 5 و -3 و 12"))
# apl-source:26

# apl-source:27
# متوسط الأرقام المستخرجة
# apl-source:28
أرقام_ = [float(ر) for ر in أرقام]
# apl-source:29
print(round(sum(أرقام_) / len(أرقام_), 2))
# apl-source:30
