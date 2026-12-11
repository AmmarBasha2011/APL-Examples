# مثال 2512 — ياء المخاطبة
# The feminine address yaa
# Demonstrates: نصوص عربية، شرائح، صرف
#
# Run:  python apl.py examples/2512-yaa-mukhataba.apl

# ياء المخاطبة بتتصل بالفعل للمؤنثة: تكتبين.

دالة مخاطبة(فعل):
    لو فعل.endswith("ين"):
        ارجع True
    ارجع False

لكل ف في ["تكتبين", "يكتب"]:
    اطبع(مخاطبة(ف))
