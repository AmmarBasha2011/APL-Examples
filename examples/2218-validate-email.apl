# مثال 2218 — فحص شكل الإيميل
# Checking an email's shape
# Demonstrates: شروط، split، نصوص
#
# Run:  python apl.py examples/2218-validate-email.apl

# الفحص ده شكلي بس: علامة @ واحدة، وحاجة قبلها،
# ونقطة بعدها في الدومين. مش بديل عن إرسال رسالة تأكيد.

دالة صحيح(إيميل):
    لو إيميل.count("@") != 1:
        ارجع False
    أجزاء = إيميل.split("@")
    لو len(أجزاء[0]) == 0:
        ارجع False
    دومين = أجزاء[1]
    لو "." not in دومين:
        ارجع False
    لو دومين.startswith(".") أو دومين.endswith("."):
        ارجع False
    ارجع " " not in إيميل

لكل هـ في ["sara@example.com", "ali@test", "bad@@x.com", "@x.com", "a b@x.com"]:
    اطبع(هـ, "→", صحيح(هـ))
