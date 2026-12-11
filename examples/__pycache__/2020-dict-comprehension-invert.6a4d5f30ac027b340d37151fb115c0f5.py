
# apl-source:1
# مثال 2020 — استيعاب قاموس وعكسه
# apl-source:2
# Dict comprehension and inversion
# apl-source:3
# Demonstrates: قاموس، استيعاب، عكس، مفاتيح
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2020-dict-comprehension-invert.apl
# apl-source:6

# apl-source:7
# استيعاب القاموس بيتكتب بالشكل البايثوني {مفتاح: قيمة for ...}.
# apl-source:8
# هنا بنبني قاموس وبنقلبه، وبنفلتر على القيم.
# apl-source:9

# apl-source:10
أسعار = {"كتاب": 40, "قلم": 5, "شنطة": 120}
# apl-source:11

# apl-source:12
# قاموس جديد بقيم مضاعفة
# apl-source:13
مضاعف = {اسم: سعر * 2 for اسم, سعر in أسعار.items()}
# apl-source:14
print(مضاعف)
# apl-source:15

# apl-source:16
# فلترة: الغالي بس
# apl-source:17
غالي = {اسم: سعر for اسم, سعر in أسعار.items() if سعر >= 40}
# apl-source:18
print(غالي)
# apl-source:19

# apl-source:20
# العكس: القيمة تبقى مفتاح
# apl-source:21
مقلوب = {سعر: اسم for اسم, سعر in أسعار.items()}
# apl-source:22
print(مقلوب[120])
# apl-source:23

# apl-source:24
# من قائمة لقاموس: العنصر مفتاح والموضع قيمة
# apl-source:25
كلمات = ["أ", "ب", "ج"]
# apl-source:26
مواضع = {ك: i for i, ك in enumerate(كلمات)}
# apl-source:27
print(مواضع)
# apl-source:28

# apl-source:29
# عدد الحروف في كلمة، بحلقة عادية
# apl-source:30
عدّ = {}
# apl-source:31
for ح in "مدرسة":
    # apl-source:32
    عدّ[ح] = عدّ.get(ح, 0) + 1
# apl-source:33
print(عدّ)
# apl-source:34
