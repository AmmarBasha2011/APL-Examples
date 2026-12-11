
# apl-source:1
# مثال 2016 — كلمات النصوص العربية
# apl-source:2
# Arabic string methods
# apl-source:3
# Demonstrates: ضم، تقسيم، استبدال، تقليم، بداية، نهاية
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2016-arabic-string-methods.apl
# apl-source:6

# apl-source:7
# لكل دالة نص شائعة كلمة عربية، والكلمة الإنجليزية شغالة برضه.
# apl-source:8
# هنا الكلمات العربية بس، عشان تشوفها كلها في مكان واحد.
# apl-source:9

# apl-source:10
جملة = "  عمار بيحب APL  "
# apl-source:11
print("[" + جملة.strip() + "]")
# apl-source:12
print(جملة.strip().split(" "))
# apl-source:13
print("-".join(["أ", "ب", "ج"]))
# apl-source:14
print("مدرسة".replace("م", "ق"))
# apl-source:15
print("مثال.apl".startswith("مثال"), "مثال.apl".endswith(".apl"))
# apl-source:16
print("أهلاً".count("ا"))
# apl-source:17
print("ABC".lower(), "abc".upper())
# apl-source:18

# apl-source:19
# سلسلة على نفس النص
# apl-source:20
print(" , ".join(["أ", "ب"]).split(" , "))
# apl-source:21

# apl-source:22
# النص نفسه ما بيتغيرش، الدوال بترجع نص جديد
# apl-source:23
الأصل = "نص"
# apl-source:24
جديد = الأصل.replace("ن", "ق")
# apl-source:25
print(الأصل, جديد)
# apl-source:26
