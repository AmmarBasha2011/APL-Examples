
# apl-source:1
# مثال 95009 — قائمة: نفلتر اللي نصفها زوجي، نحوّل بـالقيمة المطلقة، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع أكبر قيمة (صفر لو فاضية)
# apl-source:2
# filter halfeven, map abs, filter result smalldig, reduce max
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95009-list2-halfeven-abs-smalldig-max.apl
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
    if x // 2 % 2 == 0:
      # apl-source:22
      y = abs(x)
      # apl-source:23
      if abs(y) % 10 < 5:
        # apl-source:24
        r.append(y)
  # apl-source:25
  if len(r) == 0:
    # apl-source:26
    return 0
  # apl-source:27
  return max(r)
# apl-source:28
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:29
تأكد_يساوي(ف([-4, 9]), 4, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([21, -5, -2, 18, 4, 19]), 21, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([4, 24, -3, 5, 30, 19]), 24, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([28, 13, -4, 14, 9]), 13, "حالة 5")
# apl-source:33
