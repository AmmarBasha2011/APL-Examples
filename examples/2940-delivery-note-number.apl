# مثال 2940 — ترقيم إذن التسليم
# Delivery note numbering
# Demonstrates: ترقيم، شحن، تحقق
#
# Run:  python apl.py examples/2940-delivery-note-number.apl

# إذن التسليم بيتفرع من رقم الطلب، والفرع بيتكتب بعد شرطة.

دالة إذن(رقم_الطلب, فرع):
    ارجع str(رقم_الطلب) + "-" + str(فرع)

اطبع(إذن(1042, 1))
اطبع(إذن(1042, 2))
