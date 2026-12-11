# مثال 2034 — فحص بريد بتعبير نمطي
# Validate an email with a pattern
# Demonstrates: re، fullmatch، حدود النمط
#
# Run:  python apl.py examples/2034-regex-email-check.apl

# fullmatch معناها النص كله لازم يطابق النمط، مش جزء منه.
# النمط هنا مبسّط: حاجة قبل @، وحاجة بعدها، ونقطة وامتداد.

استورد re

النمط = r"[^@\s]+@[^@\s]+\.[a-zA-Z]{2,}"

دالة بريد_صحيح(نص):
    ارجع re.fullmatch(النمط, نص) is not None

لكل عنوان في ["sara@example.com", "bad@", "a@b.c", "x y@z.com", "ali@mail.co"]:
    اطبع(عنوان, "->", بريد_صحيح(عنوان))

# استخراج كل العناوين من نص طويل
نص = "راسل sara@example.com أو ali@mail.co قبل يوم ٥"
اطبع(re.findall(r"[^@\s]+@[^@\s]+\.[a-zA-Z]{2,}", نص))

# استبدال كل عنوان بكلمة مخفية
اطبع(re.sub(r"[^@\s]+@[^@\s]+", "[بريد]", نص))
