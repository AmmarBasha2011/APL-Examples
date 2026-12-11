
# apl-source:1
# مثال 2025 — تعداد حالات الطلب
# apl-source:2
# Enum of order states
# apl-source:3
# Demonstrates: Enum، تعداد، مقارنة بالاسم
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2025-enum-order-status.apl
# apl-source:6

# apl-source:7
# Enum بيدي أسماء ثابتة لحالات محدودة، بدل نصوص حرة بتتكتب غلط.
# apl-source:8
# القيمة جواها .name و .value، والمقارنة بتشتغل بالهوية.
# apl-source:9

# apl-source:10
from enum import Enum
# apl-source:11

# apl-source:12
class حالة_طلب(Enum):
    # apl-source:13
    جديد = 1
    # apl-source:14
    مدفوع = 2
    # apl-source:15
    اتشحن = 3
    # apl-source:16
    اتسلم = 4
# apl-source:17

# apl-source:18
حالة = حالة_طلب.مدفوع
# apl-source:19
print(حالة, حالة.name, حالة.value)
# apl-source:20

# apl-source:21
# الانتقال المسموح بعد كل حالة
# apl-source:22
التالي = {
    # apl-source:23
    حالة_طلب.جديد: حالة_طلب.مدفوع,
    # apl-source:24
    حالة_طلب.مدفوع: حالة_طلب.اتشحن,
    # apl-source:25
    حالة_طلب.اتشحن: حالة_طلب.اتسلم,
# apl-source:26
}
# apl-source:27

# apl-source:28
print(التالي[حالة])
# apl-source:29

# apl-source:30
# المقارنة بالاسم، والتحويل من قيمة
# apl-source:31
print(حالة == حالة_طلب.مدفوع, حالة_طلب(3))
# apl-source:32

# apl-source:33
# الحالات كلها بالترتيب
# apl-source:34
print([ح.name for ح in حالة_طلب])
# apl-source:35
