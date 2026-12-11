
# apl-source:1
# مثال 2115 — شيل الوسوم من نص
# apl-source:2
# Strip tags from text
# apl-source:3
# Demonstrates: re، استبدال، نص نقي
# apl-source:4
#
# apl-source:5
# Run:  python apl.py examples/2115-strip-tags.apl
# apl-source:6

# apl-source:7
# الوسوم بين < و>، والتعبير النمطي بيشيلها كلها.
# apl-source:8
# وبنحول بعض الكيانات الشائعة (&amp; &lt;) لحروفها.
# apl-source:9

# apl-source:10
import re
# apl-source:11

# apl-source:12
html = "<p>أهلاً <b>بك</b> في <i>APL</i></p><br/>"
# apl-source:13
نص = re.sub(r"<[^>]+>", "", html)
# apl-source:14
print(نص)
# apl-source:15
print(نص.strip())
# apl-source:16

# apl-source:17
# الكيانات
# apl-source:18
def فك_كيانات(س):
    # apl-source:19
    for كيان, حرف in [("&amp;", "&"), ("&lt;", "<"), ("&gt;", ">"), ("&quot;", '"')]:
        # apl-source:20
        س = س.replace(كيان, حرف)
    # apl-source:21
    return س
# apl-source:22

# apl-source:23
print(فك_كيانات("APL &amp; Python &lt;3"))
# apl-source:24

# apl-source:25
# الروابط بس
# apl-source:26
print(re.findall(r"https?://\S+", 'زر <a href="https://example.com/a">الرابط</a>'))
# apl-source:27

# apl-source:28
# النص من غير الكيانات والوسوم
# apl-source:29
print(فك_كيانات(re.sub(r"<[^>]+>", "", "<b>س</b> &amp; ص")).strip())
# apl-source:30

# apl-source:31
# عدّ الوسوم
# apl-source:32
print(len(re.findall(r"<[^>]+>", html)))
# apl-source:33
