# مثال 2390 — النكرة والمعرفة
# Indefinite and definite
# Demonstrates: شروط، نصوص عربية، قواعد
#
# Run:  python apl.py examples/2390-nakira-marifa.apl

# الاسم بيبقى معرفة بـ"ال" أو بالإضافة أو العلمية.
# غير كده نكرة.

دالة معرفة(اسم):
    لو اسم.startswith("ال"):
        ارجع True
    لو len(اسم.split()) > 1:
        ارجع True
    ارجع False

لكل ا في ["الكتاب", "كتاب", "محمد", "كتاب الطالب"]:
    اطبع(معرفة(ا))
