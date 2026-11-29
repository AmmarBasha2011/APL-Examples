
# apl-source:1
# مثال 95008 — قائمة: نفلتر اللي مربعها أكبر من 5، نحوّل بـتقييد من فوق عند 5، نفلتر الناتج اللي قيمتها المطلقة أقل من 5، ونطلع الوسيط (الأوسط بعد الترتيب)
# apl-source:2
# filter sqgt, map capk, filter result abslt, reduce median
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95008-list2-sqgt-capk-abslt-median.apl
# apl-source:6

# apl-source:7
# نفلتر العنصر ونحوّله
# apl-source:8
# نفلتر الناتج ونجمعه
# apl-source:9

# apl-source:10
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:11
  if فعلي != متوقع:
    # apl-source:12
    print("فشل:", اسم)
    # apl-source:13
    print("  متوقع:", متوقع)
    # apl-source:14
    print("  فعلي:", فعلي)
    # apl-source:15
    قياسي_نظام_اخرج(1)
  # apl-source:16
  print("ناجح:", اسم)
# apl-source:17

# apl-source:18
def ف(a):
  # apl-source:19
  r = []
  # apl-source:20
  for x in a:
    # apl-source:21
    if x * x > 5:
      # apl-source:22
      y = min(x, 5)
      # apl-source:23
      if abs(y) < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return sorted(r)[len(r) // 2]
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([2, 9, -4]), -4, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([-4, 17, 12, -1, 25, 30, 1]), -4, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([-3, 16, 6, 6, 23, 16, 20]), -3, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-6, -2, -4, 17, -7]), -4, "حالة 5")
# apl-source:33
