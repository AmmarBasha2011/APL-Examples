# مثال 2506 — إنما للحصر
# Restriction with innama
# Demonstrates: نصوص عربية، شرائح، معاني
#
# Run:  python apl.py examples/2506-innama.apl

# "إنما" بتفيد الحصر: إنما العلم نور، يعني العلم بس.

دالة محصور(جملة):
    لو جملة.startswith("إنما"):
        ارجع True
    ارجع False

اطبع(محصور("إنما العلم نور"))
اطبع(محصور("العلم نور"))
