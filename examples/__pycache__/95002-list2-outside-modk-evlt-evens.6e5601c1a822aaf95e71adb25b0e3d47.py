
# apl-source:1
# مثال 95002 — قائمة: نفلتر اللي خارج المدى من -4 إلى 4، نحوّل بـباقي القسمة على 4، نفلتر الناتج الزوجية الأصغر من 4، ونطلع عدد الزوجي
# apl-source:2
# filter outside, map modk, filter result evlt, reduce evens
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95002-list2-outside-modk-evlt-evens.apl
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
    if x > 4 or x < -4:
      # apl-source:22
      y = x % 4
      # apl-source:23
      if y % 2 == 0 and y < 4:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return len([y for y in r if y % 2 == 0])
# apl-source:26
تأكد_يساوي(ف([]), 0, "حالة 1")
# apl-source:27
تأكد_يساوي(ف([30, 11]), 1, "حالة 2")
# apl-source:28
تأكد_يساوي(ف([21, 8, 11, 9, 20, 28]), 3, "حالة 3")
# apl-source:29
تأكد_يساوي(ف([4, 6, 26, 21, -1, 18, 22]), 4, "حالة 4")
# apl-source:30
تأكد_يساوي(ف([7, 19, 17, -9, 23, 23, 23]), 0, "حالة 5")
# apl-source:31
