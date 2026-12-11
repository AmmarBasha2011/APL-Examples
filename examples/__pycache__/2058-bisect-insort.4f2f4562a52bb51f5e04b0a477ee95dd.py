
# apl-source:1
# مثال 2058 — إدراج في قائمة مرتبة
# apl-source:2
# Insert into a sorted list
# apl-source:3
# Demonstrates: insort، bisect_left، موضع الإدراج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2058-bisect-insort.apl
# apl-source:6

# apl-source:7
# insort بتدخل العنصر في مكانه في قائمة مرتبة من غير ترتيب كامل.
# apl-source:8
# bisect_left بتقولك الموضع اللي العنصر يتدخل فيه.
# apl-source:9

# apl-source:10
from bisect import insort, bisect_left, bisect_right
# apl-source:11

# apl-source:12
درجات = [60, 70, 80, 90]
# apl-source:13
insort(درجات, 75)
# apl-source:14
print(درجات)
# apl-source:15
insort(درجات, 55)
# apl-source:16
print(درجات)
# apl-source:17

# apl-source:18
# الموضع المتوقع لرقم قبل الإدراج
# apl-source:19
print(bisect_left([10, 20, 30], 20), bisect_right([10, 20, 30], 20))
# apl-source:20

# apl-source:21
# تصنيف الدرجة بحسب حدود مرتبة
# apl-source:22
حدود = [50, 65, 80, 90]
# apl-source:23
def تقدير(درجة):
    # apl-source:24
    return ["راسب", "مقبول", "جيد", "جيد جداً", "ممتاز"][bisect_left(حدود, درجة)]
# apl-source:25

# apl-source:26
for د in [40, 50, 70, 85, 95]:
    # apl-source:27
    print(د, تقدير(د))
# apl-source:28

# apl-source:29
# إدراج مجموعة على الترتيب
# apl-source:30
أرقام = []
# apl-source:31
for ن in [5, 1, 4, 2]:
    # apl-source:32
    insort(أرقام, ن)
# apl-source:33
print(أرقام)
# apl-source:34
