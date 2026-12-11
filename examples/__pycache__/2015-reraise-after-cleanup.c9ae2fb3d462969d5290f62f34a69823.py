
# apl-source:1
# مثال 2015 — إعادة رفع الخطأ بعد التنظيف
# apl-source:2
# Re-raise after cleanup
# apl-source:3
# Demonstrates: حاول، امسك، أخيراً، ارفع
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2015-reraise-after-cleanup.apl
# apl-source:6

# apl-source:7
# ارفع لوحده جوه امسك بيرفع نفس الخطأ اللي اتسمك.
# apl-source:8
# ده مفيد لما تعمل حاجة (تسجيل أو تنظيف) وتسيب الخطأ يكمل طريقه.
# apl-source:9

# apl-source:10
def اقرأ_إعداد(نص):
    # apl-source:11
    try:
        # apl-source:12
        return int(نص)
    # apl-source:13
    except ValueError:
        # apl-source:14
        print("الإعداد مش رقم، هسيبه يطلع")
        # apl-source:15
        raise
# apl-source:16

# apl-source:17
print(اقرأ_إعداد("42"))
# apl-source:18

# apl-source:19
try:
    # apl-source:20
    اقرأ_إعداد("abc")
# apl-source:21
except ValueError as هـ:
    # apl-source:22
    print("وصل للأصل:", type(هـ).__name__)
# apl-source:23

# apl-source:24
# أخيراً بتشتغل في الحالتين
# apl-source:25
def جرّب():
    # apl-source:26
    try:
        # apl-source:27
        return "نجح"
    # apl-source:28
    finally:
        # apl-source:29
        print("أخيراً اتنفذت")
# apl-source:30

# apl-source:31
print(جرّب())
# apl-source:32
