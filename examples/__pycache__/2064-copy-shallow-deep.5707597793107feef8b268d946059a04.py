import copy
import copy

# apl-source:1
# مثال 2064 — نسخة سطحية ونسخة عميقة
# apl-source:2
# Shallow and deep copies
# apl-source:3
# Demonstrates: copy، deepcopy، قوائم جوه قوائم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2064-copy-shallow-deep.apl
# apl-source:6

# apl-source:7
# النسخة السطحية بتنسخ القائمة الخارجية بس، فالقوايم اللي جواها مشتركة.
# apl-source:8
# النسخة العميقة بتنسخ كل حاجة جوه بعضها.
# apl-source:9

# apl-source:10
import copy
# apl-source:11

# apl-source:12
الأصل = [[1, 2], [3, 4]]
# apl-source:13
سطحية = copy.copy(الأصل)
# apl-source:14
عميقة = copy.deepcopy(الأصل)
# apl-source:15

# apl-source:16
سطحية[0].append(99)
# apl-source:17
print(الأصل, سطحية)
# apl-source:18
print(عميقة)
# apl-source:19

# apl-source:20
# تغيير عنصر في المستوى الأول مش بيأثر على النسخة السطحية
# apl-source:21
سطحية[1] = ["جديد"]
# apl-source:22
print(الأصل, سطحية)
# apl-source:23

# apl-source:24
# القائمة البسيطة: النسخة السطحية كفاية
# apl-source:25
أ = [1, 2, 3]
# apl-source:26
ب = a_copy = copy.copy(أ)
# apl-source:27
ب.append(4)
# apl-source:28
print(أ, ب)
# apl-source:29

# apl-source:30
# نفس الشيء بالقاموس
# apl-source:31
م = {"أرقام": [1, 2]}
# apl-source:32
سطحي = copy.copy(م)
# apl-source:33
سطحي["أرقام"].append(3)
# apl-source:34
print(م)
# apl-source:35
