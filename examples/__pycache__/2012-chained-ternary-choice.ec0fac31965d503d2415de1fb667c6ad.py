
# apl-source:1
# مثال 2012 — تعبير شرطي متسلسل
# apl-source:2
# Chained conditional expression
# apl-source:3
# Demonstrates: تعبير شرطي، تداخل، لو والا
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2012-chained-ternary-choice.apl
# apl-source:6

# apl-source:7
# الشكل العربي: أ لو شرط والا ب. وبيتداخل من غير أقواس.
# apl-source:8
# الشكل البايثوني a if cond else b شغال برضه في نفس الملف.
# apl-source:9

# apl-source:10
def تقدير(درجة):
    # apl-source:11
    return "ممتاز" if درجة >= 90 else "جيد" if درجة >= 75 else "مقبول" if درجة >= 50 else "راسب"
# apl-source:12

# apl-source:13
for د in [95, 80, 60, 30]:
    # apl-source:14
    print(د, "->", تقدير(د))
# apl-source:15

# apl-source:16
# نفس المنطق بالشكل البايثوني
# apl-source:17
def تقدير_تاني(درجة):
    # apl-source:18
    return "ممتاز" if درجة >= 90 else "جيد" if درجة >= 75 else "مقبول" if درجة >= 50 else "راسب"
# apl-source:19

# apl-source:20
print(تقدير_تاني(88))
# apl-source:21

# apl-source:22
# التعبير الشرطي بيرجع قيمة، فينفع جوه قائمة
# apl-source:23
علامات = [1 if ن % 2 == 0 else 0 for ن in range(6)]
# apl-source:24
print(علامات)
# apl-source:25
