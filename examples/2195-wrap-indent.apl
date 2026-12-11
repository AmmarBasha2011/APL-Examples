# مثال 2195 — لف النص بمسافة بادئة
# Wrapping text with an indent
# Demonstrates: textwrap، نصوص، تنسيق
#
# Run:  python apl.py examples/2195-wrap-indent.apl

# الفقرة الطويلة بتتلف عند عرض معين، وكل سطر بياخد
# مسافة بادئة. textwrap بيعمل الاتنين.

import textwrap

نص = "الكتاب على الطاولة والقلم جوه الشنطة والجو جميل النهاردة"
أسطر = textwrap.wrap(نص, width=20)
لكل س في أسطر:
    اطبع("  " + س)
اطبع(len(أسطر), "سطر")
اطبع(textwrap.fill("كلمات قصيرة هنا", width=10))
