# مثال 34457 — جملة: ناخد الكلمات اللي حروفها كلها مختلفة، نطبّق العكس بحروف كبيرة، ونطلع الترتيب الأبجدي
# words filter uniq, map revup, reduce sorted
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/34457-words-uniq-revup-sorted.apl

# نقسم الجملة لكلمات
# نفلتر ونحوّل ونجمع

دالة تأكد_يساوي(فعلي, متوقع, اسم):
  لو فعلي != متوقع:
    اطبع "فشل:", اسم
    اطبع "  متوقع:", متوقع
    اطبع "  فعلي:", فعلي
    قياسي_نظام_اخرج(1)
  اطبع "ناجح:", اسم

دالة ف(s):
  r = []
  لكل w في s.تقسيم():
    لو طول(set(w)) == طول(w):
      r.أضف(w[::-1].علوي())
  ارجع sorted(r)
تأكد_يساوي(ف(""), [], "حالة 1")
تأكد_يساوي(ف("list the jumps"), ["EHT", "SPMUJ", "TSIL"], "حالة 2")
تأكد_يساوي(ف("kayak silver planet code brown"), ["EDOC", "NWORB", "REVLIS", "TENALP"], "حالة 3")
تأكد_يساوي(ف("the window bridge rocket the garden ocean"), ["EGDIRB", "EHT", "EHT", "NAECO", "NEDRAG", "TEKCOR"], "حالة 4")
تأكد_يساوي(ف("river jumps item list cloud star eye garden"), ["DUOLC", "METI", "NEDRAG", "RATS", "SPMUJ", "TSIL"], "حالة 5")
