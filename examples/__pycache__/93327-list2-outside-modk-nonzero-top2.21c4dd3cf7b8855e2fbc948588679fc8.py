
# apl-source:1
# مثال 93327 — قائمة: نفلتر اللي خارج المدى من -2 إلى 2، نحوّل بـباقي القسمة على 2، نفلتر الناتج غير الصفرية، ونطلع مجموع أول اثنين
# apl-source:2
# filter outside, map modk, filter result nonzero, reduce top2
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/93327-list2-outside-modk-nonzero-top2.apl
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
    if x > 2 or x < -2:
      # apl-source:22
      y = x % 2
      # apl-source:23
      if y != 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sum(r[:2])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([-9, 30]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([16, 17, -7, 4, 0, 25]), 2, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([15, 1, 9, 13, -2]), 2, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([30, 21, 16, 15, 4, -4, 30, 24, 28]), 2, "حالة 5")
# apl-source:31
