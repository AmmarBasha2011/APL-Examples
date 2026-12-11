# مثال 2430 — الاستفهام التصديقي
# Yes/no questioning
# Demonstrates: نصوص عربية، شرائح، قواعد
#
# Run:  python apl.py examples/2430-istifham-tasdiqi.apl

# السؤال التصديقي بيتطلب تصديق: "هل حضر أحمد؟"
# جوابه نعم أو لا.

دالة تصديقي(سؤال):
    نص = سؤال.strip()
    لو نص.startswith("هل") أو نص.startswith("أ"):
        ارجع True
    ارجع False

لكل س في ["هل حضر أحمد؟", "أحضر أحمد؟", "من حضر؟"]:
    اطبع(تصديقي(س))
