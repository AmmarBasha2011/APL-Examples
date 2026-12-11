# مثال 2510 — ألف الاثنين
# The dual alif
# Demonstrates: نصوص عربية، شرائح، صرف
#
# Run:  python apl.py examples/2510-alif-ithnayn.apl

# ألف الاثنين بتتصل بالفعل للفاعل المثنى: ذهبا.

دالة مثنى(فعل):
    لو فعل.endswith("ا"):
        ارجع True
    ارجع False

لكل ف في ["ذهب", "ذهبا"]:
    اطبع(مثنى(ف))
