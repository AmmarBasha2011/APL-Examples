
# apl-source:1
# مثال 9518 — الشريحة من 3 إلى 6
# apl-source:2
# Slice [3:6]
# apl-source:3
# Demonstrates: دوال أساسية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/9518-slice-3-6.apl
# apl-source:6

# apl-source:7
# الشريحة لا تعطي خطأ عند تجاوز الطول
# apl-source:8

# apl-source:9
def تأكد_يساوي(فعلي, متوقع, اسم):
  # apl-source:10
  if فعلي != متوقع:
    # apl-source:11
    print("فشل:", اسم)
    # apl-source:12
    print("  متوقع:", متوقع)
    # apl-source:13
    print("  فعلي:", فعلي)
    # apl-source:14
    قياسي_نظام_اخرج(1)
  # apl-source:15
  print("ناجح:", اسم)
# apl-source:16

# apl-source:17
def ف(ق):
  # apl-source:18
  return ق[3:6]
# apl-source:19

# apl-source:20
تأكد_يساوي(ف([0, 1, 2, 3, 4, 5, 6, 7, 8, 9]), [3, 4, 5], "حالة 1")
# apl-source:21
تأكد_يساوي(ف(["a", "b", "c"]), [], "حالة 2")
# apl-source:22
تأكد_يساوي(ف([]), [], "حالة 3")
# apl-source:23
