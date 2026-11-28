# مثال 39563 — جملة: ناخد الكلمات اللي تبدأ من m وبعدها، نطبّق حروف الكلمة مرتبة، ونطلع الدمج بمسافة
# words filter late, map sortw, reduce join
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/39563-words-late-sortw-join.apl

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
    لو w[0] >= "m":
      r.أضف("".ضم(sorted(w)))
  ارجع " ".ضم(r)
تأكد_يساوي(ف(""), "", "حالة 1")
تأكد_يساوي(ف("eye over cloud"), "eorv", "حالة 2")
تأكد_يساوي(ف("winter market purple kayak planet forest"), "einrtw aekmrt elppru aelnpt", "حالة 3")
تأكد_يساوي(ف("silver level tent purple winter yellow"), "eilrsv entt elppru einrtw ellowy", "حالة 4")
تأكد_يساوي(ف("data radar silver tree eye market"), "aadrr eilrsv eert aekmrt", "حالة 5")
