
# apl-source:1
# مثال 2035 — تبديل مكان مجموعتين
# apl-source:2
# Swap two groups in a substitution
# apl-source:3
# Demonstrates: re.sub، مجموعات، مرجع خلفي
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2035-regex-backreference-swap.apl
# apl-source:6

# apl-source:7
# بين قوسين في النمط بتعمل مجموعة، و \1 \2 بيرجعوا محتواها في الاستبدال.
# apl-source:8
# ده بيحول "الاسم الأول" لـ "الاسم الثاني" من غير تقسيم يدوي.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
def اقلب_الاسم(نص):
    # apl-source:13
    return re.sub(r"(\w+)\s+(\w+)", r"\2 \1", نص)
# apl-source:14

# apl-source:15
print(اقلب_الاسم("Ahmed Ali"))
# apl-source:16
print(اقلب_الاسم("سارة محمد"))
# apl-source:17

# apl-source:18
# تحويل تاريخ من سنة-شهر-يوم لـ يوم/شهر/سنة
# apl-source:19
print(re.sub(r"(\d{4})-(\d{2})-(\d{2})", r"\3/\2/\1", "2026-12-11"))
# apl-source:20

# apl-source:21
# تغليف كل رقم بين قوسين
# apl-source:22
print(re.sub(r"(\d+)", r"(\1)", "عندي 3 كتب و 12 قلم"))
# apl-source:23

# apl-source:24
# الاستبدال بدالة: بتاخد كائن المطابقة وترجع النص
# apl-source:25
print(re.sub(r"\d+", lambda م: str(int(م.group()) * 2), "1 و 10 و 100"))
# apl-source:26
