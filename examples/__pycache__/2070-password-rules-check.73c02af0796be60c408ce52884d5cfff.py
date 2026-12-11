
# apl-source:1
# مثال 2070 — فحص كلمة مرور بقواعد
# apl-source:2
# Check a password against rules
# apl-source:3
# Demonstrates: any، all، شروط متعددة، رسائل
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2070-password-rules-check.apl
# apl-source:6

# apl-source:7
# كل قاعدة دالة بترجع صواب أو خطأ، وبنعرض الرسايل اللي فشلت بس.
# apl-source:8
# all بتقول كل القواعد نجحت، وany بتقول فيه حرف من نوع معين.
# apl-source:9

# apl-source:10
def القواعد(كلمة):
    # apl-source:11
    return [
        # apl-source:12
        ("8 حروف على الأقل", len(كلمة) >= 8),
        # apl-source:13
        ("فيها حرف كبير", any([ح.isupper() for ح in كلمة])),
        # apl-source:14
        ("فيها رقم", any([ح.isdigit() for ح in كلمة])),
        # apl-source:15
        ("فيها علامة", any([ح in "!@#$%^&*" for ح in كلمة])),
        # apl-source:16
        ("مش فيها مسافة", " " not in كلمة),
    # apl-source:17
    ]
# apl-source:18

# apl-source:19
def افحص(كلمة):
    # apl-source:20
    فشل = []
    # apl-source:21
    for اسم, نجح in القواعد(كلمة):
        # apl-source:22
        if not نجح:
            # apl-source:23
            فشل.append(اسم)
    # apl-source:24
    if len(فشل) == 0:
        # apl-source:25
        return "قوية"
    # apl-source:26
    return "ناقصة: " + "، ".join(فشل)
# apl-source:27

# apl-source:28
for كلمة in ["12345678", "Password1!", "كلمةسر123", "Abc!def9"]:
    # apl-source:29
    print(كلمة, "->", افحص(كلمة))
# apl-source:30

# apl-source:31
# كل الشروط مرة واحدة
# apl-source:32
print(all([نجح for _, نجح in القواعد("Strong!Pass9")]))
# apl-source:33
