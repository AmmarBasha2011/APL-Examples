
# apl-source:1
# مثال 95015 — قائمة: نفلتر الموجبة، نحوّل بـباقي القسمة على 8، نفلتر الناتج اللي مربعها أكبر من 8، ونطلع القائمة نفسها
# apl-source:2
# filter pos, map modk, filter result sqgt, reduce list
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/95015-list2-pos-modk-sqgt-list.apl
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
    if x > 0:
      # apl-source:22
      y = x % 8
      # apl-source:23
      if y * y > 8:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return r
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([23, 5, 12]), [7, 5, 4], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([-9, 15, 18, 7, 21, 15, -1]), [7, 7, 5, 7], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([2, -3, 17, -6, -9]), [], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([9, 5, 20, 25, -9, 10, 13, 20]), [5, 4, 5, 4], "حالة 5")
# apl-source:31
