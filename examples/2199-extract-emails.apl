# مثال 2199 — استخراج الإيميلات من نص
# Extracting email addresses from text
# Demonstrates: تقسيم، شروط، نصوص
#
# Run:  python apl.py examples/2199-extract-emails.apl

# الإيميل فيه @ ونقطة بعدها. بنقسم النص على المسافات
# والترقيم ونسيب اللي شكله إيميل.

دالة إيميلات(نص):
    ناتج = []
    لكل كلمة في نص.replace(",", " ").replace(";", " ").split():
        لو "@" in كلمة و "." in كلمة.split("@")[-1]:
            ناتج.append(كلمة.strip("()[]<>"))
    ارجع ناتج

نص = "راسلني على sara@example.com أو ali@test.org، ومش على هذا"
اطبع(إيميلات(نص))
اطبع(len(إيميلات(نص)), "إيميل")
