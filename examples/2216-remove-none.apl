# مثال 2216 — شيل القيم الفاضية
# Removing empty values
# Demonstrates: فلترة، شروط، قوايم
#
# Run:  python apl.py examples/2216-remove-none.apl

# None ونص فاضي وقايمة فاضية كلهم "مفيش قيمة".
# بنشيلهم قبل الحساب أو العرض.

دالة فلتر(عناصر):
    ناتج = []
    لكل ع في عناصر:
        فاضي = False
        لو ع is None:
            فاضي = True
        وإلا لو isinstance(ع, str) و len(ع.strip()) == 0:
            فاضي = True
        وإلا لو isinstance(ع, list) و len(ع) == 0:
            فاضي = True
        لو not فاضي:
            ناتج.append(ع)
    ارجع ناتج

اطبع(فلتر([1, None, "", "أحمد", [], 0, "سارة"]))
اطبع(len(فلتر([None, "", []])), "باقي")
