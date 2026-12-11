
# apl-source:1
# مثال 2032 — شيل التشكيل من نص عربي
# apl-source:2
# Strip Arabic diacritics
# apl-source:3
# Demonstrates: unicodedata، تصنيف الحروف، NFD
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2032-strip-arabic-diacritics.apl
# apl-source:6

# apl-source:7
# التشكيل (الفتحة والضمة والشدة) حروف من فئة Mn في يونيكود.
# apl-source:8
# بتحلل النص NFD وبعدين تشيل كل حرف فئته Mn.
# apl-source:9

# apl-source:10
import unicodedata
# apl-source:11

# apl-source:12
def شيل_التشكيل(نص):
    # apl-source:13
    مفكوك = unicodedata.normalize("NFD", نص)
    # apl-source:14
    return "".join([ح for ح in مفكوك if unicodedata.category(ح) != "Mn"])
# apl-source:15

# apl-source:16
مثال = "مُحَمَّدٌ يَقْرَأُ كِتَابًا"
# apl-source:17
print(مثال)
# apl-source:18
print(شيل_التشكيل(مثال))
# apl-source:19

# apl-source:20
# الطول بيقل بعد ما التشكيل بيتشال
# apl-source:21
print(len(مثال), len(شيل_التشكيل(مثال)))
# apl-source:22

# apl-source:23
# الحروف نفسها ما بتتغيرش
# apl-source:24
print(شيل_التشكيل("سَلَام") == "سلام")
# apl-source:25

# apl-source:26
# نفس الطريقة تشتغل على أي لغة فيها علامات فوق الحروف
# apl-source:27
print(شيل_التشكيل("café"))
# apl-source:28
