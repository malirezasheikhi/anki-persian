### Text shown on the "Deck Options" screen

## Top section

# Used in the deck configuration screen to show how many decks are used
# by a particular configuration group, eg "Group1 (used by 3 decks)"
deck-config-used-by-decks =
    استفاده‌شده توسط { $decks } دسته
deck-config-default-name = پیش‌فرض
deck-config-title = تنظیمات دسته

## Daily limits section

deck-config-daily-limits = محدودیت‌های روزانه
deck-config-new-limit-tooltip =
    حداکثر تعداد کارت‌های جدیدی که در یک روز معرفی می‌شوند، اگر کارت جدیدی موجود باشد.
    از آنجا که محتوای جدید، حجم مرورهای کوتاه‌مدت شما را زیاد می‌کند، این عدد
    معمولاً باید دست‌کم ۱۰ برابر کوچک‌تر از محدودیت مرور باشد.
deck-config-review-limit-tooltip =
    حداکثر تعداد کارت‌های مروری که در یک روز نمایش داده می‌شوند،
    اگر کارتی آماده‌ی مرور باشد.
deck-config-limit-deck-v3 =
    هنگام مطالعه‌ی دسته‌ای که زیردسته دارد، محدودیت تعیین‌شده روی هر
    زیردسته، حداکثر تعداد کارت‌های جمع‌آوری‌شده از همان زیردسته را تعیین می‌کند.
    محدودیت دسته‌ی انتخابی، حداکثر تعداد کل کارت‌های نمایش‌داده‌شده را کنترل می‌کند.
deck-config-limit-new-bound-by-reviews =
    محدودیت مرور روی محدودیت کارت‌های جدید هم اثر می‌گذارد. مثلاً اگر محدودیت مرور شما
    ۲۰۰ باشد و ۱۹۰ مرور در انتظار داشته باشید، حداکثر ۱۰ کارت جدید معرفی می‌شود.
    اگر محدودیت مرور پر شده باشد، هیچ کارت جدیدی نمایش داده نمی‌شود.
deck-config-limit-interday-bound-by-reviews =
    محدودیت مرور روی کارت‌های یادگیری بین‌روزه هم اثر می‌گذارد. هنگام اعمال
    محدودیت، ابتدا کارت‌های یادگیری بین‌روزه جمع‌آوری می‌شوند، سپس کارت‌های مرور.
deck-config-tab-description =
    - `پیش‌تنظیم`: محدودیت روی همه‌ی دسته‌هایی که از این پیش‌تنظیم استفاده می‌کنند اعمال می‌شود.
    - `این دسته`: محدودیت مخصوص همین دسته است.
    - `فقط امروز`: تغییری موقت در محدودیت همین دسته اعمال می‌شود.
deck-config-new-cards-ignore-review-limit = کارت‌های جدید محدودیت مرور را نادیده بگیرند
deck-config-new-cards-ignore-review-limit-tooltip =
    به‌صورت پیش‌فرض، محدودیت مرور روی کارت‌های جدید هم اعمال می‌شود و وقتی
    محدودیت مرور پر شود، هیچ کارت جدیدی نمایش داده نمی‌شود. اگر این گزینه
    فعال باشد، کارت‌های جدید بدون توجه به محدودیت مرور نمایش داده می‌شوند.
deck-config-apply-all-parent-limits = اعمال محدودیت‌ها از دسته‌ی اصلی
deck-config-apply-all-parent-limits-tooltip =
    به‌صورت پیش‌فرض، محدودیت‌های روزانه‌ی دسته‌های سطح بالاتر هنگام مطالعه‌ی زیردسته اعمال نمی‌شوند.
    اگر این گزینه فعال باشد، محدودیت‌ها از دسته‌ی سطح بالا شروع می‌شوند؛ این حالت وقتی مفید است که
    بخواهید زیردسته‌ها را جداگانه مطالعه کنید، اما مجموع کل کارت‌های درخت دسته کنترل شود.
deck-config-affects-entire-collection = روی کل مجموعه اثر می‌گذارد.

## Daily limit tabs: please try to keep these as short as the English version,
## as longer text will not fit on small screens.

deck-config-shared-preset = پیش‌تنظیم
deck-config-deck-only = این دسته
deck-config-today-only = فقط امروز

## New Cards section

deck-config-learning-steps = مراحل یادگیری
# Please don't translate `1m`, `2d`
-deck-config-delay-hint = تأخیرها معمولاً به دقیقه (مثلاً `1m`) یا روز (مثلاً `2d`) هستند، اما ساعت (مثلاً `1h`) و ثانیه (مثلاً `30s`) هم پشتیبانی می‌شوند.
deck-config-learning-steps-tooltip =
    یک یا چند تأخیر که با فاصله از هم جدا شده‌اند. نخستین تأخیر وقتی استفاده می‌شود
    که روی یک کارت جدید دکمه‌ی «دوباره» را بزنید و به‌صورت پیش‌فرض ۱ دقیقه است.
    دکمه‌ی «خوب» کارت را به مرحله‌ی بعد می‌برد که به‌صورت پیش‌فرض ۱۰ دقیقه است.
    وقتی همه‌ی مراحل گذرانده شد، کارت به کارت مرور تبدیل می‌شود و
    روز دیگری نمایش داده خواهد شد. { -deck-config-delay-hint }
deck-config-graduating-interval-tooltip =
    تعداد روزهایی که باید بگذرد تا کارت پس از فشرده‌شدن دکمه‌ی «خوب»
    در آخرین مرحله‌ی یادگیری، دوباره نمایش داده شود.
deck-config-easy-interval-tooltip =
    تعداد روزهایی که باید بگذرد تا کارت پس از استفاده از دکمه‌ی «آسان» —
    که کارت را بلافاصله از مرحله‌ی یادگیری خارج می‌کند — دوباره نمایش داده شود.
deck-config-new-insertion-order = ترتیب درج
deck-config-new-insertion-order-tooltip =
    جایگاه (شماره‌ی موعد) کارت‌های جدید را هنگام افزودن تعیین می‌کند.
    کارت‌هایی که شماره‌ی کوچک‌تری دارند، هنگام مطالعه زودتر نمایش داده می‌شوند.
    تغییر این گزینه، جایگاه فعلی کارت‌های جدید را به‌صورت خودکار به‌روزرسانی می‌کند.
deck-config-new-insertion-order-sequential = ترتیبی (ابتدا قدیمی‌ترین کارت‌ها)
deck-config-new-insertion-order-random = تصادفی
deck-config-new-insertion-order-random-with-v3 =
    با زمان‌بند نسخه‌ی ۳ بهتر است این گزینه روی «ترتیبی» بماند و
    به‌جای آن، ترتیب جمع‌آوری کارت‌های جدید را تنظیم کنید.

## Lapses section

deck-config-relearning-steps = مراحل یادگیری مجدد
deck-config-relearning-steps-tooltip =
    صفر یا چند تأخیر که با فاصله از هم جدا شده‌اند. به‌صورت پیش‌فرض، فشرده‌شدن دکمه‌ی
    «دوباره» روی یک کارت مرور، باعث می‌شود ۱۰ دقیقه بعد دوباره نمایش داده شود.
    اگر هیچ تأخیری تعیین نشود، فقط فاصله‌ی کارت تغییر می‌کند و کارت وارد
    یادگیری مجدد نمی‌شود. { -deck-config-delay-hint }
deck-config-leech-threshold-tooltip =
    تعداد دفعاتی که باید روی یک کارت مرور دکمه‌ی «دوباره» فشرده شود تا
    به‌عنوان زالو علامت بخورد. زالوها کارت‌هایی هستند که وقت زیادی از شما می‌گیرند؛
    وقتی کارتی زالو شد، بهتر است آن را بازنویسی کنید، حذف کنید،
    یا یک ترفند حافظه‌ای برای به‌یادسپردنش پیدا کنید.
# See actions-suspend-card and scheduling-tag-only for the wording
deck-config-leech-action-tooltip =
    «فقط برچسب»: برچسب «leech» به یادداشت اضافه می‌شود و یک پیام نمایش داده می‌شود.

    «تعلیق کارت»: علاوه بر برچسب‌زدن یادداشت، کارت تا زمانی که
    به‌صورت دستی از تعلیق خارج شود مخفی می‌ماند.

## Burying section

deck-config-bury-title = مخفی‌سازی
deck-config-bury-new-siblings = مخفی کردن کارت‌های جدیدِ هم‌یادداشت
deck-config-bury-review-siblings = مخفی کردن کارت‌های مرورِ هم‌یادداشت
deck-config-bury-interday-learning-siblings = مخفی کردن کارت‌های یادگیری بین‌روزه‌ی هم‌یادداشت
deck-config-bury-new-tooltip =
    آیا کارت‌های «جدید» دیگرِ همان یادداشت (مثلاً کارت‌های معکوس یا جاخالی‌های مجاور)
    تا روز بعد موکول شوند یا نه.
deck-config-bury-review-tooltip = آیا کارت‌های «مرور» دیگرِ همان یادداشت تا روز بعد موکول شوند یا نه.
deck-config-bury-interday-learning-tooltip =
    آیا کارت‌های «یادگیری» دیگرِ همان یادداشت با فاصله‌ی بیش از ۱ روز
    تا روز بعد موکول شوند یا نه.
deck-config-bury-priority-tooltip =
    هنگام جمع‌آوری کارت‌ها، آنکی ابتدا کارت‌های یادگیری درون‌روزی، سپس
    کارت‌های یادگیری بین‌روزه، بعد کارت‌های مرور و در آخر کارت‌های جدید را جمع می‌آورد.
    این ترتیب روی نحوه‌ی مخفی‌سازی اثر دارد:

    - اگر همه‌ی گزینه‌های مخفی‌سازی فعال باشند، هم‌یادداشتی که در این
    فهرست جلوتر است نمایش داده می‌شود؛ مثلاً کارت مرور به کارت جدید ترجیح داده می‌شود.
    - هم‌یادداشت‌های آخرِ فهرست نمی‌توانند انواع کارتِ جلوتر را مخفی کنند. مثلاً اگر
    مخفی‌سازی کارت‌های جدید را خاموش کنید و کارتی جدید را مطالعه کنید، هیچ کارت
    یادگیری بین‌روزه یا مروری مخفی نمی‌شود و ممکن است در یک جلسه، هم کارت مرورِ هم‌یادداشت
    و هم کارت جدیدش را ببینید.

## Gather order and sort order of cards

deck-config-ordering-title = ترتیب نمایش
deck-config-new-gather-priority = ترتیب جمع‌آوری کارت‌های جدید
deck-config-new-gather-priority-tooltip-3 =
    «دسته»: کارت‌ها از هر زیردسته به‌ترتیب و از بالا جمع می‌شوند. کارت‌های هر زیردسته
    به‌ترتیب صعودی جایگاه جمع می‌شوند. اگر محدودیت روزانه‌ی دسته‌ی انتخابی پر شود،
    جمع‌آوری می‌تواند پیش از بررسی همه‌ی زیردسته‌ها متوقف شود. این ترتیب در مجموعه‌های بزرگ
    سریع‌ترین است و به شما امکان می‌دهد زیردسته‌های بالاتر در اولویت باشند.

    «دسته، سپس یادداشت‌های تصادفی»: مثل «یادداشت‌های تصادفی»، اما مثل حالت «دسته»
    به‌ترتیب بین زیردسته‌ها حرکت می‌کند و در هر زیردسته یادداشت‌ها را تصادفی برمی‌گزیند و همه‌ی کارت‌هایشان را جمع می‌کند.

    «جایگاه صعودی»: کارت‌ها بر اساس جایگاه (شماره‌ی موعد) به‌ترتیب صعودی جمع می‌شوند؛
    یعنی معمولاً ابتدا قدیمی‌ترین کارت‌های افزوده‌شده.

    «جایگاه نزولی»: کارت‌ها بر اساس جایگاه به‌ترتیب نزولی جمع می‌شوند؛
    یعنی معمولاً ابتدا جدیدترین کارت‌های افزوده‌شده.

    «یادداشت‌های تصادفی»: یادداشت‌ها را تصادفی برمی‌گزیند، سپس همه‌ی کارت‌هایش را جمع می‌کند.

    «کارت‌های تصادفی»: کارت‌ها به‌ترتیبی تصادفی جمع می‌شوند.
deck-config-new-card-sort-order = ترتیب چینش کارت‌های جدید
deck-config-new-card-sort-order-tooltip-2 =
    «نوع کارت، سپس ترتیب جمع‌آوری»: کارت‌ها به‌ترتیب شماره‌ی نوع کارت نمایش داده می‌شوند.
    کارت‌های هر نوع، به همان ترتیبی که جمع‌آوری شده‌اند نمایش می‌یابند.
    اگر مخفی‌سازی هم‌یادداشت‌ها را خاموش کرده باشید، این ترتیب تضمین می‌کند همه‌ی کارت‌های رو→زبر
    پیش از هر کارت زبر→رو دیده شوند. برای دیده‌شدن همه‌ی کارت‌های یک یادداشت در یک جلسه —
    اما نه پشت‌سرهم — کاربرد دارد.

    «ترتیب جمع‌آوری»: کارت‌ها دقیقاً به همان ترتیبی که جمع شده‌اند نمایش می‌یابند. اگر مخفی‌سازی
    هم‌یادداشت‌ها خاموش باشد، معمولاً همه‌ی کارت‌های یک یادداشت پشت‌سرهم دیده می‌شوند.

    «نوع کارت، سپس تصادفی»: کارت‌ها به‌ترتیب شماره‌ی نوع کارت نمایش می‌یابند و کارت‌های
    هر نوع به‌ترتیبی تصادفی می‌آیند. این ترتیب برای وقتی مناسب است که نمی‌خواهید هم‌یادداشت‌ها
    خیلی نزدیک هم بیایند اما همچنان ترتیب کلی تصادفی باشد.

    «یادداشت تصادفی، سپس نوع کارت»: یادداشت‌ها را تصادفی برمی‌گزیند، سپس همه‌ی کارت‌هایش را
    به‌ترتیب نمایش می‌دهد.

    «تصادفی»: کارت‌ها به‌ترتیبی تصادفی نمایش می‌یابند.
deck-config-new-review-priority = ترتیب کارت‌های جدید/مرور
deck-config-new-review-priority-tooltip = کارت‌های جدید چه زمانی نسبت به کارت‌های مرور نمایش داده شوند.
deck-config-interday-step-priority = ترتیب یادگیری بین‌روزه/مرور
deck-config-interday-step-priority-tooltip =
    کارت‌های یادگیری (مجدد) که از مرز یک روز می‌گذرند، چه زمانی نمایش داده شوند.

    محدودیت مرور همیشه ابتدا به کارت‌های یادگیری بین‌روزه و
    سپس به کارت‌های مرور اعمال می‌شود. این گزینه فقط ترتیب نمایش کارت‌های
    جمع‌آوری‌شده را تعیین می‌کند، اما کارت‌های یادگیری بین‌روزه همیشه اول جمع می‌شوند.
deck-config-review-sort-order = ترتیب چینش مرورها
deck-config-review-sort-order-tooltip =
    ترتیب پیش‌فرض به کارت‌هایی که مدت بیشتری در انتظار بوده‌اند اولویت می‌دهد، تا اگر
    مرورهای عقب‌افتاده دارید، قدیمی‌ترین‌ها اول نمایش داده شوند. اگر عقب‌افتادگی‌تان
    آن‌قدر زیاد است که پاک‌کردنش بیش از چند روز طول می‌کشد، یا می‌خواهید کارت‌ها به‌ترتیب
    زیردسته‌ها بیایند، احتمالاً ترتیب‌های دیگر را بهتر می‌پسندید.

deck-config-display-order-will-use-current-deck =
    آنکی از ترتیب نمایشِ دسته‌ای که برای مطالعه
    انتخاب می‌کنید استفاده می‌کند، نه زیردسته‌های آن.

## Gather order and sort order of cards – Combobox entries

# Gather new cards ordered by deck.
deck-config-new-gather-priority-deck = دسته
# Gather new cards ordered by deck, then ordered by random notes, ensuring all cards of the same note are grouped together.
deck-config-new-gather-priority-deck-then-random-notes = دسته، سپس یادداشت‌های تصادفی
# Gather new cards ordered by position number, ascending (lowest to highest).
deck-config-new-gather-priority-position-lowest-first = جایگاه صعودی
# Gather new cards ordered by position number, descending (highest to lowest).
deck-config-new-gather-priority-position-highest-first = جایگاه نزولی
# Gather the cards ordered by random notes, ensuring all cards of the same note are grouped together.
deck-config-new-gather-priority-random-notes = یادداشت‌های تصادفی
# Gather new cards randomly.
deck-config-new-gather-priority-random-cards = کارت‌های تصادفی
# Sort the cards first by their type, in ascending order (alphabetically), then randomized within each type.
deck-config-sort-order-card-template-then-random = نوع کارت، سپس تصادفی
# Sort the notes first randomly, then the cards by their type, in ascending order (alphabetically), within each note.
deck-config-sort-order-random-note-then-template = یادداشت تصادفی، سپس نوع کارت
# Sort the cards randomly.
deck-config-sort-order-random = تصادفی
# Sort the cards first by their type, in ascending order (alphabetically), then by the order they were gathered, in ascending order (oldest to newest).
deck-config-sort-order-template-then-gather = نوع کارت، سپس ترتیب جمع‌آوری
# Sort the cards by the order they were gathered, in ascending order (oldest to newest).
deck-config-sort-order-gather = به ترتیب جمع‌آوری
# How new cards or interday learning cards are mixed with review cards.
deck-config-review-mix-mix-with-reviews = مخلوط با مرورها
# How new cards or interday learning cards are mixed with review cards.
deck-config-review-mix-show-after-reviews = نمایش بعد از مرورها
# How new cards or interday learning cards are mixed with review cards.
deck-config-review-mix-show-before-reviews = نمایش قبل از مرورها
# Sort the cards first by due date, in ascending order (oldest due date to newest), then randomly within the same due date.
deck-config-sort-order-due-date-then-random = تاریخ موعد، سپس تصادفی
# Sort the cards first by due date, in ascending order (oldest due date to newest), then by deck within the same due date.
deck-config-sort-order-due-date-then-deck = تاریخ موعد، سپس دسته
# Sort the cards first by deck, then by due date in ascending order (oldest due date to newest) within the same deck.
deck-config-sort-order-deck-then-due-date = دسته، سپس تاریخ موعد
# Sort the cards by the interval, in ascending order (shortest to longest).
deck-config-sort-order-ascending-intervals = فاصله‌های صعودی
# Sort the cards by the interval, in descending order (longest to shortest).
deck-config-sort-order-descending-intervals = فاصله‌های نزولی
# Sort the cards by ease, in ascending order (lowest to highest ease).
deck-config-sort-order-ascending-ease = آسانی صعودی
# Sort the cards by ease, in descending order (highest to lowest ease).
deck-config-sort-order-descending-ease = آسانی نزولی
# Sort the cards by difficulty, in ascending order (easiest to hardest).
deck-config-sort-order-ascending-difficulty = ابتدا کارت‌های آسان
# Sort the cards by difficulty, in descending order (hardest to easiest).
deck-config-sort-order-descending-difficulty = ابتدا کارت‌های سخت
# Sort the cards by retrievability percentage, in ascending order (0% to 100%, least retrievable to most easily retrievable).
deck-config-sort-order-retrievability-ascending = بازیابی‌پذیری صعودی
# Sort the cards by retrievability percentage, in descending order (100% to 0%, most easily retrievable to least retrievable).
deck-config-sort-order-retrievability-descending = بازیابی‌پذیری نزولی

## Timer section

deck-config-timer-title = زمان‌سنج‌ها
deck-config-maximum-answer-secs = حداکثر زمان پاسخ (ثانیه)
deck-config-maximum-answer-secs-tooltip =
    حداکثر زمانی که برای یک مرور ثبت می‌شود. اگر پاسخ‌دادن بیش از این زمان طول بکشد
    (مثلاً چون از صفحه دور شده باشید)، زمان ثبت‌شده برابر همین سقف در نظر گرفته می‌شود.
deck-config-show-answer-timer-tooltip =
    در صفحه‌ی مرور، زمان‌سنجی نشان داده می‌شود که مدت‌زمانی را
    که برای مطالعه‌ی هر کارت صرف می‌کنید می‌سنجد.
deck-config-stop-timer-on-answer = توقف زمان‌سنج هنگام نمایش پاسخ
deck-config-stop-timer-on-answer-tooltip =
    آیا زمان‌سنج روی صفحه هنگام نمایش پاسخ متوقف شود یا نه.
    این گزینه روی آمار اثری ندارد.

## Auto Advance section

deck-config-seconds-to-show-question = مدت نمایش سؤال (ثانیه)
deck-config-seconds-to-show-question-tooltip-3 = وقتی پیشرفت خودکار فعال است، چند ثانیه پیش از اجرای عملِ سؤال صبر شود. روی ۰ بگذارید تا غیرفعال شود.
deck-config-seconds-to-show-answer = مدت نمایش پاسخ (ثانیه)
deck-config-seconds-to-show-answer-tooltip-2 = وقتی پیشرفت خودکار فعال است، چند ثانیه پیش از اجرای عملِ پاسخ صبر شود. روی ۰ بگذارید تا غیرفعال شود.
deck-config-question-action-show-answer = نمایش پاسخ
deck-config-question-action-show-reminder = نمایش یادآور
deck-config-question-action = عملِ سؤال
deck-config-question-action-tool-tip = عملی که پس از نمایش سؤال و پایان زمان تعیین‌شده انجام می‌شود.
deck-config-answer-action = عملِ پاسخ
deck-config-answer-action-tooltip-2 = عملی که پس از نمایش پاسخ و پایان زمان تعیین‌شده انجام می‌شود.
deck-config-wait-for-audio-tooltip-2 = پیش از اجرای خودکار عمل سؤال یا پاسخ، تا پایان پخش صدا صبر شود.

## Audio section

deck-config-audio-title = صدا
deck-config-disable-autoplay = پخش خودکار صدا
deck-config-disable-autoplay-tooltip =
    وقتی فعال باشد، آنکی صدا را به‌صورت خودکار پخش نمی‌کند.
    می‌توانید با کلیک روی نماد صدا یا با استفاده از عمل «پخش مجدد»، صدا را دستی پخش کنید.
deck-config-skip-question-when-replaying = هنگام پخش مجدد پاسخ، سؤال پخش نشود
deck-config-always-include-question-audio-tooltip =
    آیا هنگام استفاده از عمل «پخش مجدد» در حالی که پاسخ کارت نمایش داده شده،
    صدای سؤال هم پخش شود یا نه.
## Advanced section

deck-config-advanced-title = پیشرفته
deck-config-maximum-interval-tooltip =
    حداکثر تعداد روزهایی که کارت مرور باید در انتظار بماند. وقتی فاصله‌ها به
    این سقف برسند، دکمه‌های «سخت»، «خوب» و «آسان» همگی تأخیر یکسانی می‌دهند.
    هرچه این مقدار را کوچک‌تر بگذارید، حجم کار شما بیشتر می‌شود.
deck-config-starting-ease-tooltip =
    ضریب آسانی که کارت‌های جدید با آن شروع می‌کنند. به‌صورت پیش‌فرض، دکمه‌ی «خوب» روی
    کارت تازه‌آموخته‌شده، مرور بعدی را ۲٫۵ برابر تأخیر قبلی موکول می‌کند.
deck-config-easy-bonus-tooltip =
    ضریب اضافه‌ای که هنگام ارزیابی کارت مرور با «آسان»،
    روی فاصله‌ی آن اعمال می‌شود.
deck-config-interval-modifier-tooltip =
    این ضریب روی همه‌ی مرورها اعمال می‌شود. با تنظیمات ظریف می‌توانید آنکی را
    در زمان‌بندی، محافظه‌کارتر یا تهاجمی‌تر کنید. لطفاً پیش از تغییر
    این گزینه، راهنما را بخوانید.
deck-config-hard-interval-tooltip = ضریبی که هنگام پاسخ «سخت» روی فاصله‌ی مرور اعمال می‌شود.
deck-config-new-interval-tooltip = ضریبی که هنگام پاسخ «دوباره» روی فاصله‌ی مرور اعمال می‌شود.
deck-config-minimum-interval-tooltip = حداقل فاصله‌ای که پس از پاسخ «دوباره» به کارت مرور داده می‌شود.
deck-config-custom-scheduling = زمان‌بندی سفارشی
deck-config-custom-scheduling-tooltip = روی کل مجموعه اثر می‌گذارد. مسئولیت استفاده با شماست!

## Easy Days section.

deck-config-easy-days-title = روزهای آسان
deck-config-easy-days-monday = دوشنبه
deck-config-easy-days-tuesday = سه‌شنبه
deck-config-easy-days-wednesday = چهارشنبه
deck-config-easy-days-thursday = پنجشنبه
deck-config-easy-days-friday = جمعه
deck-config-easy-days-saturday = شنبه
deck-config-easy-days-sunday = یکشنبه
deck-config-easy-days-normal = عادی
deck-config-easy-days-reduced = کم‌تر
deck-config-easy-days-minimum = حداقل
deck-config-easy-days-no-normal-days = دست‌کم یک روز باید روی «{ deck-config-easy-days-normal }» باشد.
deck-config-easy-days-change = مرورهای موجود باززمان‌بندی نمی‌شوند، مگر اینکه «{ deck-config-reschedule-cards-on-change }» در تنظیمات FSRS فعال باشد.

## Adding/renaming

deck-config-add-group = افزودن پیش‌تنظیم
deck-config-name-prompt = نام
deck-config-rename-group = تغییر نام پیش‌تنظیم
deck-config-clone-group = تکثیر پیش‌تنظیم

## Removing

deck-config-remove-group = حذف پیش‌تنظیم
deck-config-will-require-full-sync =
    این تغییر نیازمند همگام‌سازی یک‌طرفه است. اگر روی دستگاه دیگری تغییری
    ایجاد کرده‌اید و هنوز با این دستگاه همگام‌سازی نشده، لطفاً پیش از
    ادامه، اول آن را همگام‌سازی کنید.
deck-config-confirm-remove-name = «{ $name }» حذف شود؟

## Other Buttons

deck-config-save-button = ذخیره
deck-config-save-to-all-subdecks = ذخیره برای همه‌ی زیردسته‌ها
deck-config-save-and-optimize = بهینه‌سازی همه‌ی پیش‌تنظیم‌ها
deck-config-revert-button-tooltip = این تنظیم به مقدار پیش‌فرض بازگردانده شود؟

## These strings are shown via the Description button at the bottom of the
## overview screen.

deck-config-description-new-handling2 = تفسیر به‌عنوان Markdown
deck-config-description-new-handling-hint =
    ورودی را به‌عنوان Markdown پردازش می‌کند و HTML را پاک‌سازی می‌کند. وقتی فعال باشد،
    توضیحات روی صفحه‌ی تبریک هم نمایش می‌یابد.
    در آنکی 2.1.40 و قدیمی‌تر، Markdown به‌صورت متن خام دیده می‌شود.

## Warnings shown to the user

deck-config-daily-limit-will-be-capped =
    دسته‌ی والد محدودیتی برابر { $cards } کارت دارد
    که جای این محدودیت را می‌گیرد.
deck-config-reviews-too-low =
    اگر هر روز { $cards } کارت جدید اضافه کنید،
    محدودیت مرور شما باید دست‌کم { $expected } باشد.
deck-config-learning-step-above-graduating-interval = فاصله‌ی پایان یادگیری باید دست‌کم به‌اندازه‌ی آخرین مرحله‌ی یادگیری شما باشد.
deck-config-good-above-easy = فاصله‌ی آسان باید دست‌کم به‌اندازه‌ی فاصله‌ی پایان یادگیری باشد.
deck-config-relearning-steps-above-minimum-interval = حداقل فاصله‌ی فراموشی باید دست‌کم به‌اندازه‌ی آخرین مرحله‌ی یادگیری مجدد شما باشد.
deck-config-maximum-answer-secs-above-recommended = وقتی هر سؤال را کوتاه نگه دارید، آنکی می‌تواند مرورهای شما را کارآمدتر زمان‌بندی کند.
deck-config-too-short-maximum-interval = بیشینه‌ی فاصله‌ی کمتر از ۶ ماه توصیه نمی‌شود.
deck-config-ignore-before-info = (تقریباً) { $included } از { $totalCards } کارت برای بهینه‌سازی پارامترهای FSRS استفاده می‌شوند.

## Selecting a deck

deck-config-which-deck = تنظیمات کدام دسته را می‌خواهید ببینید؟

## Messages related to the FSRS scheduler

deck-config-updating-cards = به‌روزرسانی کارت‌ها: { $current_cards_count } از { $total_cards_count }…
deck-config-invalid-parameters = پارامترهای FSRS داده‌شده نامعتبرند. برای استفاده از مقادیر پیش‌فرض، آن‌ها را خالی بگذارید.
deck-config-placeholder-parameters =
    پارامترهای پیش‌فرض
    (هر از گاهی «{deck-config-optimize-button}» را بزنید تا FSRS با حافظه‌ی شما سازگارتر شود)
deck-config-manual-parameter-edit-warning = پارامترها را فقط با دکمه‌ی بهینه‌سازی تغییر دهید. ویرایش دستی به‌هیچ‌وجه توصیه نمی‌شود.
deck-config-not-enough-history = تاریخچه‌ی مرور برای انجام این عملیات کافی نیست.
deck-config-must-have-400-reviews =
    تنها { $count } مرور پیدا شد.
    برای این عملیات دست‌کم به ۴۰۰ مرور نیاز دارید.
# Numbers that control how aggressively the FSRS algorithm schedules cards
deck-config-weights = پارامترهای FSRS
deck-config-compute-optimal-weights = بهینه‌سازی پارامترهای FSRS
deck-config-optimize-button = بهینه‌سازی پیش‌تنظیم فعلی
# Indicates that a given function or label, provided via the "text" variable, operates slowly.
deck-config-slow-suffix = { $text } (کند)
deck-config-compute-button = محاسبه
deck-config-ignore-before = نادیده‌گرفتن کارت‌های مرورشده پیش از
deck-config-time-to-optimize = مدتی گذشته است — استفاده از دکمه‌ی «بهینه‌سازی همه‌ی پیش‌تنظیم‌ها» توصیه می‌شود.
deck-config-evaluate-button = ارزیابی
deck-config-desired-retention = به‌خاطرسپاری مطلوب
deck-config-historical-retention = به‌خاطرسپاری تاریخی
deck-config-smaller-is-better = عدد کوچک‌تر یعنی تطابق بهتر با تاریخچه‌ی مرورهای شما.
deck-config-steps-too-large-for-fsrs = وقتی FSRS فعال است، مراحل یک‌روزه یا بیشتر توصیه نمی‌شوند.
deck-config-get-params = دریافت پارامترها
deck-config-complete = { $num }٪ کامل شد.
deck-config-iterations = تکرار: { $count }…
deck-config-reschedule-cards-on-change = هنگام تغییر، کارت‌ها باززمان‌بندی شوند
deck-config-fsrs-tooltip =
    روی کل مجموعه اثر می‌گذارد.

    زمان‌بند تکرار با فاصله‌ی آزاد (FSRS) جایگزین الگوریتم قدیمی SuperMemo 2 (SM-2) آنکی است.
    با تخمین دقیق‌تر احتمال فراموشی کارت، کمک می‌کند در زمان برابر، مطالب بیشتری
    به خاطر بسپارید. این تنظیم میان همه‌ی پیش‌تنظیم‌ها مشترک است.

deck-config-desired-retention-tooltip =
    به‌صورت پیش‌فرض، آنکی کارت‌ها را طوری زمان‌بندی می‌کند که هنگام مرور بعدی، ۹۰٪ شانس
    به‌یادآوری داشته باشید. اگر این مقدار را زیاد کنید، آنکی کارت‌ها را پرتکرارتر نشان می‌دهد تا
    احتمال به‌یادآوری بیشتر شود؛ اگر کم کنید، کارت‌ها کم‌تر نمایش می‌یابند و بیشتر فراموش
    می‌کنید. در تغییر این مقدار محتاط باشید — مقادیر بالاتر حجم کار را به‌شدت زیاد می‌کنند و
    مقادیر پایین‌تر، با فراموشی زیادِ مطالب، دلسرد‌کننده‌اند.
deck-config-desired-retention-tooltip2 =
    مقادیر حجم کار در جعبه‌ی اطلاعات، تخمینی تقریبی است. برای دقت بیشتر از شبیه‌ساز استفاده کنید.
deck-config-historical-retention-tooltip =
    وقتی بخشی از تاریخچه‌ی مرور شما غایب باشد، FSRS باید جای خالی را پر کند. به‌صورت پیش‌فرض
    فرض می‌کند هنگام آن مرورهای قدیمی، ۹۰٪ مطالب را به‌یاد می‌آورده‌اید. اگر به‌خاطرسپاری قدیمی
    شما به‌طور محسوسی بیشتر یا کمتر از ۹۰٪ بوده، تنظیم این گزینه به FSRS کمک می‌کند مرورهای
    غایب را دقیق‌تر تخمین بزند.

    تاریخچه‌ی مرور شما ممکن است به دو دلیل ناقص باشد:
    ۱. چون از گزینه‌ی «نادیده‌گرفتن کارت‌های مرورشده پیش از» استفاده می‌کنید.
    ۲. چون قبلاً برای آزادکردن فضا مرورها را حذف کرده‌اید، یا مطالب را از برنامه‌ی
    SRS دیگری وارد کرده‌اید.

    مورد دوم به‌ندرت پیش می‌آید؛ پس مگر آنکه از گزینه‌ی اول استفاده کنید،
    احتمالاً نیازی به تغییر این گزینه ندارید.
deck-config-weights-tooltip2 =
    پارامترهای FSRS نحوه‌ی زمان‌بندی کارت‌ها را تعیین می‌کنند. آنکی با پارامترهای پیش‌فرض شروع می‌کند.
    می‌توانید از گزینه‌ی زیر برای بهینه‌سازی پارامترها بر اساس عملکرد خودتان در دسته‌هایی که
    از این پیش‌تنظیم استفاده می‌کنند بهره ببرید.
deck-config-reschedule-cards-on-change-tooltip =
    روی کل مجموعه اثر می‌گذارد و ذخیره نمی‌شود.

    این گزینه تعیین می‌کند هنگام فعال‌کردن FSRS یا بهینه‌سازی پارامترها، تاریخ موعد کارت‌ها
    تغییر کند یا نه. پیش‌فرض، باززمان‌بندی‌نکردن است: مرورهای آینده از زمان‌بندی جدید پیروی می‌کنند،
    اما حجم کار شما در همان لحظه تغییری نمی‌کند. اگر باززمان‌بندی فعال باشد، تاریخ موعد کارت‌ها
    تغییر خواهد کرد.
deck-config-reschedule-cards-warning =
    بسته به به‌خاطرسپاری مطلوب شما، این کار می‌تواند تعداد زیادی کارت را موبد کند؛
    پس هنگام جابه‌جایی اولیه از SM-2 توصیه نمی‌شود.

    از این گزینه کم استفاده کنید، چون به هر کارت یک ردیف مرور اضافه می‌کند و
    حجم مجموعه‌ی شما را بزرگ‌تر می‌کند.
deck-config-ignore-before-tooltip-2 =
    اگر تنظیم شود، کارت‌های مرورشده پیش از تاریخ داده‌شده هنگام بهینه‌سازی پارامترهای FSRS
    نادیده گرفته می‌شوند. اگر داده‌های زمان‌بندی دیگری را وارد کرده‌اید، یا روش استفاده‌تان از
    دکمه‌های پاسخ را عوض کرده‌اید، این گزینه کاربرد دارد.
deck-config-compute-optimal-weights-tooltip2 =
    وقتی دکمه‌ی بهینه‌سازی را بزنید، FSRS تاریخچه‌ی مرورهای شما را تحلیل و پارامترهایی تولید می‌کند
    که برای حافظه‌ی شما و مطالبی که می‌خوانید بهینه‌اند. اگر سختی دسته‌های شما با هم تفاوت زیاد دارد،
    بهتر است برای هرکدام پیش‌تنظیم جداگانه‌ای تعیین کنید، چون پارامترهای دسته‌های آسان و سخت
    متفاوت خواهد بود. نیازی به بهینه‌سازی پرتکرار نیست — هر چند ماه یک‌بار کافی است.

    به‌صورت پیش‌فرض، پارامترها از تاریخچه‌ی مرور همه‌ی دسته‌هایی که از پیش‌تنظیم فعلی استفاده می‌کنند
    محاسبه می‌شوند. اگر می‌خواهید تعیین کنید کدام کارت‌ها در بهینه‌سازی به کار روند، می‌توانید
    جستجو را پیش از محاسبه تنظیم کنید.

deck-config-please-save-your-changes-first = لطفاً ابتدا تغییرات خود را ذخیره کنید.
deck-config-workload-factor-change = حجم کار تقریبی: { $factor } برابر
    (در مقایسه با به‌خاطرسپاری مطلوب { $previousDR }٪)
deck-config-workload-factor-unchanged = هرچه به‌خاطرسپاری مطلوب شما بالاتر باشد، کارت‌ها پرتکرارتر نمایش داده می‌شوند.
deck-config-desired-retention-too-low = به‌خاطرسپاری مطلوب شما خیلی پایین است و می‌تواند فاصله‌های خیلی طولانی بسازد.
deck-config-desired-retention-too-high = به‌خاطرسپاری مطلوب شما خیلی بالا است و می‌تواند فاصله‌های خیلی کوتاه بسازد.

deck-config-percent-of-reviews =
    { $pct }٪ از { $reviews } مرور
deck-config-percent-input = { $pct }٪
# This message appears during FSRS parameter optimization.
deck-config-checking-for-improvement = در حال بررسی بهبود…
deck-config-optimizing-preset = بهینه‌سازی پیش‌تنظیم { $current_count } از { $total_count }…
deck-config-fsrs-must-be-enabled = ابتدا باید FSRS فعال شود.
deck-config-fsrs-params-optimal = پارامترهای FSRS در حال حاضر بهینه‌اند. وقتی پارامترها با تاریخچه‌ی مرور شما سازگار شده باشند، طبیعی است. پس از مرورهای بیشتر می‌توانید دوباره بهینه‌سازی کنید.
deck-config-fsrs-confirm-save-and-optimize = این کار همه‌ی تغییرات دیگر شما را ذخیره می‌کند. مطمئنید؟

deck-config-fsrs-params-no-reviews = مروری پیدا نشد. مطمئن شوید این پیش‌تنظیم به همه‌ی دسته‌ها (شامل زیردسته‌ها) که می‌خواهید بهینه شوند تعلق دارد و دوباره امتحان کنید.

deck-config-wait-for-audio = توقف برای صدا
deck-config-show-reminder = نمایش یادآور
deck-config-answer-again = پاسخ «دوباره»
deck-config-answer-hard = پاسخ «سخت»
deck-config-answer-good = پاسخ «خوب»
deck-config-days-to-simulate = تعداد روزهای شبیه‌سازی
deck-config-desired-retention-below-optimal = به‌خاطرسپاری مطلوب شما از مقدار بهینه پایین‌تر است. افزایش آن توصیه می‌شود.
# Description of the y axis in the FSRS simulation
# diagram (Deck options -> FSRS) showing the total number of
# cards that can be recalled or retrieved on a specific date.
deck-config-fsrs-simulator-experimental = شبیه‌ساز FSRS (آزمایشی)
deck-config-fsrs-simulate-desired-retention-experimental = شبیه‌ساز به‌خاطرسپاری مطلوب FSRS (آزمایشی)
deck-config-fsrs-simulate-save-preset = پس از بهینه‌سازی، پیش از اجرای شبیه‌ساز، پیش‌تنظیم دسته‌ی خود را ذخیره کنید.
deck-config-fsrs-desired-retention-help-me-decide-experimental = کمکم تصمیم بگیر (آزمایشی)
deck-config-additional-new-cards-to-simulate = کارت‌های جدید اضافی برای شبیه‌سازی
deck-config-simulate = شبیه‌سازی
deck-config-clear-last-simulate = پاک‌کردن شبیه‌سازی آخر
deck-config-fsrs-simulator-radio-count = مرورها
deck-config-advanced-settings = تنظیمات پیشرفته
deck-config-smooth-graph = نمودار هموار
deck-config-suspend-leeches = تعلیق زالوها
deck-config-save-options-to-preset = ذخیره‌ی تغییرات در پیش‌تنظیم
deck-config-save-options-to-preset-confirm = گزینه‌های پیش‌تنظیم فعلی با گزینه‌هایی که هماکنون در شبیه‌ساز تعیین شده‌اند بازنویسی شوند؟
# Radio button in the FSRS simulation diagram (Deck options -> FSRS) selecting
# to show the total number of cards that can be recalled or retrieved on a
# specific date.
deck-config-fsrs-simulator-radio-memorized = حفظ‌شده
deck-config-fsrs-simulator-radio-efficiency = بازدهی
deck-config-fsrs-simulator-ratio-tooltip2 = { $time } کارت حفظ‌شده در ساعت

## Messages related to the FSRS scheduler’s health check. The health check determines whether the correlation between FSRS predictions and your memory is good or bad. It can be optionally triggered as part of the "Optimize" function.

# Checkbox
deck-config-health-check = هنگام بهینه‌سازی، سلامت بررسی شود
# Message box showing the result of the health check
deck-config-fsrs-bad-fit-warning = بررسی سلامت:
    حافظه‌ی شما برای FSRS پیش‌بینی‌پذیر نیست. پیشنهادها:

    - کارت‌هایی را که پیوسته فراموش می‌کنید تعلیق کنید یا بازنویسی کنید.
    - از دکمه‌های پاسخ به‌صورت یکنواخت استفاده کنید. یادتان باشد «سخت» نمره‌ی قبولی است، نه ردیتی.
    - پیش از حفظ‌کردن، بفهمید.

    اگر این پیشنهادها را به کار ببندید، عملکرد معمولاً در ماه‌های آینده بهتر می‌شود.
# Message box showing the result of the health check
deck-config-fsrs-good-fit = بررسی سلامت:
    FSRS می‌تواند خود را با حافظه‌ی شما خوب تطبیق دهد.

## NO NEED TO TRANSLATE. This text is no longer used by Anki, and will be removed in the future.

deck-config-description-new-handling = نحوه‌ی پردازش آنکی 2.1.41+
deck-config-fsrs-simulator-radio-ratio = نسبت زمان / حفظ‌شده
# $time here is pre-formatted e.g. "10 Seconds"
deck-config-fsrs-simulator-ratio-tooltip = { $time } برای هر کارت حفظ‌شده
deck-config-unable-to-determine-desired-retention =
    تعیین حداقل به‌خاطرسپاری پیشنهادی ممکن نیست.
deck-config-predicted-minimum-recommended-retention = حداقل به‌خاطرسپاری پیشنهادی: { $num }
deck-config-compute-minimum-recommended-retention = حداقل به‌خاطرسپاری پیشنهادی
deck-config-compute-optimal-retention-tooltip4 =
    این ابزار می‌کوشد مقدار به‌خاطرسپاری مطلوبی را بیابد که بیشترین مطلب را در
    کمترین زمان یاد بگیرید. عدد محاسبه‌شده می‌تواند هنگام تعیین به‌خاطرسپاری مطلوب شما
    راهنما باشد. اگر حاضرید برای رسیدن به نرخ به‌یادآوری بالاتر وقت بیشتری بگذارید،
    ممکن است مقدار بالاتری را انتخاب کنید. پایین‌تر از حداقل گذاشتن این مقدار توصیه نمی‌شود،
    چون به‌دلیل نرخ فراموشی بالا، حجم کار را بیشتر می‌کند.
deck-config-plotted-on-x-axis = (روی محور X رسم می‌شود)
deck-config-a-100-day-interval =
    فاصله‌ی ۱۰۰ روزه به { $days } روز تبدیل می‌شود.

deck-config-fsrs-simulator-y-axis-title-time = زمان مرور در روز
deck-config-fsrs-simulator-y-axis-title-count = تعداد مرور در روز
deck-config-fsrs-simulator-y-axis-title-memorized = کل حفظ‌شده‌ها
deck-config-bury-siblings = مخفی‌کردن هم‌یادداشت‌ها
deck-config-do-not-bury = هم‌یادداشت‌ها مخفی نشوند
deck-config-bury-if-new = اگر جدید بود، مخفی شود
deck-config-bury-if-new-or-review = اگر جدید یا مرور بود، مخفی شود
deck-config-bury-if-new-review-or-interday = اگر جدید، مرور یا یادگیری بین‌روزه بود، مخفی شود
deck-config-bury-tooltip =
    هم‌یادداشت‌ها کارت‌های دیگرِ همان یادداشت هستند (مثلاً کارت‌های رو→زبر، یا
    جاخالی‌های دیگر از همان متن).

    وقتی این گزینه خاموش است، ممکن است چند کارت از یک یادداشت در یک روز
    دیده شوند. وقتی روشن است، آنکی هم‌یادداشت‌ها را خودکار *مخفی* می‌کند و تا روز بعد
    پنهان می‌شان. این گزینه به شما امکان می‌دهد انتخاب کنید هنگام پاسخ‌دادن به یکی از
    کارت‌ها، کدام انواع کارت مخفی شوند.

    با زمان‌بند نسخه‌ی ۳، کارت‌های یادگیری بین‌روزه هم می‌توانند مخفی شوند. کارت‌های
    یادگیری بین‌روزه کارت‌هایی هستند که مرحله‌ی یادگیری فعلیشان یک روز یا بیشتر است.
deck-config-seconds-to-show-question-tooltip = وقتی پیشرفت خودکار فعال است، چند ثانیه پیش از نمایش پاسخ صبر شود. روی ۰ بگذارید تا غیرفعال شود.
deck-config-answer-action-tooltip = عملی که پیش از رفتن خودکار به کارت بعدی، روی کارت فعلی انجام می‌شود.
deck-config-wait-for-audio-tooltip = پیش از نمایش خودکار پاسخ یا سؤال بعدی، تا پایان پخش صدا صبر شود.
deck-config-ignore-before-tooltip =
    اگر تنظیم شود، مرورهای پیش از تاریخ داده‌شده هنگام بهینه‌سازی و ارزیابی پارامترهای FSRS
    نادیده گرفته می‌شوند. اگر داده‌های زمان‌بندی دیگری را وارد کرده‌اید، یا روش استفاده‌تان از
    دکمه‌های پاسخ را عوض کرده‌اید، این گزینه کاربرد دارد.
deck-config-compute-optimal-retention-tooltip =
    این ابزار فرض می‌کند از صفر کارت شروع می‌کنید و می‌کوشد برآورد کند در بازه‌ی زمانی تعیین‌شده
    چقدر مطلب را می‌توانید در حافظه نگه دارید. به‌خاطرسپاری تخمینی به‌شدت به ورودی‌های شما وابسته است و اگر
    با ۰٫۹ تفاوت محسوسی دارد، نشانه‌ی آن است که زمان روزانه‌ای که کنار گذاشته‌اید برای تعداد کارت‌هایی که
    می‌خواهید یاد بگیرید، کم یا زیاد است. این عدد به‌عنوان مرجع کاربرد دارد، اما کپی‌کردنش در فیلد
    به‌خاطرسپاری مطلوب توصیه نمی‌شود.
deck-config-health-check-tooltip1 = اگر FSRS نتواند خود را با حافظه‌ی شما تطبیق دهد، هشداری نمایش می‌دهد.
deck-config-health-check-tooltip2 = بررسی سلامت فقط با «بهینه‌سازی پیش‌تنظیم فعلی» انجام می‌شود.

deck-config-compute-optimal-retention = محاسبه‌ی حداقل به‌خاطرسپاری پیشنهادی
deck-config-predicted-optimal-retention = حداقل به‌خاطرسپاری پیشنهادی: { $num }
deck-config-weights-tooltip =
    پارامترهای FSRS نحوه‌ی زمان‌بندی کارت‌ها را تعیین می‌کنند. آنکی با پارامترهای پیش‌فرض شروع می‌کند. وقتی
    به بیش از ۱۰۰۰ مرور رسیدید، می‌توانید از گزینه‌ی زیر برای بهینه‌سازی پارامترها بر اساس عملکرد خودتان در دسته‌هایی که
    از این پیش‌تنظیم استفاده می‌کنند بهره ببرید.
deck-config-compute-optimal-weights-tooltip =
    پس از ۱۰۰۰ مرور و بیشتر در آنکی، می‌توانید با دکمه‌ی بهینه‌سازی، تاریخچه‌ی مرورهای خود را تحلیل کنید
    و پارامترهایی بسازید که برای حافظه‌ی شما و مطالبی که می‌خوانید بهینه‌اند.
    اگر دسته‌هایی با سختی بسیار متفاوت دارید، بهتر است برایشان پیش‌تنظیم جداگانه بگذارید، چون پارامترهای
    دسته‌های آسان و سخت متفاوت خواهد بود. نیازی به بهینه‌سازی پرتکرار نیست — هر چند ماه یک‌بار کافی است.

    به‌صورت پیش‌فرض، پارامترها از تاریخچه‌ی مرور همه‌ی دسته‌هایی که از پیش‌تنظیم فعلی استفاده می‌کنند
    محاسبه می‌شوند. اگر می‌خواهید تعیین کنید کدام کارت‌ها در بهینه‌سازی به کار روند، می‌توانید
    جستجو را پیش از محاسبه تنظیم کنید.
deck-config-compute-optimal-retention-tooltip2 =
    این ابزار فرض می‌کند از صفر کارتِ آموخته شروع می‌کنید و می‌کوشد مقدار به‌خاطرسپاری مطلوبی را بیابد
    که بیشترین مطلب را در کمترین زمان یاد بگیرد. این عدد می‌تواند هنگام تعیین به‌خاطرسپاری مطلوب شما
    راهنما باشد. اگر حاضرید وقت مطالعه‌ی بیشتری را با نرخ به‌یادآوری بالاتر مبادله کنید، ممکن است مقدار
    بالاتری را انتخاب کنید. پایین‌تر از حداقل گذاشتن این مقدار توصیه نمی‌شود، چون بدون فایده، کار را بیشتر می‌کند.
deck-config-compute-optimal-retention-tooltip3 =
    این ابزار فرض می‌کند از صفر کارتِ آموخته شروع می‌کنید و می‌کوشد مقدار به‌خاطرسپاری مطلوبی را بیابد
    که بیشترین مطلب را در کمترین زمان یاد بگیرد. برای شبیه‌سازی دقیق فرایند یادگیری شما، این قابلیت
    به حداقل ۴۰۰ مرور نیاز دارد. عدد محاسبه‌شده می‌تواند هنگام تعیین به‌خاطرسپاری مطلوب شما راهنما باشد.
    اگر حاضرید وقت مطالعه‌ی بیشتری را با نرخ به‌یادآوری بالاتر مبادله کنید، ممکن است مقدار بالاتری را
    انتخاب کنید. پایین‌تر از حداقل گذاشتن این مقدار توصیه نمی‌شود، چون به‌دلیل نرخ فراموشی بالا،
    حجم کار را بیشتر می‌کند.
deck-config-seconds-to-show-question-tooltip-2 = وقتی پیشرفت خودکار فعال است، چند ثانیه پیش از نمایش پاسخ صبر شود. روی ۰ بگذارید تا غیرفعال شود.
deck-config-invalid-weights = پارامترها یا باید برای استفاده از مقادیر پیش‌فرض خالی بمانند، یا باید ۱۷ عدد جدا با کاما باشند.
deck-config-fsrs-on-all-clients =
    مطمئن شوید همه‌ی نسخه‌های آنکی شما Anki(Mobile) 23.10+ یا AnkiDroid 2.17+ باشند. اگر
    یکی از دستگاه‌های شما قدیمی باشد، FSRS درست کار نمی‌کند.
deck-config-optimize-all-tip = با دکمه‌ی کنارِ «ذخیره» می‌توانید همه‌ی پیش‌تنظیم‌ها را یکجا بهینه‌سازی کنید.
