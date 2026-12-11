
# apl-source:1
# مثال 2074 — دمج قواميس
# apl-source:2
# Merge dictionaries
# apl-source:3
# Demonstrates: |، **، تعارض المفاتيح
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2074-merge-dicts.apl
# apl-source:6

# apl-source:7
# | بترجع قاموس جديد فيه الاتنين، واليمين بيكسب عند تعارض المفتاح.
# apl-source:8
# {**أ, **ب} نفس النتيجة.
# apl-source:9

# apl-source:10
أ = {"كتاب": 40, "قلم": 5}
# apl-source:11
ب = {"قلم": 7, "شنطة": 120}
# apl-source:12

# apl-source:13
print(أ | ب)
# apl-source:14
print(ب | أ)
# apl-source:15
print({**أ, **ب})
# apl-source:16

# apl-source:17
# الأصل ما بيتغيرش
# apl-source:18
print(أ, ب)
# apl-source:19

# apl-source:20
# تحديث قاموس موجود
# apl-source:21
ج = dict(أ)
# apl-source:22
ج.update(ب)
# apl-source:23
print(ج)
# apl-source:24

# apl-source:25
# مجموع قيمتين لنفس المفتاح، بدل ما واحدة تكسب
# apl-source:26
د = {"كتاب": 1}
# apl-source:27
هـ = {"كتاب": 2}
# apl-source:28
مجموع = {مفتاح: د.get(مفتاح, 0) + هـ.get(مفتاح, 0) for مفتاح in set(list(د) + list(هـ))}
# apl-source:29
print(مجموع)
# apl-source:30
