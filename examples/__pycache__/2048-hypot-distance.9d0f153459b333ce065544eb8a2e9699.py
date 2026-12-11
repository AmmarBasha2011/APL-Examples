
# apl-source:1
# مثال 2048 — المسافة بين نقطتين
# apl-source:2
# Distance between two points
# apl-source:3
# Demonstrates: hypot، dist، أبعاد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2048-hypot-distance.apl
# apl-source:6

# apl-source:7
# hypot بتحسب وتر المثلث القائم من غير ما تحسب المربعات بنفسك،
# apl-source:8
# وبتتفادى الطفح في الأرقام الكبيرة. dist بتشتغل على أي عدد أبعاد.
# apl-source:9

# apl-source:10
import math
# apl-source:11

# apl-source:12
print(math.hypot(3, 4))
# apl-source:13
print(math.hypot(5, 12))
# apl-source:14
print(math.sqrt(3 ** 2 + 4 ** 2))
# apl-source:15

# apl-source:16
# بين نقطتين في بعدين
# apl-source:17
print(math.dist((1, 2), (4, 6)))
# apl-source:18

# apl-source:19
# وفي تلات أبعاد
# apl-source:20
print(math.dist((0, 0, 0), (1, 2, 2)))
# apl-source:21

# apl-source:22
# hypot بتاخد أي عدد من الوسائط
# apl-source:23
print(math.hypot(1, 2, 2))
# apl-source:24

# apl-source:25
# مسافة على شبكة بمشي فيها أفقي ورأسي بس (مسافة مانهاتن)
# apl-source:26
def مانهاتن(أ, ب):
    # apl-source:27
    return abs(أ[0] - ب[0]) + abs(أ[1] - ب[1])
# apl-source:28

# apl-source:29
print(مانهاتن((1, 2), (4, 6)))
# apl-source:30
