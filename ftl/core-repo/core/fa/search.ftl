## Errors shown when invalid search input is encountered.
## Backticks change the text formatting, so please don't change the backticks.
## Text inside backticks should not be changed unless noted.
## It's ok to change quotes outside of backticks however, eg:
## "`{ $context }`" => 「`{ $context }`」

search-invalid-search = جستجوی نامعتبر: { $reason }
search-misplaced-and = یک `and` یافت شد ولی دو عبارت جستجو را به هم وصل نمی‌کند. اگر می‌خواهید خود کلمه را جستجو کنید، آن را درون "" قرار دهید: `"and"`
search-misplaced-or = یک `or` یافت شد ولی دو عبارت جستجو را به هم وصل نمی‌کند. اگر می‌خواهید خود کلمه را جستجو کنید، آن را درون "" قرار دهید: `"or"`
# Here, the ellipsis "..." may be localised.
search-empty-group = یک گروه `(...)` یافت شد، اما برای جستجو چیزی درون پرانتز نیست. اگر می‌خواهید خود پرانتزها را جستجو کنید، آن‌ها را داخل گیومه بگذارید: `"()"`
search-unopened-group = یک پرانتز باز `(` پیدا شد، اما پرانتزی برای بستنش نیست. اگر می‌خواهید خود `(` را جستجو کنید، آن را داخل گیومه بگذارید یا پیش از آن بک‌اسلش بگذارید: `"("` `\(`
search-unclosed-group = یک پرانتز بسته `)` پیدا شد، اما پرانتز بازی برای آن نیست. اگر می‌خواهید خود `)` را جستجو کنید، آن را داخل گیومه بگذارید یا پیش از آن بک‌اسلش بگذارید: `")"` `\)`
search-empty-quote = یک جفت `""` پیدا شد، ولی چیزی برای جستجو بین آنها وجود ندارد. اگر میخواهید خود `""` را جستجو کنید قبل از آنها اسلش قرار دهید: `\"\"`.

## eg. expected a number in "due>5x", but found "5x"


## Column labels in browse screen

search-note-modified = ویرایش شده
search-card-modified = تغییر کرده

##


## Additional translations (completed Persian coverage)

search-unclosed-quote = یک علامت گیومه‌ی ابتدایی `"` پیدا شد، اما گیومه‌ای برای بستنش نیست. اگر می‌خواهید خود `"` را جستجو کنید، پیش از آن بک‌اسلش بگذارید: `\"`.
search-missing-key = یک دونقطه `:` پیدا شد، اما کلیدواژه‌ای پیش از آن نیامده است. اگر می‌خواهید خود `:` را جستجو کنید، پیش از آن بک‌اسلش بگذارید: `\:`.
search-unknown-escape = توالی فرار «{ $val }» تعریف نشده است. اگر می‌خواهید خود بک‌اسلش `\` را جستجو کنید، پیش از آن بک‌اسلش دیگری بگذارید: `\\`.
search-invalid-argument = به «{ $term }» آرگومان نامعتبری داده شد: «{ $argument }».
search-invalid-flag-2 = بعد از `flag:` باید شماره‌ی نشانه‌ی معتبر بیاید: `1` (قرمز)، `2` (نارنجی)، `3` (سبز)، `4` (آبی)، `5` (صورتی)، `6` (فیروزه‌ای)، `7` (بنفش) یا `0` (بدون نشانه).
search-invalid-prop-operator = بعد از `prop:{ $val }` باید یکی از عملگرهای مقایسه‌ی زیر بیاید: `=`، `!=`، `<`، `>`، `<=` یا `>=`.
search-invalid-other = لطفاً غلط‌های تایپی را بررسی کنید.
search-invalid-number = در «{ $context }» عدد انتظار می‌رفت، اما «{ $provided }» پیدا شد.
search-invalid-whole-number = در «{ $context }» عدد صحیح انتظار می‌رفت، اما «{ $provided }» پیدا شد.
search-invalid-positive-whole-number = در «{ $context }» عدد صحیح مثبت انتظار می‌رفت، اما «{ $provided }» پیدا شد.
search-invalid-negative-whole-number = در «{ $context }» عدد صحیح کوچک‌تر از یا مساوی صفر انتظار می‌رفت، اما «{ $provided }» پیدا شد.
search-invalid-answer-button = در «{ $context }» دکمه‌ی پاسخی بین ۱ تا ۴ انتظار می‌رفت، اما «{ $provided }» پیدا شد.
search-view-in-browser = نمایش در مرورگر
