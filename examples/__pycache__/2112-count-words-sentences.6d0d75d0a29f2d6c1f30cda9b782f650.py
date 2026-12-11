
# apl-source:1
# مثال 2112 — عد الكلمات والجمل
# apl-source:2
# Count words and sentences
# apl-source:3
# Demonstrates: تقسيم، عد، علامات ترقيم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2112-count-words-sentences.apl
# apl-source:6

# apl-source:7
# الجمل بتتفصل بعلامات الترقيم، والكلمات بالمسافات.
# apl-source:8
# المتوسط بيربط الاتنين: كام كلمة في الجملة في المتوسط.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
نص = "APL لغة عربية. بتترجم لبايثون! هل جربتها؟ أنا جربتها."
# apl-source:13

# apl-source:14
كلمات = نص.split()
# apl-source:15
جمل = [ج for ج in re.split(r"[.!?؟]+", نص) if ج.strip() != ""]
# apl-source:16

# apl-source:17
print("كلمات:", len(كلمات))
# apl-source:18
print("جمل:", len(جمل))
# apl-source:19
print("متوسط الكلمات في الجملة:", round(len(كلمات) / len(جمل), 1))
# apl-source:20

# apl-source:21
# أطول جملة
# apl-source:22
print(max(جمل, key=lambda ج: len(ج.split())).strip())
# apl-source:23

# apl-source:24
# عدد الحروف من غير مسافات
# apl-source:25
print(len([ح for ح in نص if not ح.isspace()]))
# apl-source:26

# apl-source:27
# الكلمات الفريدة
# apl-source:28
print(len(set(كلمات)))
# apl-source:29
