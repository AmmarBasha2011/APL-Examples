# مثال 2336 — ترقيم الأسطر
# Numbering lines
# Demonstrates: تقسيم، حلقات، تنسيق
#
# Run:  python apl.py examples/2336-line-numbers.apl

# ترقيم الأسطر بيسهّل الإشارة لسطر معين.
# بنرقم بعرض ثابت عشان الأعمدة تصطف.

نص = "أول سطر\nثاني سطر\nثالث سطر"

أسطر = نص.split("\n")
لكل i في range(len(أسطر)):
    اطبع(str(i + 1).rjust(3), "|", أسطر[i])
