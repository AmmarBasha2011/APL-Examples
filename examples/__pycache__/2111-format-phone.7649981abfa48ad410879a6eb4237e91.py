
# apl-source:1
# مثال 2111 — تنسيق رقم هاتف لمجموعات
# apl-source:2
# Format a phone number into groups
# apl-source:3
# Demonstrates: تقطيع، ضم، عرض
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2111-format-phone.apl
# apl-source:6

# apl-source:7
# التنسيق بيقسم الرقم لمجموعات بمسافات أو شرطات،
# apl-source:8
# وبيشتغل على أي طول لو قسمته بأطوال المجموعات.
# apl-source:9

# apl-source:10
def قسّم(نص, أطوال, فاصل=" "):
    # apl-source:11
    أجزاء = []
    # apl-source:12
    موضع = 0
    # apl-source:13
    for طول_ in أطوال:
        # apl-source:14
        أجزاء.append(نص[موضع:موضع + طول_])
        # apl-source:15
        موضع += طول_
    # apl-source:16
    if موضع < len(نص):
        # apl-source:17
        أجزاء.append(نص[موضع:])
    # apl-source:18
    return فاصل.join([ج for ج in أجزاء if ج != ""])
# apl-source:19

# apl-source:20
print(قسّم("01096730619", [3, 4, 4]))
# apl-source:21
print(قسّم("01096730619", [3, 4, 4], "-"))
# apl-source:22
print(قسّم("202612345678", [4, 4, 4]))
# apl-source:23

# apl-source:24
# بطاقة برقم طويل
# apl-source:25
print(قسّم("1234567890123456", [4, 4, 4, 4]))
# apl-source:26

# apl-source:27
# من غير ما تقطع: أضف المسافة كل 3 من اليمين
# apl-source:28
def مجموعات_يمين(نص, حجم=3):
    # apl-source:29
    أجزاء = [نص[max(0, ب - حجم):ب] for ب in range(len(نص), 0, -حجم)]
    # apl-source:30
    return " ".join(أجزاء[::-1])
# apl-source:31

# apl-source:32
print(مجموعات_يمين("1234567"))
# apl-source:33
