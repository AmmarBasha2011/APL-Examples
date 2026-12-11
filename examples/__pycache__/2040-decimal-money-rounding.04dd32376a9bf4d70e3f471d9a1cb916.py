
# apl-source:1
# مثال 2040 — تقريب فلوس بعشري دقيق
# apl-source:2
# Round money with Decimal
# apl-source:3
# Demonstrates: Decimal، quantize، ROUND_HALF_UP
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2040-decimal-money-rounding.apl
# apl-source:6

# apl-source:7
# float بيخزن 0.1 تقريبياً، فالجمع بيطلع فروق صغيرة.
# apl-source:8
# Decimal بيخزن الرقم العشري زي ما هو، ومعاه طريقة التقريب اللي تختارها.
# apl-source:9

# apl-source:10
import decimal
# apl-source:11
from decimal import Decimal
# apl-source:12

# apl-source:13
print(0.30000000000000004)
# apl-source:14
print(Decimal("0.1") + Decimal("0.2"))
# apl-source:15

# apl-source:16
# التقريب النقدي: منزلتين، والنصف لفوق
# apl-source:17
def قرّب_فلوس(مبلغ):
    # apl-source:18
    return مبلغ.quantize(Decimal("0.01"), rounding=decimal.ROUND_HALF_UP)
# apl-source:19

# apl-source:20
print(قرّب_فلوس(Decimal("2.675")))
# apl-source:21
print(قرّب_فلوس(Decimal("10.005")))
# apl-source:22

# apl-source:23
# الضريبة على مبلغ، وبعدين التقريب
# apl-source:24
def بالضريبة(مبلغ, نسبة):
    # apl-source:25
    return قرّب_فلوس(مبلغ * (1 + Decimal(str(نسبة))))
# apl-source:26

# apl-source:27
print(بالضريبة(Decimal("199.99"), "0.14"))
# apl-source:28

# apl-source:29
# المقارنة بتشتغل بالضبط
# apl-source:30
print(Decimal("0.1") + Decimal("0.2") == Decimal("0.3"))
# apl-source:31
