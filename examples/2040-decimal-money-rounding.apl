# مثال 2040 — تقريب فلوس بعشري دقيق
# Round money with Decimal
# Demonstrates: Decimal، quantize، ROUND_HALF_UP
#
# Run:  python apl.py examples/2040-decimal-money-rounding.apl

# float بيخزن 0.1 تقريبياً، فالجمع بيطلع فروق صغيرة.
# Decimal بيخزن الرقم العشري زي ما هو، ومعاه طريقة التقريب اللي تختارها.

استورد decimal
من decimal استورد Decimal

اطبع(0.1 + 0.2)
اطبع(Decimal("0.1") + Decimal("0.2"))

# التقريب النقدي: منزلتين، والنصف لفوق
دالة قرّب_فلوس(مبلغ):
    ارجع مبلغ.quantize(Decimal("0.01"), rounding=decimal.ROUND_HALF_UP)

اطبع(قرّب_فلوس(Decimal("2.675")))
اطبع(قرّب_فلوس(Decimal("10.005")))

# الضريبة على مبلغ، وبعدين التقريب
دالة بالضريبة(مبلغ, نسبة):
    ارجع قرّب_فلوس(مبلغ * (1 + Decimal(نص(نسبة))))

اطبع(بالضريبة(Decimal("199.99"), "0.14"))

# المقارنة بتشتغل بالضبط
اطبع(Decimal("0.1") + Decimal("0.2") == Decimal("0.3"))
