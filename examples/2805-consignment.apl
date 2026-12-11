# مثال 2805 — تسوية الأمانة
# Consignment settlement
# Demonstrates: مخزون، تسوية، موردين
#
# Run:  python apl.py examples/2805-consignment-settlement.apl

# المورد بيتحاسب على المتباع بس، والباقي بيرجع.

دالة تسوية(مستلم, متباع, سعر):
    ارجع (round(متباع * سعر, 2), مستلم - متباع)

اطبع("تسوية:", تسوية(100, 70, 25))
