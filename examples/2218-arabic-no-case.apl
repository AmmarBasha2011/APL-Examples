# مثال 2218 — العربي مالهوش حالة حروف
# Arabic has no letter case
# Demonstrates: upper، lower، نصوص عربية
#
# Run:  python apl.py examples/2218-arabic-no-case.apl

# upper() و lower() بيغيّروا الحروف اللاتينية بس.
# العربي زي ما هو، فلو بتقارن نصوص مختلطة لازم تعرف ده.

نص = "مرحبا Hello"
اطبع(نص.upper())
اطبع(نص.lower())
اطبع(نص.upper() == نص.upper().upper())
اطبع(len(نص), len(نص.upper()))
