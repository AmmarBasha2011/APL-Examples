
# apl-source:1
# مثال 2196 — شيل السطور الفاضية المكررة
# apl-source:2
# Collapsing repeated blank lines
# apl-source:3
# Demonstrates: تقسيم، حلقات، نصوص
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2196-blank-lines.apl
# apl-source:6

# apl-source:7
# ملفات النصوص بتيجي بسطور فاضية ورا بعض. بنسيب سطر واحد
# apl-source:8
# فاضي بين الفقرات ونشيل الزيادة.
# apl-source:9

# apl-source:10
def نظّف(نص):
    # apl-source:11
    أسطر = نص.split("\n")
    # apl-source:12
    ناتج = []
    # apl-source:13
    فاضي_سابق = False
    # apl-source:14
    for س in أسطر:
        # apl-source:15
        if len(s.strip()) == 0:
            # apl-source:16
            if not فاضي_سابق:
                # apl-source:17
                ناتج.append("")
            # apl-source:18
            فاضي_سابق = True
        # apl-source:19
        else:
            # apl-source:20
            ناتج.append(s)
            # apl-source:21
            فاضي_سابق = False
    # apl-source:22
    return "\n".join(ناتج)
# apl-source:23

# apl-source:24
print(nظّف("سطر\n\n\n\nسطر تاني\n\n\nنهاية"))
# apl-source:25
