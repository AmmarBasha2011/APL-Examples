# مثال 2692 — موافقة الرحلة
# Consent for a school trip
# Demonstrates: مدرسة، نماذج، تحقق
#
# Run:  python apl.py examples/2692-trip-consent.apl

# الطالب مايطلعش الرحلة غير بموافقة موقعة وتليفون للطوارئ ومبلغ مدفوع.

طلاب = [("سارة", True, True, True), ("عمر", True, False, True), ("ليلى", True, True, False)]

دالة ناقص(ط):
    ن = []
    لو ط[1] == False:
        ن.append("موافقة")
    لو ط[2] == False:
        ن.append("تليفون طوارئ")
    لو ط[3] == False:
        ن.append("المبلغ")
    ارجع ن

لكل ط في طلاب:
    نق = ناقص(ط)
    لو طول(نق) == 0:
        اطبع(ط[0], "جاهز")
    وإلا:
        اطبع(ط[0], "ناقص:", نق)
