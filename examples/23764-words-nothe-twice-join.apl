# مثال 23764 — جملة: ناخد الكلمات غير the، نطبّق تكرار الكلمة، ونطلع الدمج بمسافة
# words filter nothe, map twice, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/23764-words-nothe-twice-join.apl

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
    لو w != "the":
      r.أضف(w + w)
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("garden"), "gardengarden", "حالة 2")
تأكد_يساوي(ف("dog item tent garden"), "dogdog itemitem tenttent gardengarden", "حالة 3")
تأكد_يساوي(ف("pencil apple fox kayak data apple dog banana"), "pencilpencil appleapple foxfox kayakkayak datadata appleapple dogdog bananabanana", "حالة 4")
تأكد_يساوي(ف("dog radar apple banana jumps level"), "dogdog radarradar appleapple bananabanana jumpsjumps levellevel", "حالة 5")
