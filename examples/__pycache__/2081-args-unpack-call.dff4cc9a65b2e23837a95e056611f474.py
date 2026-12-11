
# apl-source:1
# مثال 2081 — تفكيك الوسائط عند النداء
# apl-source:2
# Unpacking arguments at the call
# apl-source:3
# Demonstrates: *، **، تمرير قوائم وقواميس
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2081-args-unpack-call.apl
# apl-source:6

# apl-source:7
# نجمة قبل القائمة بتفكها وسائط موضعية، ونجمتين قبل القاموس بتفكه وسائط مسمّاة.
# apl-source:8

# apl-source:9
def مسافة(س1, ص1, س2, ص2):
    # apl-source:10
    return ((س2 - س1) ** 2 + (ص2 - ص1) ** 2) ** 0.5
# apl-source:11

# apl-source:12
نقطة1 = (0, 0)
# apl-source:13
نقطة2 = (3, 4)
# apl-source:14

# apl-source:15
# من غير تفكيك
# apl-source:16
print(مسافة(0, 0, 3, 4))
# apl-source:17

# apl-source:18
# بتفكيك مجموعتين
# apl-source:19
print(مسافة(*نقطة1, *نقطة2))
# apl-source:20

# apl-source:21
# بقاموس مسمّى
# apl-source:22
إحداثيات = {"س1": 0, "ص1": 0, "س2": 3, "ص2": 4}
# apl-source:23
print(مسافة(**إحداثيات))
# apl-source:24

# apl-source:25
# دالة بتاخد أي عدد من الوسائط
# apl-source:26
def مجموع(*أعداد):
    # apl-source:27
    return sum(أعداد)
# apl-source:28

# apl-source:29
قائمة = [1, 2, 3, 4]
# apl-source:30
print(مجموع(*قائمة), مجموع(1, 2))
# apl-source:31

# apl-source:32
# نفس الفكرة مع max و print
# apl-source:33
print(max(*[5, 9, 2]))
# apl-source:34
print("أ", "ب", "ج", sep="-")
# apl-source:35
