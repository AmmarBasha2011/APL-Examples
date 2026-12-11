
# apl-source:1
# مثال 2059 — تقليل قائمة لقيمة واحدة
# apl-source:2
# Reduce a list to one value
# apl-source:3
# Demonstrates: reduce، تجميع، دالة بوسيطين
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2059-reduce-product.apl
# apl-source:6

# apl-source:7
# reduce بتاخد أول عنصرين وتطبّق الدالة، وبعدين النتيجة مع اللي بعده،
# apl-source:8
# لحد ما يفضل قيمة واحدة. من غير قيمة ابتدائية، أول عنصر هو البداية.
# apl-source:9

# apl-source:10
from functools import reduce
# apl-source:11

# apl-source:12
print(reduce(lambda أ, ب: أ * ب, [1, 2, 3, 4]))
# apl-source:13
print(reduce(lambda أ, ب: أ + ب, [10, 20, 30]))
# apl-source:14

# apl-source:15
# أكبر عنصر من غير max
# apl-source:16
print(reduce(lambda أ, ب: أ if أ > ب else ب, [3, 9, 2, 7]))
# apl-source:17

# apl-source:18
# بالقيمة الابتدائية، الأول بيتحسب معاها
# apl-source:19
print(reduce(lambda أ, ب: أ + ب, [1, 2, 3], 100))
# apl-source:20

# apl-source:21
# قائمة قوائم، نجمعها كلها في قائمة واحدة
# apl-source:22
print(reduce(lambda أ, ب: أ + ب, [[1, 2], [3], [4, 5]], []))
# apl-source:23

# apl-source:24
# أكتر حرف تكراراً من غير Counter
# apl-source:25
print(reduce(lambda أ, ب: أ if str(أ).count("ا") >= str(ب).count("ا") else ب, ["ا", "ب", "اا"]))
# apl-source:26
