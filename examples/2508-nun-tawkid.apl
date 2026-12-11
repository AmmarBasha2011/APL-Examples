# مثال 2508 — نون التوكيد
# The nun of emphasis
# Demonstrates: شروط، نصوص عربية، صرف
#
# Run:  python apl.py examples/2508-nun-tawkid.apl

# نون التوكيد بتيجي في آخر الفعل: لأذهبن.
# خفيفة أو ثقيلة.

دالة مؤكد(فعل):
    لو فعل.endswith("ن") و len(فعل) > 4:
        ارجع True
    ارجع False

لكل ف في ["لأذهبن", "يذهب"]:
    اطبع(مؤكد(ف))
