
# apl-source:1
# مثال 2030 — تقطيع بخطوة واتجاه
# apl-source:2
# Slicing with a step and a direction
# apl-source:3
# Demonstrates: تقطيع، خطوة، عكس، حدود
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2030-slicing-steps.apl
# apl-source:6

# apl-source:7
# التقطيع [من:إلى:خطوة]. الخطوة السالبة بتمشي من الآخر للأول.
# apl-source:8
# الحد الأخير مش داخل، ولو سايب حد فمعناه من الأول أو لآخر.
# apl-source:9

# apl-source:10
نص = "abcdefgh"
# apl-source:11
print(نص[2:5])
# apl-source:12
print(نص[:3], نص[5:])
# apl-source:13
print(نص[::2])
# apl-source:14
print(نص[1::3])
# apl-source:15
print(نص[::-1])
# apl-source:16

# apl-source:17
قائمة = [10, 20, 30, 40, 50]
# apl-source:18
print(قائمة[1:4])
# apl-source:19
print(قائمة[-2:])
# apl-source:20
print(قائمة[::-2])
# apl-source:21

# apl-source:22
# حدود برة الطول مش بتعمل خطأ
# apl-source:23
print(نص[3:100], قائمة[-100:2])
# apl-source:24

# apl-source:25
# التقطيع بيرجع نسخة، فالتعديل عليها مش بيأثر على الأصل
# apl-source:26
جزء = قائمة[:2]
# apl-source:27
جزء.append(99)
# apl-source:28
print(قائمة, جزء)
# apl-source:29
