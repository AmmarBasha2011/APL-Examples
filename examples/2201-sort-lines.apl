# مثال 2201 — ترتيب سطور ملف
# Sorting the lines of a text
# Demonstrates: تقسيم، ترتيب، جمع
#
# Run:  python apl.py examples/2201-sort-lines.apl

# بنقسم على السطر الجديد ونرتب، وبعدين نرجع نلزق.
# السطور الفاضية بتتشال قبل الترتيب.

دالة رتّب(نص):
    أسطر = [س.strip() لكل س في نص.split("\n") لو len(س.strip()) > 0]
    ارجع "\n".join(sorted(أسطر))

اطبع(رتّب("ب\nج\nأ"))
اطبع(رتّب("ثاني\nأول\nثالث"))
