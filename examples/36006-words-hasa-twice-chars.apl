# مثال 36006 — جملة: ناخد الكلمات اللي فيها حرف a، نطبّق تكرار الكلمة، ونطلع مجموع الأطوال
# words filter hasa, map twice, reduce chars
# Demonstrates: معالجة الجمل كلمة كلمة
#
# Run:  python apl.py examples/36006-words-hasa-twice-chars.apl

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
    لو "a" في w:
      r.أضف(w + w)
  ارجع sum([طول(y) لكل y في r])
تأكد_يساوي(ف(""), 0, "حالة 1")
تأكد_يساوي(ف("tent bridge garden"), 12, "حالة 2")
تأكد_يساوي(ف("tent the loop summer winter forest"), 0, "حالة 3")
تأكد_يساوي(ف("summer summer moon radar fox yellow the"), 10, "حالة 4")
تأكد_يساوي(ف("quick data light list rocket stone summer tent forest"), 8, "حالة 5")
