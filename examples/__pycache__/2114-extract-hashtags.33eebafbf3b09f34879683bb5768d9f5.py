
# apl-source:1
# مثال 2114 — استخراج الهاشتاجات والإشارات
# apl-source:2
# Extract hashtags and mentions
# apl-source:3
# Demonstrates: re، findall، منشن
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2114-extract-hashtags.apl
# apl-source:6

# apl-source:7
# الهاشتاج بيبدأ بـ# وبعده حروف أو أرقام، والإشارة بـ@.
# apl-source:8
# findall بترجعهم كلهم، ومجموعة بتشيل التكرار.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
منشور = "جربت #APL النهاردة مع @sara و @ali، و #APL أحلى من #بايثون بكتير"
# apl-source:13

# apl-source:14
هاشتاجات = re.findall(r"#[\w\u0600-\u06FF]+", منشور)
# apl-source:15
إشارات = re.findall(r"@\w+", منشور)
# apl-source:16

# apl-source:17
print(هاشتاجات)
# apl-source:18
print(إشارات)
# apl-source:19

# apl-source:20
# من غير العلامة
# apl-source:21
print([ه[1:] for ه in هاشتاجات])
# apl-source:22

# apl-source:23
# بدون تكرار
# apl-source:24
print(sorted(set(هاشتاجات)))
# apl-source:25

# apl-source:26
# عدد مرات كل هاشتاج
# apl-source:27
عدّ = {}
# apl-source:28
for ه in هاشتاجات:
    # apl-source:29
    عدّ[ه] = عدّ.get(ه, 0) + 1
# apl-source:30
print(عدّ)
# apl-source:31

# apl-source:32
# النص من غير الإشارات
# apl-source:33
print(re.sub(r"@\w+", "", منشور).strip())
# apl-source:34
