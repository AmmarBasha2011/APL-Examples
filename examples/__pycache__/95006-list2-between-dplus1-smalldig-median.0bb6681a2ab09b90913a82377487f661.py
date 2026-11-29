
# apl-source:1
# مثال 95006 — قائمة: نفلتر اللي بين 7 و14، نحوّل بـضعف زائد واحد، نفلتر الناتج اللي آخر رقمها أقل من 5، ونطلع الوسيط (الأوسط بعد الترتيب)
# apl-source:2
# filter between, map dplus1, filter result smalldig, reduce median
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95006-list2-between-dplus1-smalldig-median.apl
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
    if 7 <= x <= 14:
      # apl-source:22
      y = 2 * x + 1
      # apl-source:23
      if abs(y) % 10 < 5:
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
تأكد_يساوي(ف([23]), 0, "حالة 2")
# apl-source:30
تأكد_يساوي(ف([22, 5, 23, -7, 28]), 0, "حالة 3")
# apl-source:31
تأكد_يساوي(ف([16, 29, 0, 10, -3, 6, 19]), 21, "حالة 4")
# apl-source:32
تأكد_يساوي(ف([-6, 2, 6, 11, 28, 30, 15]), 23, "حالة 5")
# apl-source:33
