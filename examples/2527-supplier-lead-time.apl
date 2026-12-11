# مثال 2527 — مدة التوريد
# Supplier lead time
# Demonstrates: تواريخ، طرح، ترتيب
#
# Run:  python apl.py examples/2527-supplier-lead-time.apl

# من تاريخ الطلب لتاريخ الاستلام، وبنرتب الموردين
# بالأسرع.

import datetime

موردون = [("أ", 10), ("ب", 5), ("ج", 14)]

لكل م في sorted(موردون, key=(س) => س[1]):
    اطبع(م[0], م[1], "يوم")

أسرع = sorted(موردون, key=(س) => س[1])[0]
اطبع("الطلب النهاردة يصل:", datetime.date.today() + datetime.timedelta(days=أسرع[1]))
