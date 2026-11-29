
# apl-source:1
# مثال 81752 — قائمة: نفلتر اللي مربعها أكبر من 2، نحوّل بـضعف زائد واحد، نفلتر الناتج الموجبة، ونطلع الترتيب التنازلي
# apl-source:2
# filter sqgt, map dplus1, filter result pos, reduce desc
# apl-source:3
# Demonstrates: تصفية وتحويل وتصفية ثانية على الناتج
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/81752-list2-sqgt-dplus1-pos-desc.apl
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
    if x * x > 2:
      # apl-source:22
      y = 2 * x + 1
      # apl-source:23
      if y > 0:
        # apl-source:24
        r.append(y)
  # apl-source:25
  return sorted(r, reverse=True)
# apl-source:26
تأكد_يساوي(ف([]), [], "حالة 1")
# apl-source:27
تأكد_يساوي(ف([26, 13, 26]), [53, 53, 27], "حالة 2")
# apl-source:28
تأكد_يساوي(ف([9, 1, 7, 21, 9]), [43, 19, 19, 15], "حالة 3")
# apl-source:29
تأكد_يساوي(ف([2, 2, 5, 1, -8]), [11, 5, 5], "حالة 4")
# apl-source:30
تأكد_يساوي(ف([-4, 8, 20, 26, 7, 30, 21]), [61, 53, 43, 41, 17, 15], "حالة 5")
# apl-source:31
