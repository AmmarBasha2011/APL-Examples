
# apl-source:1
# مثال 2021 — دالة سهم صغيرة
# apl-source:2
# Arrow lambda
# apl-source:3
# Demonstrates: دالة سهم، لامبدا، ترتيب بمفتاح
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2021-arrow-lambda.apl
# apl-source:6

# apl-source:7
# (س) => س * 2 هي دالة صغيرة في سطر.
# apl-source:8
# أكتر استخدام ليها مفتاح ترتيب أو فلتر.
# apl-source:9

# apl-source:10
مضاعف = lambda س: س * 2
# apl-source:11
print(مضاعف(4))
# apl-source:12

# apl-source:13
جمع = lambda أ, ب: أ + ب
# apl-source:14
print(جمع(3, 5))
# apl-source:15

# apl-source:16
# مفتاح ترتيب: الأقصر الأول
# apl-source:17
كلمات = ["قلم", "مدرسة", "بيت"]
# apl-source:18
print(sorted(كلمات, key=lambda ك: len(ك)))
# apl-source:19

# apl-source:20
# فلتر وتحويل
# apl-source:21
أرقام = [1, 2, 3, 4, 5, 6]
# apl-source:22
print(list(filter(lambda ن: ن % 2 == 1, أرقام)))
# apl-source:23
print(list(map(lambda ن: ن + 10, أرقام)))
# apl-source:24

# apl-source:25
# الدالة السهم مش بتاخد اسم، فبتستخدم مرة واحدة في مكانها
# apl-source:26
print(sorted([(2, "ب"), (1, "أ")], key=lambda ز: ز[0]))
# apl-source:27

# apl-source:28
# الشكل البايثوني شغال برضه
# apl-source:29
print(sorted(كلمات, key=lambda ك: len(ك)))
# apl-source:30
