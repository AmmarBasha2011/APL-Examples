
# apl-source:1
# مثال 2093 — نص إلى قائمة كلمات
# apl-source:2
# Split text into words
# apl-source:3
# Demonstrates: تقسيم، تنظيف، عد
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2093-split-words-clean.apl
# apl-source:6

# apl-source:7
# التقسيم على المسافة بيسيب كلمات فاضية لو فيه مسافات متكررة.
# apl-source:8
# الحل: تقسيم من غير وسيط، وبعدين تقليم علامات الترقيم.
# apl-source:9

# apl-source:10
جملة = "  APL   لغة  عربية،  بتترجم   لبايثون.  "
# apl-source:11
print(جملة.split(" "))
# apl-source:12
print(جملة.split())
# apl-source:13

# apl-source:14
كلمات = [ك.strip("،.") for ك in جملة.split() if ك != ""]
# apl-source:15
print(كلمات)
# apl-source:16
print("عدد الكلمات:", len(كلمات))
# apl-source:17

# apl-source:18
# إعادة بناء الجملة بمسافة واحدة
# apl-source:19
print(" ".join(كلمات))
# apl-source:20

# apl-source:21
# أطول كلمة
# apl-source:22
print(max(كلمات, key=lambda ك: len(ك)))
# apl-source:23

# apl-source:24
# الكلمات المرتبة أبجدياً
# apl-source:25
print(sorted(كلمات))
# apl-source:26
