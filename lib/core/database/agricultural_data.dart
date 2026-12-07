// Agricultural Expert seed data (source: Amr) - plants, diseases, medicines, prevention methods and relationships
import 'package:sqflite/sqflite.dart';

// ===== 1. Plants (نبات) =====
const List<Map<String, Object?>> plantsSeedData = [
  {
    'id': 'p1',
    'name_ar': 'القمح',
    'name_en': 'Wheat',
    'scientific_name': 'Triticum aestivum',
    'local_names': 'قمح، حنطة، بر',
    'description': 'من أهم محاصيل الحبوب الغذائية في العالم، نبات حولي عشبي ينتج حبوباً تُطحن لإنتاج الدقيق المستخدم في الخبز والمعكرونة. يصل ارتفاعه إلى نحو 60–120 سم وله سنبلة مركبة.',
    'plant_family': 'النجيلية (Poaceae)',
    'plant_type': 'محصول حبوب شتوي',
    'origin': 'الهلال الخصيب (جنوب غرب آسيا)',
    'suitable_climate': 'يناسبه المناخ المعتدل البارد في النمو الخضري والدافئ الجاف عند النضج؛ حرارة الإنبات المثلى 15–20°م، ويتحمل البرودة الشتوية، ويتضرر من الحرارة فوق 32°م أثناء امتلاء الحبوب.',
    'suitable_soil': 'تربة طينية طميية جيدة الصرف، pH بين 6 و7.5، وتتحمل ملوحة متوسطة.',
    'irrigation_requirements': 'يحتاج نحو 450–650 ملم ماء خلال الموسم؛ تُعطى الريات الحرجة عند التفريع والاستطالة والإسبال وامتلاء الحبوب، ويجب تجنب الغرق.',
    'cultivation_information': 'تُزرع في الخريف (أكتوبر–ديسمبر في المنطقة العربية) بمعدل بذار 120–150 كجم/هكتار وعمق 3–5 سم، وتُسمّد بالنيتروجين على دفعات، ويُحصد عند اصفرار السنابل وجفاف الحبوب (رطوبة 13–14%).',
    'general_notes': 'من آفاته الصدأ الأصفر والأسود وعفن الجذور والمن؛ يُنصح باستخدام أصناف مقاومة ودورة زراعية مع البقوليات. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p2',
    'name_ar': 'الشعير',
    'name_en': 'Barley',
    'scientific_name': 'Hordeum vulgare',
    'local_names': 'شعير',
    'description': 'محصول حبوب حولي يُستخدم علفاً للحيوان وفي صناعة المولت والغذاء، ويتميز بقدرته على تحمل الجفاف والملوحة أكثر من القمح.',
    'plant_family': 'النجيلية (Poaceae)',
    'plant_type': 'محصول حبوب شتوي',
    'origin': 'الهلال الخصيب وشمال أفريقيا',
    'suitable_climate': 'يتحمل الجفاف والبرودة؛ يُزرع في المناطق الهامشية بأمطار 250–400 ملم ويعطي نضجاً مبكراً.',
    'suitable_soil': 'يتحمل الأراضي الفقيرة والمالحة نسبياً، ويفضل التربة الطميية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'احتياجه المائي أقل من القمح (نحو 300–500 ملم)، ويكفيه ريتان إلى ثلاث ريات تكميلية في الزراعة المطرية.',
    'cultivation_information': 'تُزرع بذوره في الخريف بمعدل 100–140 كجم/هكتار، وينضج خلال 100–130 يوماً، ويُحصد عند جفاف السنابل.',
    'general_notes': 'حساس للتبقع الشبكي والبياض الدقيقي؛ تجنب الزراعة المتتالية في الحقل نفسه. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p3',
    'name_ar': 'الذرة الصفراء',
    'name_en': 'Maize (Corn)',
    'scientific_name': 'Zea mays',
    'local_names': 'ذرة شامية، ذرة، درة',
    'description': 'محصول حبوب صيفي حولي مرتفع الإنتاجية ينمو حتى 2–3 م، تُستعمل حبوبه علفاً وفي الصناعات الغذائية والنشا والزيوت.',
    'plant_family': 'النجيلية (Poaceae)',
    'plant_type': 'محصول حبوب صيفي',
    'origin': 'أمريكا الوسطى (المكسيك)',
    'suitable_climate': 'محصول دافئ؛ حرارة الإنبات المثلى 18–25°م، وأفضل نمو بين 21 و30°م، ويتضرر بالصقيع.',
    'suitable_soil': 'تربة طميية عميقة خصبة جيدة الصرف pH 5.8–7.',
    'irrigation_requirements': 'يحتاج 500–800 ملم ماء في الموسم، وأكثر المراحل حساسية للعطش مرحلة التزهير والحريرة.',
    'cultivation_information': 'تُزرع في الربيع والصيف على خطوط بمسافة 60–75 سم، وعمق 4–6 سم، مع تسميد نيتروجيني عالٍ، ويُحصد بعد 100–140 يوماً حسب الصنف.',
    'general_notes': 'من آفاته ثاقبة الذرة والدودة القارضة؛ تتأثر بالأفلاتوكسين عند سوء التخزين. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p4',
    'name_ar': 'الأرز',
    'name_en': 'Rice',
    'scientific_name': 'Oryza sativa',
    'local_names': 'رز، أرز',
    'description': 'محصول حبوب غذائي رئيسي لأكثر من نصف سكان العالم، ينمو عادة في ظروف مغمورة بالماء، ارتفاعه 80–120 سم.',
    'plant_family': 'النجيلية (Poaceae)',
    'plant_type': 'محصول حبوب صيفي',
    'origin': 'جنوب وجنوب شرق آسيا',
    'suitable_climate': 'مناخ دافئ رطب؛ حرارة مثلى 25–35°م، وموسم نمو 110–150 يوماً.',
    'suitable_soil': 'تربة طينية أو طينية طميية تحتفظ بالماء، pH 5.5–7، ويتأثر بالملوحة الزائدة.',
    'irrigation_requirements': 'من أعلى المحاصيل استهلاكاً للمياه؛ نحو 1000–1500 ملم أو أكثر، ويُحافظ على ارتفاع ماء 5–10 سم في الحقل.',
    'cultivation_information': 'يُنقل الشتل بعمر 25–30 يوماً أو يُبذر مباشرة، ويُسمّد بالنيتروجين على دفعات، ويُصرف الماء قبل الحصاد بأسبوعين.',
    'general_notes': 'من أمراضه اللفحة (Blast) والبقع البنية؛ هناك أنظمة ري متقطع توفر الماء. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p5',
    'name_ar': 'الطماطم',
    'name_en': 'Tomato',
    'scientific_name': 'Solanum lycopersicum',
    'local_names': 'بندورة، طماطم، قوطة',
    'description': 'نبات خضري حولي (يُزرع حولياً) ينتج ثماراً لحمية غنية بالليكوبين وفيتامينات A وC، ويُستهلك طازجاً ومصنعاً.',
    'plant_family': 'الباذنجانية (Solanaceae)',
    'plant_type': 'محصول خضر صيفي وشتوي محمي',
    'origin': 'غرب أمريكا الجنوبية (بيرو والإكوادور)',
    'suitable_climate': 'حرارة مثلى نهاراً 21–27°م وليلاً 15–18°م؛ يتوقف عقد الثمار فوق 35°م أو تحت 10°م.',
    'suitable_soil': 'تربة طميية رملية خصبة جيدة الصرف، pH 6–6.8.',
    'irrigation_requirements': 'يحتاج 400–600 ملم ماء، ويُفضل الري بالتنقيط بانتظام لتجنب تشقق الثمار وتعفن الطرف الزهري.',
    'cultivation_information': 'تُنتج الشتلات في مشتل لمدة 4–6 أسابيع ثم تُشتل على مسافة 40–50 سم، وتُدعَّم وتُقلَّم، وتُسمَّد بالبوتاسيوم والكالسيوم، وتبدأ الإنتاج بعد 60–90 يوماً.',
    'general_notes': 'آفاته الذبابة البيضاء والتوتا أبسلوتا واللفحة المتأخرة؛ تُستعمل أصناف مقاومة للفيروسات. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p6',
    'name_ar': 'البطاطس',
    'name_en': 'Potato',
    'scientific_name': 'Solanum tuberosum',
    'local_names': 'بطاطا، بطاطس',
    'description': 'محصول درني حولي ينتج درنات نشوية غنية بالكربوهيدرات وفيتامين C والبوتاسيوم، ويحتل المرتبة الرابعة عالمياً بين المحاصيل الغذائية.',
    'plant_family': 'الباذنجانية (Solanaceae)',
    'plant_type': 'محصول درني',
    'origin': 'جبال الأنديز (بيرو وبوليفيا)',
    'suitable_climate': 'يفضل المناخ المعتدل البارد؛ حرارة مثلى لتكوين الدرنات 15–20°م، ويتوقف التدرن فوق 28°م.',
    'suitable_soil': 'تربة رملية طميية خفيفة جيدة التهوية pH 5–6.5.',
    'irrigation_requirements': 'يحتاج 500–700 ملم ماء ويتطلب رطوبة منتظمة خصوصاً عند بدء التدرن.',
    'cultivation_information': 'تُزرع درنات التقاوي بعمق 8–10 سم ومسافة 25–30 سم بين الدرنات، ويُعمل تكويم للتربة حول النباتات، ويُحصد بعد 90–120 يوماً.',
    'general_notes': 'من أمراضه اللفحة المتأخرة والعفن الطري؛ استخدم تقاوي معتمدة خالية من الأمراض. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p7',
    'name_ar': 'البصل',
    'name_en': 'Onion',
    'scientific_name': 'Allium cepa',
    'local_names': 'بصل',
    'description': 'نبات ثنائي الحول يُزرع حولياً لإنتاج الأبصال المستخدمة غذاءً وتابلاً، ويحتوي على مركبات كبريتية ذات خصائص مضادة للميكروبات.',
    'plant_family': 'الثومية / الأمارليسية (Amaryllidaceae)',
    'plant_type': 'محصول خضر بصلي',
    'origin': 'آسيا الوسطى',
    'suitable_climate': 'يفضل مناخاً بارداً في النمو الخضري ودافئاً جافاً عند تكوين الأبصال؛ يتأثر تكوين البصلة بطول النهار.',
    'suitable_soil': 'تربة طميية رملية خفيفة جيدة الصرف pH 6–7، ويتأثر بالملوحة.',
    'irrigation_requirements': 'يحتاج 350–550 ملم ماء، ويتوقف الري قبل الحصاد بـ 2–3 أسابيع.',
    'cultivation_information': 'يُزرع بالبذور في مشتل ثم يُشتل بعمر 6–8 أسابيع على مسافة 8–10 سم، ويُحصد عند سقوط 70% من الأوراق، ثم يُجفف (تعليج).',
    'general_notes': 'آفاته التربس والعفن الأبيض؛ الدورة الزراعية ضرورية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p8',
    'name_ar': 'الثوم',
    'name_en': 'Garlic',
    'scientific_name': 'Allium sativum',
    'local_names': 'ثوم',
    'description': 'نبات بصلي معمّر يُزرع حولياً، يُستخدم فصوصه تابلاً ودواءً شعبياً لاحتوائه على الأليسين.',
    'plant_family': 'الثومية / الأمارليسية (Amaryllidaceae)',
    'plant_type': 'محصول خضر بصلي',
    'origin': 'آسيا الوسطى',
    'suitable_climate': 'يفضل الشتاء البارد المعتدل في بداية النمو ثم دفئاً قبل النضج.',
    'suitable_soil': 'تربة طميية جيدة الصرف غنية بالمادة العضوية pH 6–7.',
    'irrigation_requirements': 'احتياجه المائي 350–450 ملم، ويُقلل الري عند اكتمال نمو الرؤوس.',
    'cultivation_information': 'تُزرع الفصوص في الخريف بعمق 3–5 سم على مسافة 8–10 سم، ويُحصد بعد 150–200 يوماً عند اصفرار الأوراق وتُجفف قبل التخزين.',
    'general_notes': 'يُحفظ في مكان جاف جيد التهوية؛ حساس للعفن الأبيض والتفحم. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p9',
    'name_ar': 'الخيار',
    'name_en': 'Cucumber',
    'scientific_name': 'Cucumis sativus',
    'local_names': 'خيار، قثاء',
    'description': 'نبات عشبي حولي زاحف أو متسلق يُنتج ثماراً مائية تُستهلك طازجة أو مخللة، وهو منخفض السعرات.',
    'plant_family': 'القرعية (Cucurbitaceae)',
    'plant_type': 'محصول خضر صيفي ومحمي',
    'origin': 'جنوب آسيا (الهند)',
    'suitable_climate': 'يحتاج دفئاً؛ حرارة مثلى 22–28°م، ويتضرر تحت 10°م.',
    'suitable_soil': 'تربة طميية رملية خصبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'احتياجه 350–500 ملم؛ ري منتظم بالتنقيط ضروري لتفادي مرارة الثمار.',
    'cultivation_information': 'يُزرع بذوراً بعمق 2–3 سم، ويُدعم على شبكة في الزراعة المحمية، ويبدأ الحصاد بعد 45–60 يوماً.',
    'general_notes': 'يصاب بالبياض الدقيقي والزغبي والعنكبوت الأحمر. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p10',
    'name_ar': 'الفلفل',
    'name_en': 'Pepper (Bell and Chili)',
    'scientific_name': 'Capsicum annuum',
    'local_names': 'فلفل، فليفلة، بيبر',
    'description': 'نبات عشبي حولي ينتج ثماراً حلوة أو حارة غنية بفيتامين C، وحدّتها ناتجة عن الكابسيسين.',
    'plant_family': 'الباذنجانية (Solanaceae)',
    'plant_type': 'محصول خضر صيفي ومحمي',
    'origin': 'أمريكا الوسطى والجنوبية',
    'suitable_climate': 'حرارة مثلى 20–30°م؛ يسقط الزهر عند ارتفاع الحرارة فوق 35°م.',
    'suitable_soil': 'تربة طميية خصبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'يحتاج 600–900 ملم ماء بانتظام، ويُفضل الري بالتنقيط.',
    'cultivation_information': 'يُنتج الشتل في المشتل 6–8 أسابيع ثم يُنقل على مسافة 40–50 سم، ويبدأ الحصاد بعد 70–90 يوماً من الشتل.',
    'general_notes': 'آفاته المن والذبابة البيضاء والبايضاء الدقيقي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p11',
    'name_ar': 'الباذنجان',
    'name_en': 'Eggplant (Aubergine)',
    'scientific_name': 'Solanum melongena',
    'local_names': 'باذنجان',
    'description': 'نبات عشبي حولي ينتج ثماراً إسفنجية بنفسجية غالباً، تُطبخ ولا تؤكل نيئة عادة.',
    'plant_family': 'الباذنجانية (Solanaceae)',
    'plant_type': 'محصول خضر صيفي',
    'origin': 'جنوب آسيا (الهند)',
    'suitable_climate': 'يحتاج دفئاً؛ حرارة مثلى 22–30°م، ويتأثر بالبرودة جداً.',
    'suitable_soil': 'تربة طميية خصبة جيدة الصرف pH 5.5–6.8.',
    'irrigation_requirements': 'يحتاج 500–800 ملم ماء بانتظام.',
    'cultivation_information': 'تُشتل الشتلات على مسافة 50–60 سم، ويبدأ الحصاد بعد 70–100 يوماً من الشتل ويُقطف والثمار لامعة.',
    'general_notes': 'حساس لحشرة المن والعنكبوت الأحمر والذبول الفيرتيسيلي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p12',
    'name_ar': 'الزيتون',
    'name_en': 'Olive',
    'scientific_name': 'Olea europaea',
    'local_names': 'زيتون',
    'description': 'شجرة دائمة الخضرة معمرة يصل عمرها لمئات السنين، تُنتج ثماراً تُستخدم للأكل وعصر الزيت، وهي رمز زراعي لحوض المتوسط.',
    'plant_family': 'الزيتونية (Oleaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'حوض البحر المتوسط (الشرق الأوسط)',
    'suitable_climate': 'مناخ متوسطي: صيف حار جاف وشتاء معتدل بارد؛ تحتاج ساعات برودة 200–400 ساعة تحت 7°م للتزهير، وتتضرر عند أقل من -7°م.',
    'suitable_soil': 'تتحمل التربة الفقيرة الكلسية جيدة الصرف، pH 6.5–8، ولا تتحمل غدق الماء.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي أمطار 400–600 ملم أو ري تكميلي، وتزداد الإنتاجية بالري المنتظم.',
    'cultivation_information': 'تتكاثر بالعقل أو التطعيم، تُزرع على مسافات 6–8 م، وتُقلَّم سنوياً، وتبدأ الإنتاج بعد 3–5 سنوات وتصل للإنتاج الكامل بعد 8–10 سنوات، ويُقطف في الخريف والشتاء.',
    'general_notes': 'من آفاتها ذبابة ثمار الزيتون وعين الطاووس؛ تظهر ظاهرة المعاومة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p13',
    'name_ar': 'نخيل التمر',
    'name_en': 'Date Palm',
    'scientific_name': 'Phoenix dactylifera',
    'local_names': 'نخل، نخلة، تمر',
    'description': 'شجرة نخيل ثنائية المسكن معمرة قد تصل إلى 20–25 م، تُنتج التمور الغنية بالسكريات والألياف، وهي من أقدم الأشجار المزروعة في المنطقة العربية.',
    'plant_family': 'النخيلية (Arecaceae)',
    'plant_type': 'شجرة مثمرة صحراوية',
    'origin': 'شبه الجزيرة العربية وبلاد الرافدين (حسب الرأي الراجح)',
    'suitable_climate': 'مناخ صحراوي حار جاف؛ ينضج التمر في صيف طويل حار قليل المطر، وتتحمل الحرارة حتى 50°م وبرودة حتى -5°م لفترات قصيرة.',
    'suitable_soil': 'تتحمل الأراضي الرملية والمالحة نسبياً، وتفضل تربة عميقة جيدة الصرف.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم ماء سنوياً، وتتحمل جفافاً عابراً لكن جذورها تحتاج مياهاً جوفية.',
    'cultivation_information': 'تتكاثر بالفسائل، تُزرع على مسافة 8–10 م، وتُلقَّح اصطناعياً بنقل حبوب اللقاح من النخيل الذكر، وتُنتج بعد 4–5 سنوات.',
    'general_notes': 'من آفاتها سوسة النخيل الحمراء وحشرة الدوباس؛ ينبغي العناية بالتقليم والتكميم. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p14',
    'name_ar': 'العنب',
    'name_en': 'Grape',
    'scientific_name': 'Vitis vinifera',
    'local_names': 'عنب، دوالي، كروم',
    'description': 'نبات متسلق خشبي معمر يحمل عناقيد من الثمار تُؤكل طازجة أو تُجفف زبيباً أو تُعصر عصيراً.',
    'plant_family': 'العنبية (Vitaceae)',
    'plant_type': 'نبات متسلق مثمر معمر',
    'origin': 'جنوب القوقاز والشرق الأدنى',
    'suitable_climate': 'مناخ متوسطي وقاري؛ يحتاج برودة شتوية وصيفاً حاراً جافاً، ويتضرر من الصقيع الربيعي.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5، ويتحمل التربة الكلسية نسبياً.',
    'irrigation_requirements': 'يحتاج 500–800 ملم، ويُقلل الري عند النضج لتحسين السكر.',
    'cultivation_information': 'تُزرع العقل أو الشتلات على مسافة 2–3 م، ويُقلَّم شتاءً بشكل جائر، ويبدأ الإثمار بعد 2–3 سنوات.',
    'general_notes': 'أمراضه البياض الدقيقي والزغبي؛ يتطلب تقليماً سنوياً منتظماً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p15',
    'name_ar': 'البرتقال',
    'name_en': 'Sweet Orange',
    'scientific_name': 'Citrus × sinensis',
    'local_names': 'برتقال، برتقان',
    'description': 'شجرة حمضيات دائمة الخضرة ارتفاعها 6–10 م، ثمارها غنية بفيتامين C، وهي من أهم أشجار الفاكهة تجارياً.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب الصين وجنوب شرق آسيا',
    'suitable_climate': 'مناخ دافئ شبه استوائي؛ حرارة مثلى 23–30°م، وتتضرر عند أقل من -2°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5، ولا تتحمل غدق الماء أو الملوحة العالية.',
    'irrigation_requirements': 'تحتاج 900–1200 ملم سنوياً؛ ري منتظم يومياً أو كل بضعة أيام في الصيف.',
    'cultivation_information': 'تُطعَّم على أصل مثل النارنج، وتُزرع على مسافة 5–6 م، وتبدأ الإثمار بعد 3–4 سنوات، ويُقطف عند اكتمال التلوين.',
    'general_notes': 'آفاتها الذبابة البيضاء ومرض التدهور السريع؛ يلزم تسميد بالمغذيات الصغرى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p16',
    'name_ar': 'القطن',
    'name_en': 'Cotton',
    'scientific_name': 'Gossypium hirsutum',
    'local_names': 'قطن',
    'description': 'نبات ليفي حولي ينتج ألياف القطن الطبيعية من لوزاته، ويُستخرج من بذوره زيت وكسبة علفية.',
    'plant_family': 'الخبازية (Malvaceae)',
    'plant_type': 'محصول ألياف صيفي',
    'origin': 'أمريكا الوسطى',
    'suitable_climate': 'محصول دافئ؛ حرارة مثلى 25–35°م، يحتاج موسماً خالياً من الصقيع لا يقل عن 180 يوماً.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.5، وتتحمل ملوحة متوسطة.',
    'irrigation_requirements': 'يحتاج 700–1300 ملم حسب المنطقة، ويُوقف الري عند تفتح اللوزات.',
    'cultivation_information': 'يُزرع في الربيع على خطوط، ويُخف بعد الإنبات، ويُجنى يدوياً أو آلياً بعد 150–180 يوماً.',
    'general_notes': 'آفاته دودة اللوز والمن والذبابة البيضاء. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p17',
    'name_ar': 'قصب السكر',
    'name_en': 'Sugarcane',
    'scientific_name': 'Saccharum officinarum',
    'local_names': 'قصب، قصب السكر',
    'description': 'عشب معمر مرتفع يصل ارتفاعه 3–5 م، تحتوي سيقانه على نسبة عالية من السكروز ويُستخلص منها السكر.',
    'plant_family': 'النجيلية (Poaceae)',
    'plant_type': 'محصول سكري معمر',
    'origin': 'غينيا الجديدة وجنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي ودافئ؛ حرارة مثلى 25–32°م ويتضرر بالصقيع.',
    'suitable_soil': 'تربة طميية عميقة خصبة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'يحتاج 1500–2500 ملم ماء سنوياً، ويُوقف الري قبل الحصاد لرفع السكر.',
    'cultivation_information': 'يُزرع بالعقل الساقية (القطع) بعمق 10–15 سم، وينضج بعد 10–14 شهراً، ويعطي عدة خلفات.',
    'general_notes': 'من آفاته ثاقبة القصب؛ يُحصد عند أعلى نسبة سكر. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p18',
    'name_ar': 'الفول',
    'name_en': 'Faba Bean',
    'scientific_name': 'Vicia faba',
    'local_names': 'فول، فول مدمس',
    'description': 'نبات بقولي حولي منتصب يُنتج بذوراً غنية بالبروتين، ويُثبّت النيتروجين الجوي في التربة.',
    'plant_family': 'البقولية (Fabaceae)',
    'plant_type': 'محصول بقولي شتوي',
    'origin': 'الشرق الأدنى وحوض المتوسط',
    'suitable_climate': 'يفضل مناخاً بارداً معتدلاً؛ حرارة مثلى 15–20°م، ويتضرر من الحرارة العالية والصقيع الشديد.',
    'suitable_soil': 'تربة طينية طميية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'يحتاج 300–500 ملم ماء؛ ريات خفيفة ومنتظمة خصوصاً عند الإزهار.',
    'cultivation_information': 'يُزرع في الخريف على مسافة 20–25 سم بين النباتات، ويحتاج تسميداً فوسفورياً، ويُحصد بعد 120–150 يوماً.',
    'general_notes': 'آفاته الهالوك والمن؛ يُحسّن خصوبة التربة في الدورة الزراعية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p19',
    'name_ar': 'العدس',
    'name_en': 'Lentil',
    'scientific_name': 'Lens culinaris',
    'local_names': 'عدس',
    'description': 'نبات بقولي حولي قصير (30–50 سم) ينتج بذوراً عدسية غنية بالبروتين والحديد والألياف.',
    'plant_family': 'البقولية (Fabaceae)',
    'plant_type': 'محصول بقولي شتوي',
    'origin': 'الشرق الأدنى',
    'suitable_climate': 'يفضل المناخ البارد المعتدل؛ حرارة مثلى 18–25°م، ويتحمل الجفاف نسبياً.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–8، ولا يتحمل الغدق.',
    'irrigation_requirements': 'يحتاج 250–400 ملم ماء، ويتحمل الزراعة البعلية.',
    'cultivation_information': 'يُزرع في الخريف أو الشتاء بمعدل 50–80 كجم/هكتار، وينضج بعد 100–130 يوماً.',
    'general_notes': 'حساس لتعفن الجذور والصدأ. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p20',
    'name_ar': 'الحمص',
    'name_en': 'Chickpea',
    'scientific_name': 'Cicer arietinum',
    'local_names': 'حمص',
    'description': 'نبات بقولي حولي ينتج بذوراً غنية بالبروتين تُستهلك مسلوقة أو مطحونة (حمص وطحينة).',
    'plant_family': 'البقولية (Fabaceae)',
    'plant_type': 'محصول بقولي شتوي',
    'origin': 'جنوب شرق تركيا وسوريا',
    'suitable_climate': 'يفضل مناخاً معتدلاً جافاً؛ حرارة مثلى 20–30°م، ويتحمل الجفاف.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–9.',
    'irrigation_requirements': 'يحتاج 300–450 ملم ماء، ولا يتحمل الغدق.',
    'cultivation_information': 'يُزرع في أواخر الشتاء أو الخريف بعمق 5–8 سم، وينضج بعد 100–150 يوماً.',
    'general_notes': 'من أمراضه الذبول الفيوزاري واللفحة الأسكوكيتية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p21',
    'name_ar': 'التفاح',
    'name_en': 'Apple',
    'scientific_name': 'Malus domestica',
    'local_names': 'تفاح',
    'description': 'شجرة متساقطة الأوراق ارتفاعها 3–10 م، تُنتج ثماراً لحمية غنية بالألياف وفيتامين C، وهي من أكثر فاكهة المناطق المعتدلة انتشاراً.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'آسيا الوسطى (كازاخستان)',
    'suitable_climate': 'تحتاج مناخاً معتدلاً بارداً؛ يلزمها 800–1500 ساعة برودة (تحت 7°م) حسب الصنف، وتتضرر أزهارها من الصقيع الربيعي.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم سنوياً وري منتظم خاصة في مرحلة عقد الثمار وتكبيرها.',
    'cultivation_information': 'تُكاثر بالتطعيم على أصول قزمية أو شبه قزمية، وتُزرع على مسافة 3–5 م، وتبدأ الإثمار بعد 3–5 سنوات، وتُقلَّم شتاءً وتُخف الثمار لتحسين الحجم.',
    'general_notes': 'آفاتها دودة ثمار التفاح والجرب؛ تحتاج لتلقيح خلطي بين صنفين متوافقين. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p22',
    'name_ar': 'الكمثرى',
    'name_en': 'Pear',
    'scientific_name': 'Pyrus communis',
    'local_names': 'كمثرى، إجاص',
    'description': 'شجرة متساقطة الأوراق تصل إلى 12 م، ثمارها عصيرية مستطيلة الشكل وتُنضج غالباً بعد القطف.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'أوروبا الوسطى وغرب آسيا',
    'suitable_climate': 'مناخ معتدل بارد؛ تحتاج 600–1200 ساعة برودة، وأزهارها حساسة للصقيع المتأخر.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7، وتتحمل الرطوبة أكثر من التفاح.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم سنوياً بري منتظم.',
    'cultivation_information': 'تُطعَّم على أصل السفرجل أو الكمثرى البري، وتُزرع على مسافة 4–6 م، وتثمر بعد 4–6 سنوات، وتُقطف الثمار قبل تمام النضج.',
    'general_notes': 'تصاب بمرض اللفحة النارية؛ تحتاج لتلقيح خلطي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p23',
    'name_ar': 'الخوخ',
    'name_en': 'Peach',
    'scientific_name': 'Prunus persica',
    'local_names': 'خوخ، دراق',
    'description': 'شجرة متساقطة الأوراق صغيرة الحجم (3–6 م)، ثمارها نواة حجرية عصيرية مغطاة بزغب أو ملساء (النكتارين).',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'شمال غرب الصين',
    'suitable_climate': 'تحتاج مناخاً معتدلاً؛ تتطلب 300–900 ساعة برودة حسب الصنف، وأزهارها حساسة للصقيع.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7، وتتأثر بالغدق جداً.',
    'irrigation_requirements': 'تحتاج 600–900 ملم سنوياً، ويُهمّ الري في مرحلة تضخم الثمار.',
    'cultivation_information': 'تُطعَّم على أصل اللوز أو الخوخ، وتُزرع على مسافة 4–5 م، وتُقلَّم تقليماً قوياً سنوياً، وتبدأ الإثمار بعد 2–3 سنوات.',
    'general_notes': 'آفاتها ذبابة الفاكهة وتجعد الأوراق؛ عمرها الإنتاجي قصير نسبياً (15–20 سنة). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p24',
    'name_ar': 'المشمش',
    'name_en': 'Apricot',
    'scientific_name': 'Prunus armeniaca',
    'local_names': 'مشمش',
    'description': 'شجرة متساقطة الأوراق متوسطة الحجم تصل إلى 8 م، ثمارها صغيرة ذهبية غنية بالبيتاكاروتين.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'شمال الصين وآسيا الوسطى',
    'suitable_climate': 'تتطلب شتاءً بارداً (300–900 ساعة برودة) وربيعاً خالياً من الصقيع، وصيفاً دافئاً جافاً.',
    'suitable_soil': 'تربة طميية رملية عميقة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 500–800 ملم سنوياً؛ تتحمل الجفاف نسبياً.',
    'cultivation_information': 'تُزرع على مسافة 5–6 م وتُطعَّم على أصل المشمش أو الخوخ، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'تتأثر أزهارها المبكرة بالصقيع؛ تتحمل التربة الكلسية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p25',
    'name_ar': 'البرقوق',
    'name_en': 'Plum',
    'scientific_name': 'Prunus domestica',
    'local_names': 'برقوق، خوخ شامي',
    'description': 'شجرة متساقطة الأوراق متوسطة الحجم، تُنتج ثماراً حجرية عصيرية بألوان مختلفة، وتُؤكل طازجة أو مجففة (القراصيا).',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'القوقاز وجنوب غرب آسيا',
    'suitable_climate': 'مناخ معتدل بارد؛ تحتاج 700–1000 ساعة برودة.',
    'suitable_soil': 'تربة طميية عميقة رطبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 600–900 ملم سنوياً بري منتظم.',
    'cultivation_information': 'تُطعَّم على أصول البرقوق أو الخوخ، وتُزرع على مسافة 4–6 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'أغلب أصنافها تحتاج لتلقيح خلطي؛ يُستعمل التقليم الخفيف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p26',
    'name_ar': 'الكرز',
    'name_en': 'Sweet Cherry',
    'scientific_name': 'Prunus avium',
    'local_names': 'كرز، حب الملوك',
    'description': 'شجرة متساقطة الأوراق تصل إلى 15 م، تُنتج ثماراً حمراء حلوة، وتزهر مبكراً في الربيع.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ بارد معتدل؛ تحتاج 800–1200 ساعة برودة ولا تتحمل الحرارة المرتفعة.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم سنوياً؛ حساسة لتقلب الرطوبة التي تسبب تشقق الثمار.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 5–7 م، وتثمر بعد 4–6 سنوات، وتُقطف الثمار يدوياً مع العنقود.',
    'general_notes': 'تحتاج تلقيحاً خلطياً؛ حساسة لأمطار الربيع. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p27',
    'name_ar': 'التين',
    'name_en': 'Fig',
    'scientific_name': 'Ficus carica',
    'local_names': 'تين، سيكون',
    'description': 'شجرة متساقطة الأوراق تصل إلى 6–10 م، تُنتج ثماراً كاذبة (سيكونيوم) غنية بالسكريات والألياف تُؤكل طازجة أو مجففة.',
    'plant_family': 'التوتية (Moraceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'غرب آسيا وحوض المتوسط',
    'suitable_climate': 'مناخ متوسطي حار جاف؛ تتحمل الحرارة العالية والجفاف، وتتضرر عند أقل من -10°م.',
    'suitable_soil': 'تتحمل تربة فقيرة وكلسية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 400–700 ملم أو ري تكميلي، والري المنتظم يزيد الإنتاج.',
    'cultivation_information': 'تتكاثر بالعقل، تُزرع على مسافة 5–6 م، وتثمر بعد 2–3 سنوات، وتنتج غالباً دون تلقيح (أصناف سميرنا تحتاج لتلقيح).',
    'general_notes': 'تُقطف الثمار عند النضج التام لأنها لا تنضج بعد القطف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p28',
    'name_ar': 'الرمان',
    'name_en': 'Pomegranate',
    'scientific_name': 'Punica granatum',
    'local_names': 'رمان',
    'description': 'شجيرة أو شجرة صغيرة متساقطة الأوراق ارتفاعها 3–6 م، تُنتج ثماراً كروية تحتوي على حبوب عصيرية غنية بمضادات الأكسدة.',
    'plant_family': 'الليثراسية (Lythraceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'إيران وشمال الهند',
    'suitable_climate': 'تحتاج صيفاً حاراً جافاً وشتاءً معتدلاً؛ تتحمل الجفاف والحرارة العالية.',
    'suitable_soil': 'تتحمل تربة متنوعة ومالحة نسبياً، وتفضل الطميية جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تحتاج 500–800 ملم، ويسبب الري غير المنتظم تشقق الثمار.',
    'cultivation_information': 'تتكاثر بالعقل، تُزرع على مسافة 4–5 م، وتثمر بعد 2–3 سنوات، وتُقطف الثمار عند تلون القشرة.',
    'general_notes': 'تتحمل التقليم الخفيف؛ حساسة للتشقق عند تذبذب الري. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p29',
    'name_ar': 'الموز',
    'name_en': 'Banana',
    'scientific_name': 'Musa × paradisiaca',
    'local_names': 'موز',
    'description': 'نبات عشبي عملاق معمر (ليس شجرة حقيقية) يصل ارتفاعه إلى 2–7 م، ينتج عناقيد ثمار غنية بالبوتاسيوم.',
    'plant_family': 'الموزية (Musaceae)',
    'plant_type': 'نبات مثمر عشبي معمر',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي ودافئ رطب؛ حرارة مثلى 26–30°م، ويتضرر تحت 10°م.',
    'suitable_soil': 'تربة طميية عميقة غنية بالمادة العضوية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'يحتاج 1200–2200 ملم سنوياً؛ ري منتظم ومتكرر.',
    'cultivation_information': 'يتكاثر بالفسائل أو الزراعة النسيجية، ويُزرع على مسافة 2.5–3 م، وتُزال الفسائل الزائدة، ويُجنى العنقود بعد 9–12 شهراً.',
    'general_notes': 'يحتاج حماية من الرياح؛ من أمراضه الفيوزاريوم (ذبول بنما) والسيجاتوكا. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p30',
    'name_ar': 'المانجو',
    'name_en': 'Mango',
    'scientific_name': 'Mangifera indica',
    'local_names': 'مانجو، عنبة',
    'description': 'شجرة دائمة الخضرة كبيرة ارتفاعها 10–30 م، تُنتج ثماراً لحمية حلوة غنية بفيتامين A وC.',
    'plant_family': 'الأناكاردية (Anacardiaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب آسيا (الهند وبورما)',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ تحتاج موسماً جافاً قبل الإزهار، وحرارة 24–30°م، وتتضرر تحت 0°م.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 800–1500 ملم؛ يُقلل الري قبل الإزهار ويُنتظم بعد عقد الثمار.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 8–10 م، وتثمر بعد 3–5 سنوات، وتُقطف عند اكتمال النضج.',
    'general_notes': 'تعاني من ظاهرة المعاومة؛ تحتاج وقاية من البياض الدقيقي والأنثراكنوز. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p31',
    'name_ar': 'الجوافة',
    'name_en': 'Guava',
    'scientific_name': 'Psidium guajava',
    'local_names': 'جوافة',
    'description': 'شجرة دائمة الخضرة صغيرة (3–10 م)، ثمارها غنية بفيتامين C (أعلى من البرتقال) وبذورها صغيرة.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'أمريكا الوسطى والمكسيك',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حرارة مثلى 23–28°م، ويتضرر تحت -2°م.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5–7.5.',
    'irrigation_requirements': 'تحتاج 1000–2000 ملم؛ تتحمل الجفاف لكن تُنتج أكثر بالري المنتظم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل أو التطعيم، تُزرع على مسافة 5–6 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'تتأثر بذبابة الفاكهة؛ تُقلَّم لتجديد الأفرع. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p32',
    'name_ar': 'الأفوكادو',
    'name_en': 'Avocado',
    'scientific_name': 'Persea americana',
    'local_names': 'أفوكادو',
    'description': 'شجرة دائمة الخضرة تصل إلى 20 م، تُنتج ثماراً غنية بالدهون الأحادية غير المشبعة وفيتامين E والبوتاسيوم.',
    'plant_family': 'الغارية (Lauraceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب المكسيك وأمريكا الوسطى',
    'suitable_climate': 'مناخ دافئ معتدل إلى شبه استوائي؛ حرارة مثلى 20–28°م، ولا تتحمل الصقيع إلا في بعض الأصناف.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف جداً pH 5.5–7؛ حساسة جداً للغدق والملوحة.',
    'irrigation_requirements': 'تحتاج 1000–1800 ملم؛ ري منتظم دون غدق.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 6–8 م، وتثمر بعد 3–5 سنوات، وتنضج الثمار بعد القطف.',
    'general_notes': 'حساسة لعفن الجذور (Phytophthora)؛ يُنصح بأصول مقاومة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p33',
    'name_ar': 'الليمون',
    'name_en': 'Lemon',
    'scientific_name': 'Citrus limon',
    'local_names': 'ليمون، حامض',
    'description': 'شجرة حمضيات دائمة الخضرة (3–6 م)، ثمارها حامضة غنية بفيتامين C وحمض الستريك.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شمال شرق الهند وشمال بورما',
    'suitable_climate': 'مناخ دافئ؛ حرارة مثلى 20–30°م، وهي أكثر الحمضيات حساسية للبرد.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7، ولا تتحمل الملوحة.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع على مسافة 5–6 م، وتثمر بعد 2–3 سنوات، وتُنتج على مدار العام.',
    'general_notes': 'تحتاج لتغذية بالحديد والزنك؛ آفاتها حفار أوراق الحمضيات. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p34',
    'name_ar': 'اليوسفي',
    'name_en': 'Mandarin',
    'scientific_name': 'Citrus reticulata',
    'local_names': 'يوسفي، مندلينا، كلمنتينا',
    'description': 'شجرة حمضيات دائمة الخضرة (3–5 م)، ثمارها صغيرة سهلة التقشير وحلوة.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب الصين وجنوب شرق آسيا',
    'suitable_climate': 'مناخ دافئ إلى معتدل؛ أكثر تحملاً للبرد من البرتقال (حتى -4°م).',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 800–1100 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع على مسافة 5×5 م، وتثمر بعد 3 سنوات، وتُقطف في الخريف والشتاء.',
    'general_notes': 'بعض الأصناف تحتاج لتلقيح خلطي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p35',
    'name_ar': 'الجريب فروت',
    'name_en': 'Grapefruit',
    'scientific_name': 'Citrus × paradisi',
    'local_names': 'جريب فروت، الكريفون',
    'description': 'شجرة حمضيات دائمة الخضرة (5–10 م)، ثمارها كبيرة بنكهة حامضة مُرّة قليلاً.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جزر الكاريبي (باربادوس)',
    'suitable_climate': 'مناخ دافئ شبه استوائي؛ تحتاج حرارة عالية لتحسين الحلاوة.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 1000–1400 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع على مسافة 6–8 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'يتداخل عصيره مع بعض الأدوية فيُنصح بسؤال الطبيب. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p36',
    'name_ar': 'اللوز',
    'name_en': 'Almond',
    'scientific_name': 'Prunus dulcis',
    'local_names': 'لوز',
    'description': 'شجرة متساقطة الأوراق ارتفاعها 4–10 م، تنتج ثماراً جافة بنواة صالحة للأكل غنية بالدهون الصحية والبروتين.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'غرب آسيا وجنوب غرب آسيا',
    'suitable_climate': 'مناخ متوسطي؛ شتاء معتدل (200–700 ساعة برودة) وصيف حار جاف، وأزهارها مبكرة تتضرر بالصقيع.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تحتاج 500–900 ملم للإنتاج الجيد.',
    'cultivation_information': 'تُطعَّم على أصل اللوز أو الخوخ، وتُزرع على مسافة 5–7 م، وتثمر بعد 3–4 سنوات، وتُهز الثمار عند جفاف القشرة.',
    'general_notes': 'تحتاج لتلقيح خلطي بمساعدة النحل. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p37',
    'name_ar': 'الفستق الحلبي',
    'name_en': 'Pistachio',
    'scientific_name': 'Pistacia vera',
    'local_names': 'فستق حلبي',
    'description': 'شجرة متساقطة الأوراق ثنائية المسكن (ذكور وإناث) ارتفاعها 5–10 م، تنتج مكسرات غنية بالبروتين والدهون.',
    'plant_family': 'الأناكاردية (Anacardiaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'آسيا الوسطى وإيران وسوريا',
    'suitable_climate': 'مناخ جاف شبه صحراوي؛ صيف حار طويل وشتاء بارد (800–1000 ساعة برودة).',
    'suitable_soil': 'تتحمل التربة الكلسية والمالحة نسبياً جيدة الصرف pH 7–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 400–700 ملم مع ري تكميلي.',
    'cultivation_information': 'تُطعَّم على أصل بري، وتُزرع على مسافة 6–7 م مع شجرة ذكر لكل 8–10 إناث، وتثمر بعد 5–7 سنوات.',
    'general_notes': 'تعاني من المعاومة؛ ثمارها تُجفف بعد الحصاد. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p38',
    'name_ar': 'الجوز',
    'name_en': 'Walnut',
    'scientific_name': 'Juglans regia',
    'local_names': 'جوز',
    'description': 'شجرة متساقطة الأوراق كبيرة (حتى 25–30 م)، تُنتج جوزاً غنياً بأوميغا 3 والبروتين.',
    'plant_family': 'الجوزية (Juglandaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'آسيا الوسطى وجنوب شرق أوروبا',
    'suitable_climate': 'مناخ معتدل بارد؛ تحتاج 700–1500 ساعة برودة وتتضرر من الصقيع المتأخر.',
    'suitable_soil': 'تربة طميية عميقة خصبة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع على مسافة 8–10 م، وتثمر بعد 5–8 سنوات للشتلات و3–4 للمطعّمة، وتُحصد عند تشقق القشرة الخضراء.',
    'general_notes': 'تفرز مادة الجوغلون التي تثبط نمو نباتات مجاورة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p39',
    'name_ar': 'التوت',
    'name_en': 'White Mulberry',
    'scientific_name': 'Morus alba',
    'local_names': 'توت، توت أبيض',
    'description': 'شجرة متساقطة الأوراق ارتفاعها 10–15 م، أوراقها غذاء لدودة القز وثمارها حلوة صغيرة.',
    'plant_family': 'التوتية (Moraceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'شمال الصين',
    'suitable_climate': 'تتحمل مناخات متنوعة معتدلة وحارة، وتتحمل الصقيع.',
    'suitable_soil': 'تتحمل التربة الفقيرة والملحية جيدة الصرف pH 5.5–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 500–800 ملم.',
    'cultivation_information': 'تتكاثر بالعقل أو البذور، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'ثمارها قصيرة العمر بعد القطف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p40',
    'name_ar': 'الفراولة',
    'name_en': 'Strawberry',
    'scientific_name': 'Fragaria × ananassa',
    'local_names': 'فراولة، فريز',
    'description': 'نبات عشبي معمر قصير (15–30 سم)، ثماره حمراء حلوة غنية بفيتامين C ومضادات الأكسدة.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'نبات مثمر عشبي',
    'origin': 'هجين بين نوعين من الأمريكتين (أوروبا في القرن 18)',
    'suitable_climate': 'مناخ معتدل بارد؛ حرارة مثلى 15–25°م، ويتضرر فوق 30°م.',
    'suitable_soil': 'تربة طميية رملية غنية بالمادة العضوية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 400–600 ملم؛ ري بالتنقيط بانتظام وتجنب بلل الثمار.',
    'cultivation_information': 'تُزرع الشتلات في الخريف على مصاطب مغطاة بالبلاستيك على مسافة 25–30 سم، وتبدأ الإنتاج بعد 3–4 أشهر.',
    'general_notes': 'أمراضها العفن الرمادي والعنكبوت الأحمر. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p41',
    'name_ar': 'البطيخ',
    'name_en': 'Watermelon',
    'scientific_name': 'Citrullus lanatus',
    'local_names': 'بطيخ، جبس',
    'description': 'نبات عشبي حولي زاحف ينتج ثماراً كبيرة تحتوي على نسبة ماء تفوق 90% وغنية بالليكوبين.',
    'plant_family': 'القرعية (Cucurbitaceae)',
    'plant_type': 'محصول خضر صيفي',
    'origin': 'جنوب أفريقيا',
    'suitable_climate': 'محصول دافئ؛ حرارة مثلى 24–30°م، ولا يتحمل البرد.',
    'suitable_soil': 'تربة رملية طميية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'يحتاج 400–600 ملم؛ يُقلل الري عند النضج لتحسين الحلاوة.',
    'cultivation_information': 'يُزرع بالبذور بعمق 2–3 سم على مسافة 1–1.5 م، ويُحصد بعد 80–100 يوماً عند جفاف المحلاق وتحول لون البقعة الأرضية.',
    'general_notes': 'من أمراضه الذبول الفيوزاري والبياض الدقيقي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p42',
    'name_ar': 'الشمام',
    'name_en': 'Melon (Cantaloupe)',
    'scientific_name': 'Cucumis melo',
    'local_names': 'شمام، كنتالوب، بطيخ أصفر',
    'description': 'نبات عشبي حولي زاحف ينتج ثماراً عطرية حلوة غنية بفيتامين A وC.',
    'plant_family': 'القرعية (Cucurbitaceae)',
    'plant_type': 'محصول خضر صيفي',
    'origin': 'أفريقيا وجنوب غرب آسيا',
    'suitable_climate': 'محصول دافئ جاف؛ حرارة مثلى 25–32°م.',
    'suitable_soil': 'تربة رملية طميية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'يحتاج 350–500 ملم؛ يُخفض الري قبل الحصاد.',
    'cultivation_information': 'يُزرع بالبذور على مسافة 60–100 سم، ويُحصد بعد 75–100 يوم عند انفصال الثمرة عن العنق.',
    'general_notes': 'حساس للبياض الدقيقي والذبابة البيضاء. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p43',
    'name_ar': 'السفرجل',
    'name_en': 'Quince',
    'scientific_name': 'Cydonia oblonga',
    'local_names': 'سفرجل',
    'description': 'شجرة متساقطة الأوراق صغيرة (4–6 م)، ثمارها قاسية عطرية تُؤكل مطبوخة أو في المربى.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'القوقاز وإيران',
    'suitable_climate': 'مناخ معتدل؛ تحتاج 300–500 ساعة برودة.',
    'suitable_soil': 'تربة طميية رطبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالعقل أو التطعيم، وتُزرع على مسافة 4–5 م، وتثمر بعد 3–4 سنوات، وتُقطف في الخريف.',
    'general_notes': 'تُستعمل أيضاً أصلاً للكمثرى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p44',
    'name_ar': 'الكاكي',
    'name_en': 'Persimmon',
    'scientific_name': 'Diospyros kaki',
    'local_names': 'كاكي، لوتس',
    'description': 'شجرة متساقطة الأوراق ارتفاعها 6–12 م، ثمارها برتقالية حلوة غنية بالفيتامينات والألياف.',
    'plant_family': 'الأبنوسية (Ebenaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'الصين',
    'suitable_climate': 'مناخ معتدل دافئ؛ تحتاج 100–400 ساعة برودة وتتحمل البرد حتى -15°م.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على أصل الكاكي، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'بعض الأصناف قابضة تحتاج لنضج تام قبل الأكل. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p45',
    'name_ar': 'البابايا',
    'name_en': 'Papaya',
    'scientific_name': 'Carica papaya',
    'local_names': 'بابايا، عنب الجبل، باباي',
    'description': 'نبات شبه شجري سريع النمو بجذع غير متفرع ارتفاعه 3–10 م، ثماره كبيرة غنية بفيتامين C وإنزيم البابايين.',
    'plant_family': 'الباباياسية (Caricaceae)',
    'plant_type': 'نبات مثمر دائم',
    'origin': 'جنوب المكسيك وأمريكا الوسطى',
    'suitable_climate': 'مناخ استوائي؛ حرارة مثلى 25–30°م، ولا يتحمل الصقيع أو الغدق.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف جداً pH 6–7.',
    'irrigation_requirements': 'يحتاج 1000–1800 ملم؛ ري منتظم دون غدق.',
    'cultivation_information': 'يُزرع بالبذور على مسافة 2×2.5 م، ويثمر بعد 9–12 شهراً، ويُنتج لعدة سنوات.',
    'general_notes': 'أنواعه إما ذكرية أو أنثوية أو خنثى؛ يتأثر بالفيروسات. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p46',
    'name_ar': 'النارنج',
    'name_en': 'Bitter Orange (Sour Orange)',
    'scientific_name': 'Citrus × aurantium',
    'local_names': 'نارنج، ترنج مر، برتقال مر',
    'description': 'شجرة حمضيات دائمة الخضرة (4–8 م) ثمارها مرة الطعم تُستعمل في المربى وزهورها لماء الزهر، وتُستخدم عالمياً أصلاً لتطعيم الحمضيات.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ دافئ شبه استوائي؛ تتحمل البرد حتى نحو -6°م أكثر من البرتقال.',
    'suitable_soil': 'تتحمل التربة الثقيلة والملوحة المتوسطة وتفضل جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تحتاج 900–1200 ملم سنوياً؛ تتحمل الجفاف نسبياً.',
    'cultivation_information': 'تتكاثر بالبذور (وتُستخدم شتلات أصلاً)، وتُزرع على مسافة 5–6 م، وتثمر بعد 4–6 سنوات.',
    'general_notes': 'مقاومة لمرض التدهور السريع في الحمضيات لكنها تتأثر به عند استخدامها أصلاً؛ ثمارها لا تُؤكل طازجة عادة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p47',
    'name_ar': 'الليمون الأضاليا',
    'name_en': 'Lime (Key / Persian)',
    'scientific_name': 'Citrus aurantiifolia',
    'local_names': 'ليمون أخضر، ليم، لايم',
    'description': 'شجيرة حمضيات دائمة الخضرة (3–5 م) ثمارها صغيرة خضراء شديدة الحموضة وعطرية.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ دافئ استوائي وشبه استوائي؛ شديدة الحساسية للبرد (تتضرر تحت 0°م).',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 1000–1500 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 4–5 م، وتثمر بعد 2–3 سنوات، وتنتج معظم العام.',
    'general_notes': 'تحتاج لتسميد بالنيتروجين والبوتاسيوم؛ تتأثر بالتقرح الحمضي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p48',
    'name_ar': 'البوملي',
    'name_en': 'Pomelo',
    'scientific_name': 'Citrus maxima',
    'local_names': 'بوملي، شادوك، بوملو',
    'description': 'شجرة حمضيات كبيرة (5–15 م) تنتج أكبر ثمار الحمضيات (قد يصل وزنها إلى 1–2 كجم) بلب حلو معتدل الحموضة.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ دافئ رطب؛ تحتاج حرارة عالية لنضج الثمار.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1200–1800 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم أو تُكاثر بالتبرعم، وتُزرع على مسافة 6–8 م، وتثمر بعد 4–5 سنوات.',
    'general_notes': 'يُنصح بالتقليم لفتح التاج؛ تتأثر بالقرحة الحمضية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p49',
    'name_ar': 'الكمكوات',
    'name_en': 'Kumquat',
    'scientific_name': 'Citrus japonica (Fortunella margarita)',
    'local_names': 'كمكوات، برتقال ذهبي صيني',
    'description': 'شجيرة حمضيات صغيرة دائمة الخضرة (2–4 م) ثمارها بيضاوية صغيرة تُؤكل بقشرتها الحلوة ولبّها الحامض.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب الصين',
    'suitable_climate': 'تتحمل البرد حتى نحو -10°م وهي أكثر الحمضيات تحملاً للبرودة، وتفضل صيفاً دافئاً.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 800–1100 ملم؛ ري معتدل منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع في أحواض أو حدائق على مسافة 2–3 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'تُزرع أيضاً زينةً؛ تُؤكل الثمرة كاملة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p50',
    'name_ar': 'الأترج',
    'name_en': 'Citron',
    'scientific_name': 'Citrus medica',
    'local_names': 'أترج، أترنج، كبّاد',
    'description': 'شجيرة حمضيات (2–4 م) تنتج ثماراً كبيرة ذات قشرة سميكة عطرية ولب قليل، تُستعمل في المربى والعطور والمأكولات التقليدية.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شمال شرق الهند',
    'suitable_climate': 'مناخ دافئ؛ حساسة للبرد (تتضرر عند -2°م).',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 900–1300 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالعقل أو التطعيم، وتُزرع على مسافة 4–5 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'تُعتبر من أقدم الحمضيات المعروفة، وهي أصل لعدد من الهجائن الحمضية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p51',
    'name_ar': 'البرغموت',
    'name_en': 'Bergamot Orange',
    'scientific_name': 'Citrus bergamia',
    'local_names': 'برغموت، برجموت',
    'description': 'شجرة حمضيات صغيرة (3–6 م) تُزرع أساساً لزيتها العطري المستخرج من القشرة والمستعمل في العطور وشاي إيرل غراي.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب إيطاليا (كالابريا)',
    'suitable_climate': 'مناخ متوسطي ساحلي معتدل؛ يتضرر تحت -2°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع على مسافة 5×5 م، وتثمر بعد 4–5 سنوات.',
    'general_notes': 'ثمارها غير صالحة للأكل الطازج لمرارتها. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p52',
    'name_ar': 'اليوسفي ساتسوما',
    'name_en': 'Satsuma Mandarin',
    'scientific_name': 'Citrus unshiu',
    'local_names': 'ساتسوما، يوسفي ياباني',
    'description': 'شجرة حمضيات صغيرة (2–4 م) تنتج ثماراً بلا بذور تقريباً سهلة التقشير ومبكرة النضج.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'اليابان (أصلها صيني)',
    'suitable_climate': 'من أكثر الحمضيات تحملاً للبرد (حتى نحو -8°م).',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 800–1100 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على أصل ترويفوليات أو النارنج، وتُزرع على مسافة 4–5 م، وتثمر بعد 3 سنوات.',
    'general_notes': 'تنضج في الخريف المبكر ويُفضل قطفها بالتدريج. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p53',
    'name_ar': 'الكلمنتين',
    'name_en': 'Clementine',
    'scientific_name': 'Citrus × clementina',
    'local_names': 'كلمنتينا، يوسفي كلمنتين',
    'description': 'شجرة حمضيات (3–5 م) ثمارها صغيرة حلوة قليلة البذور وسهلة التقشير.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شمال الجزائر (مدينة وهران) على الأرجح',
    'suitable_climate': 'مناخ متوسطي دافئ؛ تتحمل البرد حتى نحو -3°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 800–1100 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج أو الترويفوليات، وتُزرع على مسافة 5×4 م، وتثمر بعد 3 سنوات.',
    'general_notes': 'بعض أصنافها تعطي بذوراً عند تلقيح خلطي بحمضيات أخرى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p54',
    'name_ar': 'التانجلو',
    'name_en': 'Tangelo',
    'scientific_name': 'Citrus × tangelo',
    'local_names': 'تانجلو، منيولا',
    'description': 'هجين بين اليوسفي والجريب فروت/البوملي، شجرة (4–6 م) ثمارها حلوة حامضة عصيرية.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'هجين أمريكي (فلوريدا) مطلع القرن العشرين',
    'suitable_climate': 'مناخ دافئ شبه استوائي؛ تحمل برودة معتدلة.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 900–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'بعض أصنافها تحتاج لتلقيح خلطي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p55',
    'name_ar': 'الكرز الحامض',
    'name_en': 'Sour Cherry',
    'scientific_name': 'Prunus cerasus',
    'local_names': 'كرز حامض، فيشن',
    'description': 'شجرة متساقطة الأوراق (4–8 م) ثمارها حمراء حامضة تُستعمل في المربى والعصائر والفطائر.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'جنوب شرق أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ بارد معتدل؛ تحتاج 900–1500 ساعة برودة وهي أكثر تحملاً للبرد من الكرز الحلو.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 4–6 م، وتثمر بعد 3–4 سنوات، وكثير من أصنافها ذاتية الخصوبة.',
    'general_notes': 'تُقطف آلياً للصناعة؛ أمراضها التبقع الورقي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p56',
    'name_ar': 'الزعرور',
    'name_en': 'Azarole (Hawthorn)',
    'scientific_name': 'Crataegus azarolus',
    'local_names': 'زعرور، زعرور أحمر',
    'description': 'شجرة أو شجيرة متساقطة الأوراق (3–8 م) ثمارها صغيرة حمراء إلى صفراء حلوة حامضة، تُؤكل طازجة وفي الشراب والمربى.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة برية',
    'origin': 'منطقة شرق المتوسط وغرب آسيا',
    'suitable_climate': 'مناخ معتدل بارد؛ تتحمل البرد والجفاف.',
    'suitable_soil': 'تتحمل التربة الفقيرة والكلسية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 400–700 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 4–5 م، وتثمر بعد 4–6 سنوات.',
    'general_notes': 'تُستخدم أيضاً سياجاً شائكاً؛ يُستعمل نوع Crataegus في الطب التقليدي لخدمة القلب (يُنصح باستشارة طبيب). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p57',
    'name_ar': 'الأوميه (المشمش الياباني)',
    'name_en': 'Japanese Apricot (Ume)',
    'scientific_name': 'Prunus mume',
    'local_names': 'أوميه، برقوق ياباني مخلل',
    'description': 'شجرة صغيرة متساقطة الأوراق (4–6 م) تزهر شتاءً، ثمارها حامضة تُستعمل في المخللات والمشروبات والعطور الغذائية.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'جنوب الصين',
    'suitable_climate': 'مناخ معتدل؛ تتحمل البرد حتى نحو -15°م وتزهر مبكراً.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 5–6 م، وتثمر بعد 3–4 سنوات، وتُقطف ثمارها خضراء قبل النضج الكامل للتصنيع.',
    'general_notes': 'تزهر مبكراً فقد تتأثر بالصقيع الربيعي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p58',
    'name_ar': 'النكتارين',
    'name_en': 'Nectarine',
    'scientific_name': 'Prunus persica var. nucipersica',
    'local_names': 'نكتارين، خوخ أملس',
    'description': 'صنف من الخوخ بثمار ملساء بلا زغب، شجرة متساقطة الأوراق (3–5 م) ثمارها حلوة عطرية.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'شمال غرب الصين',
    'suitable_climate': 'مناخ معتدل؛ تحتاج 400–800 ساعة برودة حسب الصنف.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على أصل الخوخ أو اللوز، وتُزرع على مسافة 4–5 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'أكثر حساسية للتبقع والعفن البني من الخوخ؛ تُخف الثمار. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p59',
    'name_ar': 'برقوق الكرز',
    'name_en': 'Cherry Plum',
    'scientific_name': 'Prunus cerasifera',
    'local_names': 'برقوق كرز، إجاص بري',
    'description': 'شجرة صغيرة متساقطة الأوراق (5–8 م) ثمارها صغيرة صفراء أو حمراء، وتُستخدم أيضاً أصلاً للبرقوق والخوخ ولأغراض الزينة.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'جنوب شرق أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ معتدل؛ تحتاج 500–900 ساعة برودة وتتحمل البرد.',
    'suitable_soil': 'تتحمل تربة متنوعة ومالحة نسبياً pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 500–800 ملم؛ تتحمل الجفاف.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 4–5 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'تزهر مبكراً جداً فتتأثر بالصقيع الربيعي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p60',
    'name_ar': 'البرقوق الياباني',
    'name_en': 'Japanese Plum',
    'scientific_name': 'Prunus salicina',
    'local_names': 'برقوق ياباني، خوخ أحمر',
    'description': 'شجرة متساقطة الأوراق (4–6 م) ثمارها كبيرة عصيرية حمراء إلى صفراء، تنضج مبكراً مقارنة بالبرقوق الأوروبي.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'الصين',
    'suitable_climate': 'مناخ معتدل دافئ؛ تحتاج 300–700 ساعة برودة.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على أصل الخوخ أو البرقوق، وتُزرع على مسافة 4–5 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'أغلب أصنافها تحتاج لتلقيح خلطي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p61',
    'name_ar': 'الكمثرى الآسيوية (ناشي)',
    'name_en': 'Asian Pear (Nashi)',
    'scientific_name': 'Pyrus pyrifolia',
    'local_names': 'كمثرى آسيوية، ناشي، كمثرى مقرمشة',
    'description': 'شجرة متساقطة الأوراق (5–8 م) تنتج ثماراً كروية مقرمشة عصيرية تُؤكل صلبة وقت النضج.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'الصين واليابان',
    'suitable_climate': 'مناخ معتدل؛ تحتاج 300–800 ساعة برودة حسب الصنف.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 800–1100 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على أصول كمثرى، وتُزرع على مسافة 4–5 م، وتثمر بعد 3–4 سنوات، وتُخف الثمار للحصول على حجم جيد.',
    'general_notes': 'تحتاج لتلقيح خلطي؛ الثمار تُخزن جيداً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p62',
    'name_ar': 'الكيوي الأخضر',
    'name_en': 'Kiwifruit (Green)',
    'scientific_name': 'Actinidia deliciosa',
    'local_names': 'كيوي، فاكهة الكيوي',
    'description': 'نبات متسلق خشبي متساقط الأوراق ثنائي المسكن، ثماره بنية زغبية ولبّها أخضر غني بفيتامين C.',
    'plant_family': 'الأكتينيدية (Actinidiaceae)',
    'plant_type': 'نبات متسلق مثمر معمر',
    'origin': 'جنوب الصين',
    'suitable_climate': 'مناخ معتدل؛ تحتاج 600–900 ساعة برودة وتتضرر من الحرارة الشديدة والصقيع.',
    'suitable_soil': 'تربة طميية غنية بالمادة العضوية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1000–1500 ملم؛ ري منتظم لأن أوراقها كبيرة وتتأثر بالعطش.',
    'cultivation_information': 'تُزرع على مدعمات (عريشة) على مسافة 4–5 م، وتحتاج نباتات ذكر ونباتات أنثى بنسبة نحو 1:8، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'حساسة للرياح والملوحة؛ تُجنى في الخريف وتنضج بعد التخزين. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p63',
    'name_ar': 'الكيوي الذهبي',
    'name_en': 'Golden Kiwifruit',
    'scientific_name': 'Actinidia chinensis',
    'local_names': 'كيوي ذهبي، كيوي أصفر',
    'description': 'نبات متسلق خشبي متساقط الأوراق، ثماره قليلة الزغب ولبّها أصفر حلو.',
    'plant_family': 'الأكتينيدية (Actinidiaceae)',
    'plant_type': 'نبات متسلق مثمر معمر',
    'origin': 'الصين',
    'suitable_climate': 'مناخ معتدل دافئ؛ تحتاج 400–800 ساعة برودة وهي أقل تحملاً للبرد من الأخضر.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1000–1500 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع على عريشة على مسافة 4–5 م مع نباتات ذكرية للتلقيح، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'حساسة لمرض Psa (تقرح الكيوي البكتيري). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p64',
    'name_ar': 'التوت الأزرق (بلوبيري)',
    'name_en': 'Blueberry (Highbush)',
    'scientific_name': 'Vaccinium corymbosum',
    'local_names': 'بلوبيري، توت أزرق',
    'description': 'شجيرة متساقطة الأوراق (1–3 م) ثمارها عنبية زرقاء غنية بمضادات الأكسدة (الأنثوسيانين).',
    'plant_family': 'الخلنجية (Ericaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'شرق أمريكا الشمالية',
    'suitable_climate': 'مناخ معتدل بارد؛ تحتاج 600–1000 ساعة برودة (بعض الأصناف الجنوبية أقل).',
    'suitable_soil': 'تربة حمضية خفيفة غنية بالمادة العضوية pH 4.5–5.5، ولا تنمو جيداً في التربة القلوية.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم وسطحي لأن جذورها ضحلة.',
    'cultivation_information': 'تُزرع على مسافة 1.2–1.5 م وتُغطى بطبقة عضوية (مالش)، وتثمر بعد 2–3 سنوات، وتُقلَّم لإزالة الأفرع القديمة.',
    'general_notes': 'تحتاج لتحمض التربة (كبريت) في الأراضي القلوية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p65',
    'name_ar': 'العليق الأحمر (راسبيري)',
    'name_en': 'Red Raspberry',
    'scientific_name': 'Rubus idaeus',
    'local_names': 'عليق أحمر، توت العليق، راسبيري',
    'description': 'شجيرة معمرة بسيقان ثنائية الحول، ثمارها مركبة حمراء حلوة حامضة غنية بالفيتامينات.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'أوروبا وشمال آسيا',
    'suitable_climate': 'مناخ معتدل بارد؛ يتضرر من الحرارة فوق 30°م.',
    'suitable_soil': 'تربة طميية غنية بالمادة العضوية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم دون غدق.',
    'cultivation_information': 'تُزرع الشتلات على مسافة 50–60 سم ضمن صفوف مع دعامات، وتثمر في السنة الثانية، وتُقص السيقان المثمرة بعد الحصاد.',
    'general_notes': 'حساسة لعفن الجذور؛ ثمارها قصيرة التخزين. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p66',
    'name_ar': 'العليق الأسود (بلاك بيري)',
    'name_en': 'Blackberry',
    'scientific_name': 'Rubus fruticosus',
    'local_names': 'عليق أسود، توت العليق الأسود',
    'description': 'شجيرة معمرة شائكة غالباً (1–3 م)، ثمارها سوداء مركبة غنية بالألياف والأنثوسيانين.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'أوروبا',
    'suitable_climate': 'مناخ معتدل؛ تتحمل البرد وتفضل صيفاً دافئاً.',
    'suitable_soil': 'تربة طميية خصبة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع على مسافة 1–1.5 م مع دعامات، وتثمر في السنة الثانية، وتُقص السيقان بعد الحصاد.',
    'general_notes': 'توجد أصناف بلا أشواك؛ قد تصبح غازية في بعض المناطق. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p67',
    'name_ar': 'الكشمش الأسود',
    'name_en': 'Black Currant',
    'scientific_name': 'Ribes nigrum',
    'local_names': 'كشمش أسود، كاسيس',
    'description': 'شجيرة متساقطة الأوراق (1–2 م) ثمارها سوداء صغيرة شديدة الغنى بفيتامين C.',
    'plant_family': 'عنب الثعلب (Grossulariaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'أوروبا وشمال آسيا',
    'suitable_climate': 'مناخ بارد معتدل؛ تحتاج 800–1500 ساعة برودة وتتحمل البرد الشديد.',
    'suitable_soil': 'تربة طميية رطبة غنية جيدة الصرف pH 6–6.5.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالعقل، وتُزرع على مسافة 1.5 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'حساسة للصدأ والحشرة الحلمية في البراعم. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p68',
    'name_ar': 'الكشمش الأحمر',
    'name_en': 'Red Currant',
    'scientific_name': 'Ribes rubrum',
    'local_names': 'كشمش أحمر',
    'description': 'شجيرة متساقطة الأوراق (1–1.5 م) ثمارها حمراء شفافة حامضة تُستخدم في الهلام والمربى.',
    'plant_family': 'عنب الثعلب (Grossulariaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'أوروبا الغربية',
    'suitable_climate': 'مناخ بارد معتدل؛ تتحمل البرد حتى نحو -30°م.',
    'suitable_soil': 'تربة طميية رطبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 700–900 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالعقل، وتُزرع على مسافة 1.2–1.5 م، وتثمر بعد 2–3 سنوات، وتُقلَّم الأفرع القديمة.',
    'general_notes': 'تُقطف عناقيدها كاملة عند النضج. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p69',
    'name_ar': 'عنب الثعلب',
    'name_en': 'Gooseberry',
    'scientific_name': 'Ribes uva-crispa',
    'local_names': 'عنب الثعلب، جوزبيري',
    'description': 'شجيرة شائكة متساقطة الأوراق (1–1.5 م) ثمارها كروية خضراء إلى حمراء حامضة تُؤكل طازجة أو مطبوخة.',
    'plant_family': 'عنب الثعلب (Grossulariaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'أوروبا وشمال غرب أفريقيا',
    'suitable_climate': 'مناخ بارد معتدل؛ تتحمل البرد وتتضرر من الحرارة العالية.',
    'suitable_soil': 'تربة طميية رطبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 700–900 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالعقل، وتُزرع على مسافة 1.2–1.5 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'حساسة للبياض الدقيقي؛ تُقلَّم لتهوية التاج. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p70',
    'name_ar': 'التوت البري (كرانبيري)',
    'name_en': 'Cranberry',
    'scientific_name': 'Vaccinium macrocarpon',
    'local_names': 'كرانبيري، توت بري حامض',
    'description': 'شجيرة زاحفة دائمة الخضرة (20–40 سم)، ثمارها حمراء حامضة تُستعمل في العصائر والصلصات.',
    'plant_family': 'الخلنجية (Ericaceae)',
    'plant_type': 'شجيرة مثمرة زاحفة',
    'origin': 'شمال شرق أمريكا الشمالية',
    'suitable_climate': 'مناخ بارد معتدل؛ تحتاج 700–2000 ساعة برودة.',
    'suitable_soil': 'تربة رملية عضوية حمضية رطبة pH 4–5.5.',
    'irrigation_requirements': 'تحتاج 1200 ملم وتُزرع في أراضٍ منخفضة تُغمر عند الحصاد.',
    'cultivation_information': 'تُزرع بالعقل بكثافة عالية في أحواض، وتثمر بعد 2–3 سنوات، وتُغمر الأحواض بالماء لحصاد الثمار الطافية.',
    'general_notes': 'تحتاج لمياه وفيرة نظيفة؛ تُستخدم عصائرها في الوقاية من التهابات المسالك البولية (استشر الطبيب). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p71',
    'name_ar': 'الجوجي (عنب الذئب)',
    'name_en': 'Goji (Wolfberry)',
    'scientific_name': 'Lycium barbarum',
    'local_names': 'جوجي، عنب الذئب، كوجي',
    'description': 'شجيرة متساقطة الأوراق (1–3 م) ثمارها حمراء صغيرة تُؤكل مجففة أو طازجة، غنية بمضادات الأكسدة.',
    'plant_family': 'الباذنجانية (Solanaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'شمال غرب الصين',
    'suitable_climate': 'تتحمل البرد حتى -25°م والجفاف، وتفضل صيفاً دافئاً.',
    'suitable_soil': 'تتحمل التربة الفقيرة والملحية والكلسية جيدة الصرف pH 6.5–8.5.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 400–600 ملم.',
    'cultivation_information': 'تتكاثر بالعقل أو البذور، وتُزرع على مسافة 1.5–2 م مع دعامات، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'قد تتفاعل ثمارها مع بعض الأدوية مثل مميعات الدم؛ استشر الطبيب عند الاستهلاك الدوائي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p72',
    'name_ar': 'الزعرور البحري (سي باكثورن)',
    'name_en': 'Sea Buckthorn',
    'scientific_name': 'Hippophae rhamnoides',
    'local_names': 'زعرور بحري، نبق البحر',
    'description': 'شجيرة شائكة (2–6 م) ثمارها برتقالية غنية بفيتامين C والأحماض الدهنية، وتُثبّت النيتروجين عبر جذورها.',
    'plant_family': 'الغافية (Elaeagnaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'أوروبا وآسيا (جبال الهملايا)',
    'suitable_climate': 'مناخ بارد؛ تتحمل البرد حتى -40°م والجفاف والملوحة.',
    'suitable_soil': 'تفضل التربة الرملية الطميية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 400–600 ملم.',
    'cultivation_information': 'تتكاثر بالعقل أو البذور، وتحتاج نباتات ذكر وأنثى، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'تُستخرج منها زيوت للعناية والتغذية؛ الثمار صعبة القطف بسبب الأشواك. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p73',
    'name_ar': 'التوت الأسود',
    'name_en': 'Black Mulberry',
    'scientific_name': 'Morus nigra',
    'local_names': 'توت شامي، توت أسود',
    'description': 'شجرة متساقطة الأوراق (6–12 م) ثمارها داكنة حامضة حلوة وعصيرية غنية بالأنثوسيانين.',
    'plant_family': 'التوتية (Moraceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'غرب آسيا (إيران)',
    'suitable_climate': 'مناخ معتدل دافئ؛ تتحمل البرد حتى -15°م.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ ري منتظم في الصيف.',
    'cultivation_information': 'تتكاثر بالعقل، وتُزرع على مسافة 6–8 م، وتثمر بعد 4–6 سنوات.',
    'general_notes': 'ثمارها هشة لا تتحمل التخزين الطويل. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p74',
    'name_ar': 'التوت الأحمر',
    'name_en': 'Red Mulberry',
    'scientific_name': 'Morus rubra',
    'local_names': 'توت أحمر، توت أمريكي',
    'description': 'شجرة متساقطة الأوراق (10–20 م) ثمارها حمراء إلى أرجوانية داكنة حلوة.',
    'plant_family': 'التوتية (Moraceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'شرق أمريكا الشمالية',
    'suitable_climate': 'مناخ معتدل بارد إلى دافئ؛ تتحمل البرد حتى -30°م.',
    'suitable_soil': 'تربة طميية عميقة رطبة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 800–1100 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 8–10 م، وتثمر بعد 5–6 سنوات.',
    'general_notes': 'تُستخدم أيضاً للظل وجذب الطيور. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p75',
    'name_ar': 'التفاح البري',
    'name_en': 'Crab Apple',
    'scientific_name': 'Malus sylvestris',
    'local_names': 'تفاح بري، تفاح الحدائق الشوكي',
    'description': 'شجرة صغيرة متساقطة الأوراق (3–10 م) ثمارها صغيرة حامضة تُستعمل في الهلام وكملقّح لأصناف التفاح.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ معتدل بارد؛ تتحمل البرد حتى -30°م.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ تتحمل جفافاً معتدلاً.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 4–6 م، وتثمر بعد 4–6 سنوات.',
    'general_notes': 'تُستعمل زينة وملقحاً لحدائق التفاح. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p76',
    'name_ar': 'الخرنوب',
    'name_en': 'Carob',
    'scientific_name': 'Ceratonia siliqua',
    'local_names': 'خرنوب، خروب',
    'description': 'شجرة دائمة الخضرة (8–15 م) تنتج قروناً بنية حلوة تُطحن لإنتاج مسحوق يشبه الكاكاو وصمغ الخرنوب.',
    'plant_family': 'البقولية (Fabaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شرق المتوسط (سوريا وفلسطين)',
    'suitable_climate': 'مناخ متوسطي حار جاف؛ تتحمل الجفاف والحرارة ولا تتحمل الصقيع الشديد (-7°م).',
    'suitable_soil': 'تتحمل تربة فقيرة كلسية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 300–500 ملم.',
    'cultivation_information': 'تُطعَّم لتحديد الجنس، وتُزرع على مسافة 8×8 م، وتثمر بعد 6–8 سنوات، وتُجمع القرون في أواخر الصيف.',
    'general_notes': 'أشجارها ذكرية وأنثوية وخنثى؛ تُستخدم لتثبيت التربة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p77',
    'name_ar': 'الكرز الكورني',
    'name_en': 'Cornelian Cherry',
    'scientific_name': 'Cornus mas',
    'local_names': 'كرز كورني، كورنوس',
    'description': 'شجيرة أو شجرة صغيرة متساقطة الأوراق (3–8 م) تزهر مبكراً بأزهار صفراء، وثمارها حمراء حامضة قابضة تُصنَّع مربى وعصيراً.',
    'plant_family': 'القرنوزية (Cornaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'وسط وجنوب أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ معتدل بارد؛ تتحمل البرد حتى -30°م.',
    'suitable_soil': 'تتحمل التربة الكلسية جيدة الصرف pH 5.5–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 500–800 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 3–4 م، وتثمر بعد 5–7 سنوات.',
    'general_notes': 'قليلة الإصابة بالأمراض؛ تُستخدم زينة أيضاً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p78',
    'name_ar': 'العنب الأمريكي',
    'name_en': 'Fox Grape (American Grape)',
    'scientific_name': 'Vitis labrusca',
    'local_names': 'عنب أمريكي، عنب كونكورد',
    'description': 'نبات متسلق خشبي معمر ثماره زرقاء إلى حمراء ذات رائحة مميزة تُستعمل في العصائر والهلام.',
    'plant_family': 'العنبية (Vitaceae)',
    'plant_type': 'نبات متسلق مثمر معمر',
    'origin': 'شرق أمريكا الشمالية',
    'suitable_climate': 'مناخ معتدل بارد؛ يتحمل البرد حتى -25°م وأكثر مقاومة للرطوبة من العنب الأوروبي.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'يحتاج 700–1000 ملم؛ ري منتظم.',
    'cultivation_information': 'يُزرع بعقل على مسافة 2–3 م مع سلك دعم، ويُقلَّم شتاءً، ويثمر بعد 2–3 سنوات.',
    'general_notes': 'أكثر مقاومة للأمراض الفطرية من V. vinifera. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p79',
    'name_ar': 'الكستناء',
    'name_en': 'Sweet Chestnut',
    'scientific_name': 'Castanea sativa',
    'local_names': 'كستناء، أبو فروة',
    'description': 'شجرة متساقطة الأوراق كبيرة (20–30 م) تنتج مكسرات نشوية غنية بالكربوهيدرات داخل غلاف شوكي.',
    'plant_family': 'الزانية (Fagaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'جنوب أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ معتدل رطب؛ تتحمل برداً حتى -25°م وتحتاج أمطار 600–1200 ملم.',
    'suitable_soil': 'تربة طميية رملية حمضية خفيفة جيدة الصرف pH 5–6.5، ولا تتحمل الكلس.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري في المواسم الجافة.',
    'cultivation_information': 'تُطعَّم أو تُزرع بالبذور على مسافة 8–10 م، وتثمر بعد 5–8 سنوات، وتُجمع المكسرات من الأرض في الخريف.',
    'general_notes': 'أشجارها تتأثر بمرض لفحة الكستناء في بعض المناطق. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p80',
    'name_ar': 'البندق',
    'name_en': 'Hazelnut',
    'scientific_name': 'Corylus avellana',
    'local_names': 'بندق',
    'description': 'شجيرة أو شجرة صغيرة متساقطة الأوراق (3–8 م) تنتج مكسرات غنية بالدهون الصحية وفيتامين E.',
    'plant_family': 'البتولية (Betulaceae)',
    'plant_type': 'شجيرة مثمرة / شجرة صغيرة',
    'origin': 'أوروبا وغرب آسيا',
    'suitable_climate': 'مناخ معتدل رطب؛ تتحمل البرد حتى -20°م وتتأثر بالحرارة الشديدة.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 700–1000 ملم؛ ري منتظم في الصيف.',
    'cultivation_information': 'تتكاثر بالفسائل أو العقل، وتُزرع على مسافة 4–5 م، وتثمر بعد 4–5 سنوات.',
    'general_notes': 'تحتاج لتلقيح خلطي عن طريق الرياح بين أصناف متوافقة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p81',
    'name_ar': 'البقان',
    'name_en': 'Pecan',
    'scientific_name': 'Carya illinoinensis',
    'local_names': 'بقان، جوز البقان',
    'description': 'شجرة متساقطة الأوراق كبيرة (20–30 م) تنتج مكسرات غنية بالدهون والبروتين.',
    'plant_family': 'الجوزية (Juglandaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'جنوب أمريكا الشمالية (وادي المسيسيبي)',
    'suitable_climate': 'مناخ دافئ معتدل؛ تحتاج صيفاً طويلاً حاراً (200 يوم خالٍ من الصقيع) و300–1000 ساعة برودة.',
    'suitable_soil': 'تربة طميية عميقة خصبة جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 800–1500 ملم؛ ري غزير عند امتلاء المكسرات.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 10–12 م، وتثمر بعد 6–10 سنوات.',
    'general_notes': 'تحتاج لتلقيح خلطي بالرياح؛ حساسة لسوء التهوية وغدق الجذور. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p82',
    'name_ar': 'المكاداميا',
    'name_en': 'Macadamia',
    'scientific_name': 'Macadamia integrifolia',
    'local_names': 'مكاداميا',
    'description': 'شجرة دائمة الخضرة (10–15 م) تنتج مكسرات غنية بالدهون الأحادية غير المشبعة.',
    'plant_family': 'البروتيسية (Proteaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شرق أستراليا',
    'suitable_climate': 'مناخ شبه استوائي؛ حرارة مثلى 20–28°م، وتتضرر بشدة من الصقيع.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف جداً pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 8×4 م، وتثمر بعد 5–7 سنوات.',
    'general_notes': 'قشرتها شديدة الصلابة وتحتاج لمكسرة خاصة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p83',
    'name_ar': 'الصنوبر الثمري (صنوبر الجنة)',
    'name_en': 'Stone Pine',
    'scientific_name': 'Pinus pinea',
    'local_names': 'صنوبر، صنوبر حجري',
    'description': 'شجرة صنوبرية دائمة الخضرة (12–25 م) تنتج بذوراً صالحة للأكل (حبات الصنوبر) داخل مخاريط كبيرة.',
    'plant_family': 'الصنوبرية (Pinaceae)',
    'plant_type': 'شجرة صنوبرية مثمرة',
    'origin': 'حوض البحر المتوسط',
    'suitable_climate': 'مناخ متوسطي؛ تتحمل الحرارة والجفاف والبرد حتى -15°م.',
    'suitable_soil': 'تتحمل التربة الرملية الفقيرة جيدة الصرف pH 5–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 400–800 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 8–10 م، وتبدأ الإنتاج بعد 12–15 سنة (أقل بالتطعيم).',
    'general_notes': 'تُجمع المخاريط في الشتاء وتُكسر لاستخراج البذور. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p84',
    'name_ar': 'الأركان',
    'name_en': 'Argan',
    'scientific_name': 'Argania spinosa',
    'local_names': 'أركان، شجرة الأركان',
    'description': 'شجرة شوكية دائمة الخضرة (8–10 م) تنتج ثماراً يُستخرج من نواتها زيت الأركان المستخدم غذاءً وتجميلاً.',
    'plant_family': 'السابوتية (Sapotaceae)',
    'plant_type': 'شجرة مثمرة صحراوية',
    'origin': 'جنوب غرب المغرب',
    'suitable_climate': 'مناخ جاف شبه صحراوي؛ تتحمل الجفاف الشديد والحرارة (حتى 50°م).',
    'suitable_soil': 'تتحمل التربة الفقيرة الصخرية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف الشديد؛ تعيش على 150–400 ملم.',
    'cultivation_information': 'تتكاثر بالبذور، وتنمو ببطء، وتثمر بعد 6–10 سنوات، وتُجمع الثمار في الصيف.',
    'general_notes': 'نوع محمي في المغرب؛ استخراج الزيت يدوي تقليدياً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p85',
    'name_ar': 'جوز البرازيل',
    'name_en': 'Brazil Nut',
    'scientific_name': 'Bertholletia excelsa',
    'local_names': 'جوز البرازيل',
    'description': 'شجرة استوائية ضخمة (30–50 م) تنتج كبسولات خشبية تحتوي على مكسرات غنية بالسيلينيوم.',
    'plant_family': 'الليسيثيدية (Lecythidaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'غابات الأمازون',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 24–28°م وأمطار 1400–2800 ملم.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 4.5–6.',
    'irrigation_requirements': 'تحتاج أمطاراً غزيرة منتظمة.',
    'cultivation_information': 'تعتمد على نحل ضخم للتلقيح في الغابات، وتثمر بعد 10–15 سنة، وتُجمع الكبسولات من الأرض.',
    'general_notes': 'استهلاك كثير منها قد يرفع السيلينيوم بشكل زائد؛ الاعتدال مطلوب. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p86',
    'name_ar': 'الجوز الأسود',
    'name_en': 'Black Walnut',
    'scientific_name': 'Juglans nigra',
    'local_names': 'جوز أسود',
    'description': 'شجرة متساقطة الأوراق كبيرة (25–35 م) تنتج مكسرات نكهتها قوية وخشبها ثمين.',
    'plant_family': 'الجوزية (Juglandaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'شرق أمريكا الشمالية',
    'suitable_climate': 'مناخ معتدل؛ تتحمل البرد حتى -30°م.',
    'suitable_soil': 'تربة طميية عميقة خصبة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 10–12 م، وتثمر بعد 8–10 سنوات.',
    'general_notes': 'تفرز مركب الجوغلون السام لعدة نباتات مجاورة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p87',
    'name_ar': 'الكاجو',
    'name_en': 'Cashew',
    'scientific_name': 'Anacardium occidentale',
    'local_names': 'كاجو، كاشيو',
    'description': 'شجرة دائمة الخضرة (8–12 م) تنتج مكسرات الكاجو المرتبطة بتفاحة الكاجو الغنية بفيتامين C.',
    'plant_family': 'الأناكاردية (Anacardiaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شمال شرق البرازيل',
    'suitable_climate': 'مناخ استوائي دافئ؛ حرارة 24–32°م مع موسم جاف واضح.',
    'suitable_soil': 'تتحمل التربة الرملية الفقيرة جيدة الصرف pH 5–6.5.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 800–1500 ملم.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 8–10 م، وتثمر بعد 3–5 سنوات، وتتطلب معالجة القشرة السامة قبل الاستهلاك.',
    'general_notes': 'قشرة المكسرات تحوي الكاردول المهيّج للجلد؛ تُحمّص ويتم التعامل بقفازات. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p88',
    'name_ar': 'اللوز الهندي',
    'name_en': 'Tropical Almond (Indian Almond)',
    'scientific_name': 'Terminalia catappa',
    'local_names': 'لوز هندي، لوز استوائي',
    'description': 'شجرة استوائية متساقطة الأوراق (10–25 م) تنتج ثماراً يُؤكل لب نواتها الصغيرة وتُستعمل أيضاً للظل.',
    'plant_family': 'الكومبريتية (Combretaceae)',
    'plant_type': 'شجرة مثمرة وظلية',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي وساحلي؛ تتحمل الملوحة والرياح.',
    'suitable_soil': 'تتحمل التربة الرملية والملحية جيدة الصرف.',
    'irrigation_requirements': 'تحتاج 1000–3000 ملم؛ تتحمل جفافاً قصيراً.',
    'cultivation_information': 'تتكاثر بالبذور، وتُزرع على مسافة 8–10 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تُستعمل أوراقها في أحواض الأسماك التقليدية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p89',
    'name_ar': 'الكولا',
    'name_en': 'Kola Nut',
    'scientific_name': 'Cola nitida',
    'local_names': 'كولا، جوز الكولا',
    'description': 'شجرة استوائية دائمة الخضرة (15–20 م) تنتج بذوراً تحوي الكافيين والثيوبرومين، تُمضغ تقليدياً وتُستخدم في المشروبات.',
    'plant_family': 'الخبازية (Malvaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'غرب أفريقيا',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 24–28°م وأمطار 1500–2000 ملم.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 5–6.5.',
    'irrigation_requirements': 'تحتاج أمطاراً منتظمة؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تُزرع بالبذور على مسافة 8–10 م، وتثمر بعد 5–7 سنوات.',
    'general_notes': 'يحتوي على الكافيين؛ يُنصح بالاعتدال. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p90',
    'name_ar': 'العناب',
    'name_en': 'Jujube',
    'scientific_name': 'Ziziphus jujuba',
    'local_names': 'عناب، تمر هندي صيني، جوجوب',
    'description': 'شجرة صغيرة شوكية متساقطة الأوراق (5–10 م) ثمارها حلوة تُؤكل طازجة أو مجففة وتُشبه التمر.',
    'plant_family': 'النبقية (Rhamnaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'جنوب آسيا والصين',
    'suitable_climate': 'مناخ جاف دافئ؛ تتحمل الحرارة والجفاف وتنام شتاءً حتى -30°م.',
    'suitable_soil': 'تتحمل تربة فقيرة وقلوية وملحية pH 5.5–8.5.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 300–500 ملم.',
    'cultivation_information': 'تُطعَّم أو تتكاثر بالفسائل، وتُزرع على مسافة 4–6 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'تُستعمل في الطب التقليدي؛ تُجمع الثمار عند النضج الأحمر. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p91',
    'name_ar': 'الكبر',
    'name_en': 'Caper Bush',
    'scientific_name': 'Capparis spinosa',
    'local_names': 'كبر، قبار',
    'description': 'شجيرة شوكية زاحفة (0.5–1.5 م) تُستعمل براعمها الزهرية المخللة (الكبر) وثمارها الشجرية كإضافة غذائية.',
    'plant_family': 'الكبرية (Capparaceae)',
    'plant_type': 'شجيرة مثمرة / عطرية',
    'origin': 'حوض المتوسط وغرب آسيا',
    'suitable_climate': 'مناخ متوسطي حار جاف؛ تتحمل الحرارة العالية والجفاف.',
    'suitable_soil': 'تتحمل التربة الصخرية والكلسية الفقيرة جيدة الصرف pH 6.5–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 250–500 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 1.5–2 م، وتثمر بعد 2–3 سنوات، وتُجنى البراعم يدوياً باكراً.',
    'general_notes': 'تُقطف البراعم قبل تفتحها؛ تحتاج تقليماً سنوياً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p92',
    'name_ar': 'الجامون (الجامبول)',
    'name_en': 'Java Plum (Jambolan)',
    'scientific_name': 'Syzygium cumini',
    'local_names': 'جامون، جامبول، فاكهة جاوه',
    'description': 'شجرة استوائية دائمة الخضرة كبيرة (10–30 م) ثمارها بنفسجية داكنة قابضة حلوة غنية بالأنثوسيانين.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب آسيا (الهند)',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ تتحمل الحرارة والجفاف النسبي.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 1000–2000 ملم؛ تتحمل جفافاً قصيراً.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 8–10 م، وتثمر بعد 4–8 سنوات.',
    'general_notes': 'تُستعمل الثمار في الطب الشعبي لتنظيم السكر؛ يُنصح باستشارة الطبيب. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p93',
    'name_ar': 'التفاح الوردي',
    'name_en': 'Rose Apple',
    'scientific_name': 'Syzygium jambos',
    'local_names': 'تفاح وردي، جامبوزا',
    'description': 'شجرة استوائية دائمة الخضرة (5–10 م) ثمارها مستديرة صفراء عطرية برائحة الورد.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 24–30°م.',
    'suitable_soil': 'تربة طميية رطبة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 6–8 م، وتثمر بعد 4–6 سنوات.',
    'general_notes': 'تُؤكل طازجة أو تُصنَّع مربى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p94',
    'name_ar': 'نخيل الدوم',
    'name_en': 'Doum Palm',
    'scientific_name': 'Hyphaene thebaica',
    'local_names': 'دوم، نخل الدوم، الدوم المصري',
    'description': 'نخلة متفرعة ثنائية الجذع (6–15 م) تنتج ثماراً بنية قاسية ذات لب ليفي حلو يُؤكل ويُصنع منه مشروب.',
    'plant_family': 'النخيلية (Arecaceae)',
    'plant_type': 'شجرة مثمرة صحراوية',
    'origin': 'وادي النيل وأفريقيا الصحراوية',
    'suitable_climate': 'مناخ صحراوي حار جاف؛ تتحمل الحرارة العالية والجفاف.',
    'suitable_soil': 'تتحمل التربة الرملية والمالحة جيدة الصرف.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تعتمد على المياه الجوفية والأمطار القليلة.',
    'cultivation_information': 'تتكاثر بالبذور، تُزرع على مسافة 6–8 م، وتثمر بعد 6–8 سنوات.',
    'general_notes': 'تُستخدم أليافها في الحرف اليدوية؛ نخيل ثنائي المسكن. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p95',
    'name_ar': 'الأسكدنيا (المشمش الياباني الصيني)',
    'name_en': 'Loquat',
    'scientific_name': 'Eriobotrya japonica',
    'local_names': 'أسكدنيا، مشملة، أكي دنيا',
    'description': 'شجرة دائمة الخضرة (5–8 م) تنتج ثماراً صفراء برتقالية صغيرة عصيرية حلوة حامضة تنضج في أواخر الشتاء والربيع.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق الصين',
    'suitable_climate': 'مناخ دافئ معتدل؛ تتحمل البرد حتى -10°م لكن أزهارها تتأثر عند أقل من -3°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم أو تُكاثر بالبذور، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تُخف العناقيد لتحسين حجم الثمار؛ بذورها تحتوي على مركبات سامة تُتجنب. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p96',
    'name_ar': 'الأناناس',
    'name_en': 'Pineapple',
    'scientific_name': 'Ananas comosus',
    'local_names': 'أناناس، أناناس',
    'description': 'نبات عشبي معمر (1–1.5 م) ينتج ثمرة مركبة عصيرية غنية بفيتامين C وإنزيم البروميلين.',
    'plant_family': 'البروميلية (Bromeliaceae)',
    'plant_type': 'نبات مثمر عشبي استوائي',
    'origin': 'جنوب البرازيل وباراغواي',
    'suitable_climate': 'مناخ استوائي دافئ؛ حرارة مثلى 22–32°م، ويتضرر تحت 10°م.',
    'suitable_soil': 'تربة رملية طميية حمضية جيدة الصرف جداً pH 4.5–6.5.',
    'irrigation_requirements': 'يتحمل الجفاف؛ يكفيه 600–1500 ملم.',
    'cultivation_information': 'يُزرع بالتيجان أو الفسائل على مسافة 30×60 سم، ويُحفَّز الإزهار بالإيثيفون، ويثمر بعد 14–20 شهراً.',
    'general_notes': 'لا ينضج بعد القطف؛ يُقطف عند اكتمال التلوين. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p97',
    'name_ar': 'جوز الهند',
    'name_en': 'Coconut',
    'scientific_name': 'Cocos nucifera',
    'local_names': 'نارجيل، جوز الهند، هند',
    'description': 'نخلة استوائية طويلة (15–30 م) تنتج ثماراً كبيرة تحتوي على ماء وبياض غني بالدهون المشبعة وتُستعمل في الغذاء والزيت.',
    'plant_family': 'النخيلية (Arecaceae)',
    'plant_type': 'شجرة مثمرة استوائية',
    'origin': 'جنوب شرق آسيا والمحيط الهادئ',
    'suitable_climate': 'مناخ استوائي ساحلي؛ حرارة 27°م وأمطار 1500–2500 ملم، ولا تتحمل البرد.',
    'suitable_soil': 'تتحمل التربة الرملية الملحية جيدة الصرف pH 5–8.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم أو ري تكميلي.',
    'cultivation_information': 'تُزرع الثمار الناضجة في مشتل ثم تُنقل على مسافة 8–9 م، وتثمر بعد 5–7 سنوات (أقل في الأصناف القزمية).',
    'general_notes': 'تُستخدم جميع أجزائها: الليف والخشب والزيت. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p98',
    'name_ar': 'فاكهة العاطفة (باشن فروت)',
    'name_en': 'Passion Fruit',
    'scientific_name': 'Passiflora edulis',
    'local_names': 'باشن فروت، ماراكويا، فاكهة العاطفة',
    'description': 'نبات متسلق عشبي خشبي معمر ينتج ثماراً بيضاوية ذات لب عصيري عطري حامض.',
    'plant_family': 'زهرة الآلام (Passifloraceae)',
    'plant_type': 'نبات متسلق مثمر',
    'origin': 'جنوب البرازيل وباراغواي',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حرارة مثلى 20–30°م، ويتضرر من الصقيع.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 1000–2000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع بالبذور أو العقل على مسافة 3×3 م مع عريشة، وتثمر بعد 8–12 شهراً.',
    'general_notes': 'تعيش 4–6 سنوات إنتاجياً؛ تتأثر بالنيماتودا والذبول. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p99',
    'name_ar': 'فاكهة التنين (بيتايا)',
    'name_en': 'Dragon Fruit',
    'scientific_name': 'Hylocereus undatus',
    'local_names': 'فاكهة التنين، بيتايا',
    'description': 'صبار متسلق ينتج ثماراً حمراء كبيرة بلب أبيض أو أحمر حلو خفيف بالبذور السوداء.',
    'plant_family': 'الصبارية (Cactaceae)',
    'plant_type': 'نبات مثمر صبار متسلق',
    'origin': 'أمريكا الوسطى والجنوبية',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حرارة 20–30°م، ويتحمل جفافاً معتدلاً ويتضرر من الصقيع.',
    'suitable_soil': 'تربة رملية طميية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'يحتاج 600–1300 ملم؛ ري معتدل دون غدق.',
    'cultivation_information': 'يتكاثر بالعقل، ويُزرع على دعامات بمسافة 3×3 م، ويثمر بعد 12–18 شهراً.',
    'general_notes': 'يُزهر ليلاً؛ بعض الأصناف تحتاج لتلقيح يدوي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p100',
    'name_ar': 'الليتشي',
    'name_en': 'Lychee',
    'scientific_name': 'Litchi chinensis',
    'local_names': 'ليتشي، لتشي',
    'description': 'شجرة دائمة الخضرة (10–15 م) ثمارها حمراء قشرية ولبها أبيض عطري حلو.',
    'plant_family': 'الصابونية (Sapindaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب الصين',
    'suitable_climate': 'مناخ شبه استوائي؛ تحتاج شتاء بارداً وجافاً لحث الإزهار وصيفاً رطباً دافئاً.',
    'suitable_soil': 'تربة طميية عميقة غنية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم؛ ري منتظم أثناء نمو الثمار.',
    'cultivation_information': 'تُكاثر بالترقيد الهوائي، وتُزرع على مسافة 8–10 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'ثمارها سريعة التلف بعد القطف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p101',
    'name_ar': 'الرامبوتان',
    'name_en': 'Rambutan',
    'scientific_name': 'Nephelium lappaceum',
    'local_names': 'رامبوتان',
    'description': 'شجرة استوائية دائمة الخضرة (10–20 م) ثمارها حمراء شعرية ولبها أبيض حلو عصيري.',
    'plant_family': 'الصابونية (Sapindaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا (ماليزيا وإندونيسيا)',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 22–30°م وهطول أمطار منتظم.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 5–6.5.',
    'irrigation_requirements': 'تحتاج 2000–3000 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 8–10 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تحتاج لرطوبة جوية عالية؛ ثمارها سريعة التلف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p102',
    'name_ar': 'الدوريان',
    'name_en': 'Durian',
    'scientific_name': 'Durio zibethinus',
    'local_names': 'دوريان، فاكهة الملوك',
    'description': 'شجرة استوائية كبيرة (25–40 م) ثمارها شوكية كبيرة ولبها كريمي ذو رائحة قوية جداً.',
    'plant_family': 'الخبازية (Malvaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا (بورنيو وسومطرة)',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 24–30°م وأمطار موزعة طوال العام.',
    'suitable_soil': 'تربة طميية عميقة غنية جيدة الصرف pH 5–6.5.',
    'irrigation_requirements': 'تحتاج 1500–3000 ملم؛ لا تتحمل الجفاف ولا الغدق.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 10–12 م، وتثمر بعد 5–7 سنوات (أقل بالتطعيم).',
    'general_notes': 'تُحظر في بعض الأماكن العامة بسبب رائحتها؛ يتجنب تناولها مع الكحول. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p103',
    'name_ar': 'المانجوستين',
    'name_en': 'Mangosteen',
    'scientific_name': 'Garcinia mangostana',
    'local_names': 'مانجوستين، ملكة الفواكه',
    'description': 'شجرة استوائية دائمة الخضرة (6–25 م) ثمارها أرجوانية داكنة ولبها أبيض حلو حامض.',
    'plant_family': 'الخلفية (Clusiaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا (ماليزيا)',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 25–35°م، وتحتاج ظلاً في الصغر.',
    'suitable_soil': 'تربة طميية عميقة غنية بالمادة العضوية pH 5–6.5.',
    'irrigation_requirements': 'تحتاج 2000–3000 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تتكاثر بالبذور (بلا تلقيح) وتُزرع على مسافة 8–10 م، وتثمر بعد 7–10 سنوات.',
    'general_notes': 'نمو بطيء جداً؛ قشرتها غنية بالزانثونات. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p104',
    'name_ar': 'القشطة (تفاح السكر)',
    'name_en': 'Sugar Apple',
    'scientific_name': 'Annona squamosa',
    'local_names': 'قشطة، تفاح السكر',
    'description': 'شجرة صغيرة متساقطة الأوراق جزئياً (3–6 م) ثمارها كروية خضراء لبّها أبيض كريمي حلو.',
    'plant_family': 'القشطية (Annonaceae)',
    'plant_type': 'شجرة مثمرة صغيرة',
    'origin': 'أمريكا الاستوائية',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حرارة 22–30°م وتتحمل الجفاف نسبياً.',
    'suitable_soil': 'تربة رملية طميية جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 800–1500 ملم؛ يُقلل الري قبل الإزهار.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 4–5 م، وتثمر بعد 2–4 سنوات، وتُلقَّح يدوياً لزيادة العقد.',
    'general_notes': 'بذورها سامة؛ لا تُؤكل. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p105',
    'name_ar': 'الجاكفروت',
    'name_en': 'Jackfruit',
    'scientific_name': 'Artocarpus heterophyllus',
    'local_names': 'جاكفروت، فاكهة الخبز الهندية',
    'description': 'شجرة استوائية كبيرة (10–20 م) تنتج أكبر ثمرة شجرية (قد تصل إلى 30–40 كجم)، لبها أصفر حلو أو يُطبخ وهو غير ناضج.',
    'plant_family': 'التوتية (Moraceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب غرب الهند',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 22–35°م ولا تتحمل الصقيع.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 1500–2000 ملم؛ لا تتحمل الغدق.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 8–12 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تثمر على الجذع والأفرع الرئيسية (cauliflory). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p106',
    'name_ar': 'السدر (النبق)',
    'name_en': 'Christ\'s Thorn Jujube (Sidr)',
    'scientific_name': 'Ziziphus spina-christi',
    'local_names': 'سدر، نبق، دوم عربي',
    'description': 'شجرة شوكية دائمة الخضرة (5–10 م) ثمارها صغيرة حلوة (النبق) وأوراقها تُستخدم في الطب الشعبي والعسل.',
    'plant_family': 'النبقية (Rhamnaceae)',
    'plant_type': 'شجرة مثمرة صحراوية',
    'origin': 'شرق أفريقيا والجزيرة العربية',
    'suitable_climate': 'مناخ صحراوي وشبه صحراوي؛ تتحمل الحرارة العالية والجفاف.',
    'suitable_soil': 'تتحمل التربة الفقيرة والرملية والمالحة جيدة الصرف pH 6–8.5.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 200–500 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 6–8 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'من أهم أشجار الرعي والعسل (عسل السدر). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p107',
    'name_ar': 'الكرمبولا (فاكهة النجمة)',
    'name_en': 'Star Fruit',
    'scientific_name': 'Averrhoa carambola',
    'local_names': 'كرمبولا، فاكهة النجمة',
    'description': 'شجرة صغيرة دائمة الخضرة (5–10 م) ثمارها صفراء خماسية الأضلاع تأخذ شكل نجمة عند التقطيع.',
    'plant_family': 'الأوكسالية (Oxalidaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي؛ حرارة 25–32°م ويتضرر تحت 5°م.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1800–2500 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 5–6 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'تحتوي على حمض الأكساليك؛ تُجنَّب لمرضى الكلى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p108',
    'name_ar': 'السابوديلا (الصابوتا)',
    'name_en': 'Sapodilla',
    'scientific_name': 'Manilkara zapota',
    'local_names': 'سابوديلا، صابوتا، لوفر',
    'description': 'شجرة بطيئة النمو دائمة الخضرة (10–20 م) ثمارها بنية حلوة لبّها يشبه السكر البني وتُنتج لاتكس (الشيكل).',
    'plant_family': 'السابوتية (Sapotaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب المكسيك وأمريكا الوسطى',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حرارة 20–32°م.',
    'suitable_soil': 'تتحمل التربة الكلسية والرملية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 1000–2000 ملم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 8–10 م، وتثمر بعد 4–5 سنوات.',
    'general_notes': 'لا تُؤكل الثمار قبل النضج الكامل (لاتكس قابض). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p109',
    'name_ar': 'اللونجان',
    'name_en': 'Longan',
    'scientific_name': 'Dimocarpus longan',
    'local_names': 'لونجان، عين التنين',
    'description': 'شجرة دائمة الخضرة (10–20 م) ثمارها صغيرة بنية قشرية ولبها أبيض شفاف حلو عطري.',
    'plant_family': 'الصابونية (Sapindaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا (بورما)',
    'suitable_climate': 'مناخ شبه استوائي؛ أكثر تحملاً للبرد من الليتشي (حتى -4°م).',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1500–2000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُكاثر بالترقيد الهوائي، وتُزرع على مسافة 8–10 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تُجفف في الطب الصيني التقليدي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p110',
    'name_ar': 'التمر هندي',
    'name_en': 'Tamarind',
    'scientific_name': 'Tamarindus indica',
    'local_names': 'تمر هندي، عرديب',
    'description': 'شجرة بقولية دائمة الخضرة كبيرة (10–25 م) تنتج قروناً لبّها حلو حامض يستخدم في المشروبات والصلصات.',
    'plant_family': 'البقولية (Fabaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'شرق أفريقيا',
    'suitable_climate': 'مناخ استوائي وشبه استوائي جاف؛ تتحمل الحرارة والجفاف.',
    'suitable_soil': 'تتحمل التربة الفقيرة جيدة الصرف pH 5.5–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ تكفي 500–1500 ملم.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 10–12 م، وتثمر بعد 6–10 سنوات (أقل بالتطعيم).',
    'general_notes': 'تُحصد القرون الجافة بعد نضجها على الشجرة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p111',
    'name_ar': 'الشيريمويا',
    'name_en': 'Cherimoya',
    'scientific_name': 'Annona cherimola',
    'local_names': 'شيريمويا، قشطة جبلية',
    'description': 'شجرة صغيرة متساقطة جزئياً (5–8 م) ثمارها خضراء بلبّ أبيض كريمي حلو بنكهة مركبة.',
    'plant_family': 'القشطية (Annonaceae)',
    'plant_type': 'شجرة مثمرة',
    'origin': 'جبال الأنديز (الإكوادور وبيرو)',
    'suitable_climate': 'مناخ شبه استوائي معتدل مرتفع؛ تتحمل البرد الخفيف (حتى -3°م).',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 6.5–7.6.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم وتُلقَّح يدوياً غالباً، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'أزهارها صعبة التلقيح الطبيعي في خارج موطنها. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p112',
    'name_ar': 'الكوستارد (قلب الثور)',
    'name_en': 'Bullock\'s Heart (Custard Apple)',
    'scientific_name': 'Annona reticulata',
    'local_names': 'قلب الثور، كوستارد',
    'description': 'شجرة صغيرة (5–8 م) ثمارها كبيرة قلبية الشكل لبّها كريمي حلو.',
    'plant_family': 'القشطية (Annonaceae)',
    'plant_type': 'شجرة مثمرة صغيرة',
    'origin': 'أمريكا الوسطى والكاريبي',
    'suitable_climate': 'مناخ استوائي دافئ؛ حرارة 25–35°م.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 1000–2000 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'أقل شعبية من القشطة؛ البذور سامة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p113',
    'name_ar': 'فاكهة الخبز',
    'name_en': 'Breadfruit',
    'scientific_name': 'Artocarpus altilis',
    'local_names': 'فاكهة الخبز',
    'description': 'شجرة استوائية كبيرة (15–25 م) ثمارها نشوية كبيرة تُطبخ كالخبز أو البطاطس.',
    'plant_family': 'التوتية (Moraceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'غينيا الجديدة وجنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 22–32°م ولا تتحمل البرد.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 6–7.4.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تُكاثر بالعقل الجذرية أو الفسائل، وتُزرع على مسافة 10–12 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'مصدر غذائي مهم في جزر المحيط الهادئ. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p114',
    'name_ar': 'الفيجوا (جوافة التلة)',
    'name_en': 'Feijoa (Pineapple Guava)',
    'scientific_name': 'Acca sellowiana',
    'local_names': 'فيجوا، جوافة أناناس',
    'description': 'شجيرة دائمة الخضرة (2–7 م) ثمارها خضراء بيضاوية عطرية بنكهة الأناناس والجوافة.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'جنوب البرازيل وأوروغواي',
    'suitable_climate': 'مناخ معتدل دافئ؛ تتحمل البرد حتى -10°م.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 800–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 3–4 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'أزهارها صالحة للأكل؛ ثمارها تسقط عند النضج. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p115',
    'name_ar': 'التين الشوكي',
    'name_en': 'Prickly Pear',
    'scientific_name': 'Opuntia ficus-indica',
    'local_names': 'تين شوكي، صبار، صبير',
    'description': 'صبار شوكي ضخم (3–5 م) ينتج ثماراً حلوة ملونة (صفراء وحمراء) تُؤكل بعد إزالة الأشواك، وتُستخدم الألواح (النوبال) علفاً وغذاءً.',
    'plant_family': 'الصبارية (Cactaceae)',
    'plant_type': 'نبات مثمر صبار',
    'origin': 'المكسيك',
    'suitable_climate': 'مناخ جاف حار؛ يتحمل الحرارة العالية والجفاف الشديد والبرد حتى -10°م.',
    'suitable_soil': 'يتحمل التربة الرملية والفقيرة جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'يتحمل جفافاً شديداً؛ تكفي 200–400 ملم.',
    'cultivation_information': 'يتكاثر بالألواح (فصوص)، ويُزرع على مسافة 4–5 م، ويثمر بعد 2–3 سنوات.',
    'general_notes': 'أشواكه الدقيقة (الغلوكيدات) تتطلب قفازات عند القطف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p116',
    'name_ar': 'الكاكاو',
    'name_en': 'Cacao',
    'scientific_name': 'Theobroma cacao',
    'local_names': 'كاكاو',
    'description': 'شجرة استوائية دائمة الخضرة (4–8 م) تنتج ثماراً (قرون) بذورها هي مصدر الكاكاو والشوكولاتة.',
    'plant_family': 'الخبازية (Malvaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'حوض الأمازون وأمريكا الوسطى',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 21–32°م وتحتاج ظلاً.',
    'suitable_soil': 'تربة طميية عميقة غنية جيدة الصرف pH 5–7.5.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم تحت أشجار ظل على مسافة 3×3 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تُخمَّر البذور وتُجفف قبل التصنيع. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p117',
    'name_ar': 'البن (القهوة العربية)',
    'name_en': 'Arabica Coffee',
    'scientific_name': 'Coffea arabica',
    'local_names': 'بن، قهوة',
    'description': 'شجيرة دائمة الخضرة (2–5 م) تنتج ثماراً حمراء (كرز القهوة) بذورها هي حبوب البن.',
    'plant_family': 'الفوية (Rubiaceae)',
    'plant_type': 'شجيرة مثمرة دائمة الخضرة',
    'origin': 'مرتفعات إثيوبيا',
    'suitable_climate': 'مناخ استوائي معتدل مرتفع؛ حرارة 18–24°م وارتفاع 1000–2000 م.',
    'suitable_soil': 'تربة بركانية طميية غنية جيدة الصرف pH 6–6.5.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع بالشتلات على مسافة 2×2 م تحت ظل جزئي، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'حساسة لصدأ البن؛ تُقطف الثمار يدوياً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p118',
    'name_ar': 'الجرانادييا',
    'name_en': 'Sweet Granadilla',
    'scientific_name': 'Passiflora ligularis',
    'local_names': 'جرانادييا، باشن فروت حلو',
    'description': 'نبات متسلق معمر ثماره برتقالية ولبّها شفاف حلو أقل حموضة من الباشن فروت.',
    'plant_family': 'زهرة الآلام (Passifloraceae)',
    'plant_type': 'نبات متسلق مثمر',
    'origin': 'جبال الأنديز',
    'suitable_climate': 'مناخ استوائي معتدل مرتفع؛ حرارة 15–22°م.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع بالبذور أو العقل على عريشة، وتثمر بعد 12–18 شهراً.',
    'general_notes': 'لا تتحمل الحرارة العالية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p119',
    'name_ar': 'تفاحة النجمة (الكاينيتو)',
    'name_en': 'Star Apple',
    'scientific_name': 'Chrysophyllum cainito',
    'local_names': 'كاينيتو، تفاح النجمة',
    'description': 'شجرة استوائية دائمة الخضرة (10–20 م) ثمارها بنفسجية أو خضراء لبّها هلامي حلو يُظهر نجمة عند التقطيع.',
    'plant_family': 'السابوتية (Sapotaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'أمريكا الوسطى والكاريبي',
    'suitable_climate': 'مناخ استوائي؛ حرارة 22–30°م.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم؛ تتحمل جفافاً قصيراً.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 8–10 م، وتثمر بعد 5–8 سنوات.',
    'general_notes': 'يُهمل قشرتها لأنها تحوي لاتكساً لاصقاً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p120',
    'name_ar': 'الأمبريلا (فاكهة الكيدوندونغ)',
    'name_en': 'Ambarella (June Plum)',
    'scientific_name': 'Spondias dulcis',
    'local_names': 'أمبريلا، برقوق جونز',
    'description': 'شجرة استوائية متساقطة الأوراق جزئياً (10–25 م) ثمارها صفراء مقرمشة حامضة حلوة.',
    'plant_family': 'الأناكاردية (Anacardiaceae)',
    'plant_type': 'شجرة مثمرة',
    'origin': 'ميلانيزيا وبولينيزيا',
    'suitable_climate': 'مناخ استوائي؛ حرارة 22–32°م.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ تتحمل جفافاً قصيراً.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 8–10 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تُؤكل طازجة أو مخللة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p121',
    'name_ar': 'الأسيرولا (كرز الباربادوس)',
    'name_en': 'Acerola (Barbados Cherry)',
    'scientific_name': 'Malpighia emarginata',
    'local_names': 'أسيرولا، كرز الباربادوس',
    'description': 'شجيرة دائمة الخضرة (2–6 م) ثمارها حمراء صغيرة من أعلى المصادر الطبيعية لفيتامين C (أكثر من 1000 ملغ/100 غ).',
    'plant_family': 'المالبيجية (Malpighiaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'الكاريبي وأمريكا الوسطى والجنوبية',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ تتحمل الحرارة وتتضرر تحت 5°م.',
    'suitable_soil': 'تتحمل التربة الفقيرة جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 1000–2000 ملم.',
    'cultivation_information': 'تتكاثر بالعقل أو التطعيم، وتُزرع على مسافة 3–4 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'ثمارها قصيرة العمر بعد القطف وتُعصر مباشرة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p122',
    'name_ar': 'الماميي',
    'name_en': 'Mammee Apple',
    'scientific_name': 'Mammea americana',
    'local_names': 'ماميي، مشمش سانتو دومينغو',
    'description': 'شجرة استوائية دائمة الخضرة (15–20 م) ثمارها كبيرة بنية ولبّها برتقالي حلو يشبه المشمش.',
    'plant_family': 'الخلفية (Calophyllaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جزر الكاريبي وشمال أمريكا الجنوبية',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 22–32°م.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 8–10 م، وتثمر بعد 6–10 سنوات.',
    'general_notes': 'البذور سامة لا تُؤكل. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p123',
    'name_ar': 'التفاح الملبار',
    'name_en': 'Malay Apple',
    'scientific_name': 'Syzygium malaccense',
    'local_names': 'تفاح ملبار، جامبو الملايو',
    'description': 'شجرة استوائية دائمة الخضرة (10–20 م) ثمارها حمراء بيضاوية لبّها أبيض عصيري خفيف الحلاوة.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق آسيا (ماليزيا)',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 22–32°م.',
    'suitable_soil': 'تربة طميية رطبة جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 8–10 م، وتثمر بعد 5–7 سنوات.',
    'general_notes': 'تُؤكل طازجة وتُستعمل زينة أيضاً. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p124',
    'name_ar': 'الجوافة الفراولة',
    'name_en': 'Strawberry Guava',
    'scientific_name': 'Psidium cattleyanum',
    'local_names': 'جوافة فراولة، جوافة صينية',
    'description': 'شجيرة دائمة الخضرة (2–6 م) ثمارها حمراء أو صفراء صغيرة بنكهة الفراولة.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'شرق البرازيل',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ تتحمل البرد حتى -5°م.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 5–7.',
    'irrigation_requirements': 'تحتاج 1000–2000 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 3–4 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'قد تصبح غازية في بعض الجزر. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p125',
    'name_ar': 'الجبوتيكابا',
    'name_en': 'Jabuticaba',
    'scientific_name': 'Plinia cauliflora',
    'local_names': 'جبوتيكابا، عنب البرازيل',
    'description': 'شجرة صغيرة دائمة الخضرة (3–10 م) تثمر ثمارها السوداء الصغيرة على الجذع مباشرة، وتشبه العنب.',
    'plant_family': 'الآسية (Myrtaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب شرق البرازيل',
    'suitable_climate': 'مناخ شبه استوائي؛ تتحمل البرد حتى -3°م.',
    'suitable_soil': 'تربة طميية حمضية غنية جيدة الصرف pH 5–6.5.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم؛ ري منتظم.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 6–8 م، وتثمر بعد 8–15 سنة (أقل بالتطعيم).',
    'general_notes': 'نموها بطيء؛ تُؤكل الثمار طازجة أو تُصنَّع نبيذاً ومربى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p126',
    'name_ar': 'الأبيو',
    'name_en': 'Abiu',
    'scientific_name': 'Pouteria caimito',
    'local_names': 'أبيو',
    'description': 'شجرة استوائية دائمة الخضرة (5–15 م) ثمارها صفراء بيضاوية لبّها أبيض هلامي حلو.',
    'plant_family': 'السابوتية (Sapotaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'غابات الأمازون',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 24–30°م.',
    'suitable_soil': 'تربة طميية غنية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو التطعيم، وتُزرع على مسافة 6–8 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'يجب أكل ثمارها ناضجة تماماً لتجنب اللاتكس. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p127',
    'name_ar': 'الغوانابانا (القشطة الشائكة)',
    'name_en': 'Soursop',
    'scientific_name': 'Annona muricata',
    'local_names': 'غوانابانا، قشطة شوكية، جرافيولا',
    'description': 'شجرة استوائية دائمة الخضرة (5–10 م) ثمارها كبيرة شوكية لبّها أبيض كريمي حلو حامض.',
    'plant_family': 'القشطية (Annonaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جزر الكاريبي وأمريكا الوسطى',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 25–30°م وتتضرر تحت 5°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1500–2000 ملم.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 5–6 م، وتثمر بعد 3–5 سنوات.',
    'general_notes': 'تحتوي البذور والأوراق على أسيتوجينين قد يكون سامّاً عصبياً عند الإفراط؛ يُنصح بتجنب استخدامها علاجياً دون إشراف طبي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p128',
    'name_ar': 'البرتقال الدموي',
    'name_en': 'Blood Orange',
    'scientific_name': 'Citrus × sinensis \'Moro\'',
    'local_names': 'برتقال دموي، برتقال أحمر',
    'description': 'شجرة حمضيات (3–6 م) ثمارها حلوة بلب أحمر داكن بسبب صبغة الأنثوسيانين، ويلزمها برودة ليلية لتلوين الثمار.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'صقلية (إيطاليا)',
    'suitable_climate': 'مناخ متوسطي؛ يحتاج فارقاً بين حرارة الليل والنهار لتكوين اللون.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 900–1200 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على النارنج، وتُزرع على مسافة 5–6 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'تُحصد في أواخر الشتاء والربيع. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p129',
    'name_ar': 'الليم الكافير',
    'name_en': 'Makrut Lime',
    'scientific_name': 'Citrus hystrix',
    'local_names': 'ليم كافير، ليمون كافير',
    'description': 'شجيرة حمضيات (2–5 م) تُستخدم أوراقها العطرية المزدوجة في المطابخ الآسيوية، وثمارها خشنة القشرة قليلة العصير.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجيرة مثمرة / عطرية',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حساسة للبرد.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم.',
    'cultivation_information': 'تتكاثر بالتطعيم أو العقل، وتُزرع على مسافة 3–4 م، وتثمر بعد 3 سنوات.',
    'general_notes': 'تُجمع الأوراق على مدار السنة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p130',
    'name_ar': 'الباشن فروت الأصفر',
    'name_en': 'Yellow Passion Fruit',
    'scientific_name': 'Passiflora edulis f. flavicarpa',
    'local_names': 'ماراكويا صفراء، باشن فروت أصفر',
    'description': 'نبات متسلق ثماره صفراء كبيرة ولبّها حامض مرتفع العطرية تُستعمل في العصائر.',
    'plant_family': 'زهرة الآلام (Passifloraceae)',
    'plant_type': 'نبات متسلق مثمر',
    'origin': 'البرازيل',
    'suitable_climate': 'مناخ استوائي دافئ؛ حرارة 25–30°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم.',
    'cultivation_information': 'تُزرع بالبذور أو العقل على مسافة 3×3 م مع عريشة، وتثمر بعد 6–9 أشهر.',
    'general_notes': 'تحتاج لتلقيح بواسطة النحل الكبير (Xylocopa). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p131',
    'name_ar': 'العنب بلا بذور (تومبسون)',
    'name_en': 'Thompson Seedless Grape',
    'scientific_name': 'Vitis vinifera \'Thompson Seedless\'',
    'local_names': 'عنب بلا بذور، سلطانا',
    'description': 'صنف عنب أخضر بلا بذور واسع الانتشار يُؤكل طازجاً أو يُجفف ويُنتج الزبيب.',
    'plant_family': 'العنبية (Vitaceae)',
    'plant_type': 'نبات متسلق مثمر معمر',
    'origin': 'غرب آسيا (منطقة بحر قزوين)',
    'suitable_climate': 'مناخ متوسطي حار جاف؛ يحتاج صيفاً طويلاً حاراً وجافاً.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'يحتاج 500–800 ملم؛ ري منتظم قبل النضج.',
    'cultivation_information': 'يُزرع بالعقل على مسافة 2×3 م مع عريشة، ويثمر بعد 2–3 سنوات، ويُحتاج إلى معاملات تكبير الحبات.',
    'general_notes': 'يتأثر بالبياض الدقيقي والزغبي. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p132',
    'name_ar': 'اللوز المر',
    'name_en': 'Bitter Almond',
    'scientific_name': 'Prunus dulcis var. amara',
    'local_names': 'لوز مر',
    'description': 'شجرة لوز متساقطة الأوراق (4–10 م) تنتج بذوراً تحوي الأميغدالين وتُستعمل لإنتاج الزيت العطري بعد إزالة السم.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'غرب آسيا',
    'suitable_climate': 'مناخ متوسطي؛ شتاء معتدل وصيف حار جاف.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 500–900 ملم.',
    'cultivation_information': 'تُزرع على مسافة 5–7 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'سامة نيئة بسبب السيانيد؛ لا يجوز تناول بذورها دون معالجة حرارية متخصصة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p133',
    'name_ar': 'السفرجل الياباني',
    'name_en': 'Japanese Quince',
    'scientific_name': 'Chaenomeles japonica',
    'local_names': 'سفرجل ياباني',
    'description': 'شجيرة شائكة متساقطة الأوراق (1–2 م) ثمارها صغيرة صفراء عطرية قاسية تُصنّع مربى.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'اليابان',
    'suitable_climate': 'مناخ معتدل بارد؛ تتحمل البرد حتى -25°م.',
    'suitable_soil': 'تتحمل التربة الفقيرة جيدة الصرف pH 5.5–7.5.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ تتحمل الجفاف.',
    'cultivation_information': 'تتكاثر بالعقل أو الترقيد، وتُزرع على مسافة 1.5–2 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'تُستخدم كسياج وزينة إضافة إلى الإثمار. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p134',
    'name_ar': 'الخيار الشجري (بيلمبي)',
    'name_en': 'Bilimbi (Cucumber Tree)',
    'scientific_name': 'Averrhoa bilimbi',
    'local_names': 'بيلمبي، خيار شجري',
    'description': 'شجرة صغيرة دائمة الخضرة (5–10 م) ثمارها أسطوانية خضراء شديدة الحموضة تُستعمل في المخللات والصلصات.',
    'plant_family': 'الأوكسالية (Oxalidaceae)',
    'plant_type': 'شجرة مثمرة صغيرة',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 25–35°م.',
    'suitable_soil': 'تربة طميية رطبة جيدة الصرف pH 5.5–6.5.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 4–5 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'تحتوي على حمض الأكساليك؛ تُجنَّب لمرضى الكلى. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p135',
    'name_ar': 'الليمون الحلو (ليمون بلدي حلو)',
    'name_en': 'Sweet Lime',
    'scientific_name': 'Citrus limetta',
    'local_names': 'ليمون حلو، لايم حلو',
    'description': 'شجرة حمضيات (3–5 م) ثمارها صفراء مستديرة حلوة قليلة الحموضة.',
    'plant_family': 'السذابية (Rutaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'جنوب آسيا (الهند)',
    'suitable_climate': 'مناخ دافئ؛ حرارة 20–30°م.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.5.',
    'irrigation_requirements': 'تحتاج 900–1300 ملم.',
    'cultivation_information': 'تُطعَّم وتُزرع على مسافة 5–6 م، وتثمر بعد 3 سنوات.',
    'general_notes': 'تُشرب عصيراً في المناطق الحارة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p136',
    'name_ar': 'الفولسا',
    'name_en': 'Phalsa (Falsa)',
    'scientific_name': 'Grewia asiatica',
    'local_names': 'فالسا، فولسا',
    'description': 'شجيرة (2–4 م) ثمارها صغيرة أرجوانية حلوة حامضة تُستعمل في المشروبات المنعشة.',
    'plant_family': 'الخبازية (Malvaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'جنوب آسيا',
    'suitable_climate': 'مناخ حار جاف؛ تتحمل الحرارة والجفاف.',
    'suitable_soil': 'تتحمل تربة متنوعة جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 500–800 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُقلَّم سنوياً بشدة قبل الربيع، وتثمر في العام الثاني.',
    'general_notes': 'ثمارها سريعة التلف بعد القطف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p137',
    'name_ar': 'الكارندا',
    'name_en': 'Karonda (Carissa carandas)',
    'scientific_name': 'Carissa carandas',
    'local_names': 'كارندا، كاريسا',
    'description': 'شجيرة شوكية دائمة الخضرة (2–4 م) ثمارها صغيرة حمراء حامضة تُصنَّع مخللات ومربى.',
    'plant_family': 'الدفلية (Apocynaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'الهند وجنوب آسيا',
    'suitable_climate': 'مناخ حار جاف إلى شبه رطب؛ تتحمل الجفاف.',
    'suitable_soil': 'تتحمل التربة الفقيرة جيدة الصرف pH 6–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 600–1000 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع كسياج أو بمسافة 2×2 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'الثمار الفجة تحوي لاتكساً؛ تُؤكل ناضجة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p138',
    'name_ar': 'الموز الأحمر',
    'name_en': 'Red Banana',
    'scientific_name': 'Musa acuminata \'Red Dacca\'',
    'local_names': 'موز أحمر',
    'description': 'نبات عشبي عملاق (3–5 م) ثماره قصيرة بقشرة حمراء مائلة للبنفسجي ولب كريمي حلو.',
    'plant_family': 'الموزية (Musaceae)',
    'plant_type': 'نبات مثمر عشبي معمر',
    'origin': 'جنوب شرق آسيا',
    'suitable_climate': 'مناخ استوائي؛ حرارة 25–30°م ويتضرر تحت 10°م.',
    'suitable_soil': 'تربة طميية عميقة غنية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'يحتاج 1500–2500 ملم؛ ري منتظم.',
    'cultivation_information': 'يتكاثر بالفسائل، ويُزرع على مسافة 3×3 م، ويثمر بعد 10–14 شهراً.',
    'general_notes': 'أقل إنتاجية من الكافنديش؛ حساس للرياح. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p139',
    'name_ar': 'النوني',
    'name_en': 'Noni',
    'scientific_name': 'Morinda citrifolia',
    'local_names': 'نوني، توت هندي',
    'description': 'شجرة صغيرة دائمة الخضرة (3–6 م) ثمارها متعرجة بيضاء ذات رائحة قوية، وتُستعمل في الطب الشعبي والعصائر.',
    'plant_family': 'الفوية (Rubiaceae)',
    'plant_type': 'شجرة مثمرة صغيرة',
    'origin': 'جنوب شرق آسيا وأستراليا',
    'suitable_climate': 'مناخ استوائي؛ تتحمل الملوحة والجفاف والحرارة.',
    'suitable_soil': 'تتحمل التربة الرملية والمالحة جيدة الصرف pH 5–8.',
    'irrigation_requirements': 'تتحمل الجفاف؛ 1000–2500 ملم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 3–4 م، وتثمر بعد 12–18 شهراً.',
    'general_notes': 'قد يضر بالكبد عند الإفراط؛ يُنصح بالاعتدال واستشارة الطبيب. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p140',
    'name_ar': 'فاكهة المعجزة',
    'name_en': 'Miracle Fruit',
    'scientific_name': 'Synsepalum dulcificum',
    'local_names': 'فاكهة المعجزة، توت المعجزة',
    'description': 'شجيرة دائمة الخضرة (1–4 م) ثمارها حمراء صغيرة تحتوي على بروتين الميراكيولين الذي يجعل الحامض يبدو حلواً مؤقتاً.',
    'plant_family': 'السابوتية (Sapotaceae)',
    'plant_type': 'شجيرة مثمرة',
    'origin': 'غرب أفريقيا',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 20–32°م.',
    'suitable_soil': 'تربة طميية حمضية جيدة الصرف pH 4.5–5.8.',
    'irrigation_requirements': 'تحتاج 1500–2500 ملم؛ ري منتظم.',
    'cultivation_information': 'تتكاثر بالبذور أو العقل، وتُزرع على مسافة 2–3 م، وتثمر بعد 3–4 سنوات.',
    'general_notes': 'ثمارها لا تُخزن طويلاً؛ تُؤكل طازجة. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p141',
    'name_ar': 'نخيل الزيت',
    'name_en': 'Oil Palm',
    'scientific_name': 'Elaeis guineensis',
    'local_names': 'نخيل الزيت',
    'description': 'نخلة (10–20 م) تنتج عناقيد ثمار حمراء يُستخرج منها زيت النخيل وزيت النواة، وهو أكثر الزيوت النباتية إنتاجاً في العالم.',
    'plant_family': 'النخيلية (Arecaceae)',
    'plant_type': 'شجرة مثمرة زيتية',
    'origin': 'غرب ووسط أفريقيا',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 24–28°م وأمطار 2000–3000 ملم.',
    'suitable_soil': 'تربة طميية عميقة جيدة الصرف pH 4–6.',
    'irrigation_requirements': 'تحتاج 2000–3000 ملم؛ لا تتحمل الجفاف.',
    'cultivation_information': 'تُزرع الشتلات على مسافة 9×9 م، وتثمر بعد 2.5–3.5 سنة، وتنتج حتى 25–30 سنة.',
    'general_notes': 'زراعتها توسعية على حساب الغابات في بعض الدول؛ يُنصح باعتماد الاستدامة (RSPO). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p142',
    'name_ar': 'الأساي',
    'name_en': 'Açaí Palm',
    'scientific_name': 'Euterpe oleracea',
    'local_names': 'أساي، أساي بيري',
    'description': 'نخلة متعددة الجذوع (15–25 م) تنتج ثماراً أرجوانية داكنة غنية بالأنثوسيانين والدهون.',
    'plant_family': 'النخيلية (Arecaceae)',
    'plant_type': 'شجرة مثمرة استوائية',
    'origin': 'منطقة الأمازون (دلتا الأمازون)',
    'suitable_climate': 'مناخ استوائي رطب؛ حرارة 25–30°م وأمطار غزيرة.',
    'suitable_soil': 'تربة غرينية رطبة جيدة الصرف pH 4.5–6.',
    'irrigation_requirements': 'تحتاج 2000–3500 ملم وتتحمل غمر الجذور.',
    'cultivation_information': 'تتكاثر بالبذور أو الفسائل، وتثمر بعد 4–5 سنوات، وتُقطف العناقيد يدوياً.',
    'general_notes': 'ثمارها سريعة التلف فتُصنَّع كمعجون مجمد. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p143',
    'name_ar': 'الهجليج',
    'name_en': 'Desert Date',
    'scientific_name': 'Balanites aegyptiaca',
    'local_names': 'هجليج، لالوب، بلح الصحراء',
    'description': 'شجرة شوكية دائمة الخضرة (6–10 م) ثمارها صفراء تشبه التمر تُؤكل وتُستخرج من بذورها زيوت.',
    'plant_family': 'الزيجوفيلية (Zygophyllaceae)',
    'plant_type': 'شجرة مثمرة صحراوية',
    'origin': 'أفريقيا وشبه الجزيرة العربية',
    'suitable_climate': 'مناخ صحراوي وسافانا جاف؛ تتحمل الحرارة العالية والجفاف.',
    'suitable_soil': 'تتحمل تربة رملية وفقيرة ومالحة جيدة الصرف.',
    'irrigation_requirements': 'تتحمل الجفاف الشديد؛ 200–800 ملم.',
    'cultivation_information': 'تتكاثر بالبذور، وتُزرع على مسافة 8–10 م، وتثمر بعد 5–8 سنوات.',
    'general_notes': 'تُستعمل أيضاً علفاً للماشية. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p144',
    'name_ar': 'الدراق المسطح',
    'name_en': 'Flat Peach (Saturn Peach)',
    'scientific_name': 'Prunus persica var. platycarpa',
    'local_names': 'دراق مسطح، خوخ دونات',
    'description': 'شجرة متساقطة الأوراق (3–5 م) ثمارها مفلطحة ولبّها أبيض حلو وعطري.',
    'plant_family': 'الوردية (Rosaceae)',
    'plant_type': 'شجرة مثمرة متساقطة الأوراق',
    'origin': 'الصين',
    'suitable_climate': 'مناخ معتدل؛ تحتاج 400–800 ساعة برودة.',
    'suitable_soil': 'تربة طميية رملية جيدة الصرف pH 6–7.',
    'irrigation_requirements': 'تحتاج 600–900 ملم؛ ري منتظم.',
    'cultivation_information': 'تُطعَّم على أصل الخوخ، وتُزرع على مسافة 4–5 م، وتثمر بعد 2–3 سنوات.',
    'general_notes': 'ثمارها حساسة وسريعة التلف. المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'p145',
    'name_ar': 'الزابوتي الأسود',
    'name_en': 'Black Sapote',
    'scientific_name': 'Diospyros nigra',
    'local_names': 'زابوتي أسود، كاكي شوكولاتة',
    'description': 'شجرة استوائية دائمة الخضرة (10–25 م) ثمارها خضراء ولبّها بني داكن حلو يُشبه الكسترد بالشوكولاتة.',
    'plant_family': 'الأبنوسية (Ebenaceae)',
    'plant_type': 'شجرة مثمرة دائمة الخضرة',
    'origin': 'المكسيك وأمريكا الوسطى',
    'suitable_climate': 'مناخ استوائي وشبه استوائي؛ حرارة 20–30°م.',
    'suitable_soil': 'تربة طميية جيدة الصرف pH 5.5–7.',
    'irrigation_requirements': 'تحتاج 1200–2000 ملم.',
    'cultivation_information': 'تُزرع بالبذور أو التطعيم على مسافة 8–10 م، وتثمر بعد 4–6 سنوات.',
    'general_notes': 'لا تُؤكل الثمار قبل النضج التام (طراوة اللب). المراجع: FAO EcoCrop Database؛ FAO Irrigation and Drainage Paper 56 (Crop Evapotranspiration).',
    'image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
];

// ===== 2. Diseases (مرض) =====
const List<Map<String, Object?>> diseasesSeedData = [
  {
    'id': 'd1',
    'name_ar': 'الصدأ الأصفر في القمح',
    'name_en': 'Wheat Yellow (Stripe) Rust',
    'scientific_name': 'Puccinia striiformis f. sp. tritici',
    'disease_code': 'FUN-001',
    'description': 'مرض فطري مدمر يصيب القمح والشعير، ويُعد من أهم أمراض الحبوب في المناطق الباردة الرطبة، وقد يسبب خسائر تصل إلى 40% أو أكثر في الأصناف الحساسة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، أغماد الأوراق، السنابل',
    'symptoms_description': 'تظهر بثرات صفراء إلى برتقالية صغيرة مرتبة في خطوط متوازية على الأوراق، وتتحول لاحقاً إلى خطوط سوداء، ويحدث اصفرار وجفاف مبكر للأوراق ونقص في امتلاء الحبوب.',
    'causes_description': 'فطر Puccinia striiformis f. sp. tritici من الفطريات الإجبارية التطفل، ينتقل بجراثيم اليوريدوسبور.',
    'favorable_conditions': 'حرارة 10–15°م، ورطوبة عالية وندى كثيف، وأمطار خفيفة، وزراعة أصناف حساسة بكثافة عالية.',
    'transmission_method': 'ينتقل بالرياح لمسافات طويلة، ويبقى على نباتات القمح المتطوعة والأعشاب النجيلية.',
    'environmental_factors': 'الحرارة فوق 25°م توقف نشاطه، والضباب والندى يساعدان على الإصابة، والتسميد النيتروجيني الزائد يزيد الشدة.',
    'disease_development': 'تنبت الجراثيم على الورقة المبللة وتخترق الثغور، وتظهر البثرات بعد 7–14 يوماً، وتتكرر دورات العدوى عدة مرات في الموسم.',
    'general_notes': 'يُكافح بزراعة أصناف مقاومة وتطبيق مبيدات فطرية جهازية (التريازولات) عند ظهور الأعراض، والتخلص من القمح المتطوع.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd2',
    'name_ar': 'صدأ الساق (الأسود) في القمح',
    'name_en': 'Wheat Stem (Black) Rust',
    'scientific_name': 'Puccinia graminis f. sp. tritici',
    'disease_code': 'FUN-002',
    'description': 'مرض فطري خطير يصيب القمح والشعير، ظهرت منه سلالة Ug99 شديدة الضراوة، ويسبب خسائر كبيرة في الظروف الدافئة الرطبة.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'السيقان، أغماد الأوراق، الأوراق، السنابل',
    'symptoms_description': 'تظهر بثرات بنية محمرة مستطيلة بارزة على الساق وأغماد الأوراق تتمزق فيها البشرة وتكشف مسحوقاً بنياً، وتتحول لاحقاً إلى سوداء، فتضعف الساق ويحدث رقاد وانكماش في الحبوب.',
    'causes_description': 'فطر Puccinia graminis f. sp. tritici يحتاج إلى عائل بديل (البرباريس) في دورة حياته الكاملة في بعض المناطق.',
    'favorable_conditions': 'حرارة 20–30°م، ورطوبة عالية، وندى لساعات طويلة، وأصناف حساسة.',
    'transmission_method': 'الرياح تنقل جراثيم اليوريدوسبور لمسافات بعيدة، ويبقى على بقايا المحصول والبرباريس.',
    'environmental_factors': 'الطقس الدافئ الرطب في الربيع المتأخر، والأمطار الخفيفة، والكثافة النباتية العالية.',
    'disease_development': 'تنبت الجراثيم وتخترق الأنسجة وتتكون البثرات خلال 7–10 أيام، ثم تظهر الجراثيم الشتوية السوداء في نهاية الموسم.',
    'general_notes': 'أهم وسيلة هي الأصناف المقاومة، ويُستخدم الرش الوقائي بالمبيدات الفطرية، وإزالة نباتات البرباريس القريبة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd3',
    'name_ar': 'صدأ الأوراق (البني) في القمح',
    'name_en': 'Wheat Leaf (Brown) Rust',
    'scientific_name': 'Puccinia triticina',
    'disease_code': 'FUN-003',
    'description': 'من أكثر أمراض الصدأ انتشاراً في القمح عالمياً، ويسبب خسائر تصل إلى 10–30% في الأصناف الحساسة.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق وأغماد الأوراق',
    'symptoms_description': 'بثرات صغيرة دائرية برتقالية إلى بنية متناثرة على سطح الورقة العلوي، وفي نهاية الموسم تتكون بثرات سوداء، وتؤدي إلى جفاف الأوراق وصغر حجم الحبوب.',
    'causes_description': 'فطر Puccinia triticina إجباري التطفل، ينتشر بجراثيم يوريدوسبور على الأوراق.',
    'favorable_conditions': 'حرارة 15–25°م ورطوبة عالية وندى ليلي وأصناف حساسة.',
    'transmission_method': 'ينتقل بالرياح ويبقى على القمح المتطوع والأعشاب النجيلية.',
    'environmental_factors': 'الندى الغزير والأمطار الخفيفة والتسميد النيتروجيني المفرط.',
    'disease_development': 'يستغرق ظهور الأعراض 7–10 أيام بعد العدوى ويزداد خلال طور الإسبال.',
    'general_notes': 'تُستعمل أصناف مقاومة ومبيدات فطرية جهازية عند أول ظهور البثرات.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd4',
    'name_ar': 'البياض الدقيقي في الحبوب',
    'name_en': 'Powdery Mildew of Cereals',
    'scientific_name': 'Blumeria graminis',
    'disease_code': 'FUN-004',
    'description': 'مرض فطري يصيب القمح والشعير ويظهر على شكل مسحوق أبيض على الأوراق، ويقلل التمثيل الضوئي والمحصول.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، الأغماد، السنابل',
    'symptoms_description': 'بقع مسحوقية بيضاء إلى رمادية على سطح الأوراق، تتحول لاحقاً إلى مواقع بنية مع كتل سوداء صغيرة، ويصفر النسيج المصاب ويجف.',
    'causes_description': 'فطر Blumeria graminis f. sp. tritici (للقمح) وf. sp. hordei (للشعير).',
    'favorable_conditions': 'حرارة 15–22°م ورطوبة جوية عالية (دون بلل الأوراق) وكثافة نباتية عالية وظل.',
    'transmission_method': 'ينتقل بالرياح (كونيديات)، ويبقى على بقايا المحاصيل والنباتات المتطوعة.',
    'environmental_factors': 'الرطوبة العالية والتسميد النيتروجيني الزائد وضعف التهوية.',
    'disease_development': 'تنبت الجراثيم على سطح الورقة وتكوّن ميسيليوماً سطحياً يُنتج جراثيم كونيدية جديدة كل 7–10 أيام.',
    'general_notes': 'مقاومة الأصناف وتخفيف الكثافة والتسميد المتوازن، ويُستخدم الكبريت أو مبيدات التريازول عند الحاجة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd5',
    'name_ar': 'اللفحة المتأخرة',
    'name_en': 'Late Blight',
    'scientific_name': 'Phytophthora infestans',
    'disease_code': 'FUN-005',
    'description': 'أحد أخطر أمراض البطاطس والطماطم، وهو سبب المجاعة الكبرى في أيرلندا (1845–1849)، ويدمّر المحصول في أيام قليلة تحت ظروف مناسبة.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، السيقان، الثمار، الدرنات',
    'symptoms_description': 'بقع زيتية رمادية خضراء على الأوراق تتحول بسرعة إلى بنية سوداء مع نمو أبيض زغبي أسفل الورقة، وتظهر بقع بنية على الثمار والدرنات وعفن جاف أو رطب.',
    'causes_description': 'كائن Phytophthora infestans (شبيه بالفطر) ينتج حوافظ سبورانجية وجراثيم متحركة (زوسبور).',
    'favorable_conditions': 'حرارة 10–24°م، ورطوبة نسبية أكثر من 90%، وأمطار أو ندى كثيف لأكثر من 10 ساعات.',
    'transmission_method': 'ينتقل بالرياح والمطر والتقاوي المصابة وبقايا الدرنات في التربة.',
    'environmental_factors': 'الجو الملبد بالغيوم والرطب والمعتدل البرودة، وكثافة الأوراق.',
    'disease_development': 'تنبت الحوافظ وتخترق الأنسجة، وتظهر الأعراض خلال 3–5 أيام، وتنتشر في الحقل بسرعة خلال أسبوع في الظروف المثالية.',
    'general_notes': 'تُستخدم تقاوي سليمة وأصناف مقاومة، ورش وقائي بمبيدات النحاس أو ميتالاكسيل، وإزالة النباتات المصابة وبقايا الدرنات.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd6',
    'name_ar': 'اللفحة المبكرة',
    'name_en': 'Early Blight',
    'scientific_name': 'Alternaria solani',
    'disease_code': 'FUN-006',
    'description': 'مرض فطري شائع على الطماطم والبطاطس والباذنجان، يسبب تبقعاً دائرياً على الأوراق وتساقطها المبكر.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، السيقان، الثمار',
    'symptoms_description': 'بقع بنية داكنة بحلقات متحدة المركز (شكل هدف) على الأوراق السفلى أولاً، مع اصفرار حولها، وبقع غائرة على الثمار قرب العنق.',
    'causes_description': 'فطر Alternaria solani يعيش على بقايا النباتات والتربة.',
    'favorable_conditions': 'حرارة 24–29°م، وتبادل الجفاف والرطوبة، وإجهاد النبات وسوء التغذية.',
    'transmission_method': 'ينتقل بالمطر والرياح والأدوات والتقاوي والشتلات المصابة.',
    'environmental_factors': 'التسميد النيتروجيني الضعيف، والندى، والري بالرش.',
    'disease_development': 'يبدأ على الأوراق السفلى المسنة ويتقدم إلى أعلى، وتتكون الجراثيم في البقع القديمة وتصيب أوراقاً جديدة.',
    'general_notes': 'دورة زراعية 2–3 سنوات، وري بالتنقيط، وإزالة الأوراق المصابة، ورش بمبيدات الكلوروثالونيل أو النحاس.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd7',
    'name_ar': 'البياض الدقيقي في القرعيات',
    'name_en': 'Cucurbit Powdery Mildew',
    'scientific_name': 'Podosphaera xanthii',
    'disease_code': 'FUN-007',
    'description': 'مرض فطري يصيب الخيار والبطيخ والشمام وغيرها، ويظهر كمسحوق أبيض على الأوراق.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، السيقان، أحياناً الثمار',
    'symptoms_description': 'بقع بيضاء دقيقية تغطي سطحي الورقة وتتسع، ثم تصفر وتجف، وتنخفض جودة الثمار.',
    'causes_description': 'فطر Podosphaera xanthii (سابقاً Sphaerotheca fuliginea).',
    'favorable_conditions': 'حرارة 20–28°م، ورطوبة جوية عالية مع جفاف أوراق، والزراعة المحمية.',
    'transmission_method': 'ينتقل بالرياح ويبقى على بقايا المحصول والنباتات المصابة.',
    'environmental_factors': 'التهوية الضعيفة والكثافة العالية والظل.',
    'disease_development': 'تنبت الجراثيم دون ماء حر وتكوّن ميسيليوماً سطحياً وتنتج كونيديات خلال 3–7 أيام.',
    'general_notes': 'أصناف مقاومة، وتهوية جيدة، ورش الكبريت أو مستحضرات الستروبيلورين والتريازول بالتناوب.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd8',
    'name_ar': 'البياض الزغبي في العنب',
    'name_en': 'Grape Downy Mildew',
    'scientific_name': 'Plasmopara viticola',
    'disease_code': 'FUN-008',
    'description': 'مرض يصيب كروم العنب ويسبب بقعاً زيتية وزغباً أبيض أسفل الأوراق، وقد يدمر العناقيد في المواسم الممطرة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الأغصان الغضة، العناقيد',
    'symptoms_description': 'بقع صفراء زيتية على الأوراق مع زغب أبيض أسفلها، وتجفف الأنسجة المصابة، ويتحول العنقود إلى بني مجعد.',
    'causes_description': 'كائن Plasmopara viticola (شبيه بالفطر) يشتي على الأوراق المتساقطة.',
    'favorable_conditions': 'حرارة 20–25°م وأمطار أو ندى وليل رطب.',
    'transmission_method': 'الأبواغ تنتقل بالمطر والرياح من الأوراق المتساقطة.',
    'environmental_factors': 'الرطوبة العالية وضعف التهوية وكثافة المجموع الخضري.',
    'disease_development': 'تنتج الأبواغ المتحركة عند وجود ماء حر وتصيب الثغور، وتظهر الأعراض بعد 5–10 أيام.',
    'general_notes': 'رش وقائي بالنحاس (بوردو) أو مبيدات جهازية مثل الفوسيتيل-ألومنيوم، وتقليم لتحسين التهوية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd9',
    'name_ar': 'البياض الدقيقي في العنب',
    'name_en': 'Grape Powdery Mildew',
    'scientific_name': 'Erysiphe necator',
    'disease_code': 'FUN-009',
    'description': 'مرض شائع في الكروم يظهر كغبار رمادي أبيض على الأوراق والعناقيد ويقلل الجودة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، العناقيد، الأغصان الغضة',
    'symptoms_description': 'طبقة مسحوقية بيضاء رمادية، وتشقق الحبات وتقزمها، وظهور ندبات شبكية على القشرة.',
    'causes_description': 'فطر Erysiphe necator (سابقاً Uncinula necator).',
    'favorable_conditions': 'حرارة 20–27°م مع رطوبة معتدلة وظل وتكاثف نباتي.',
    'transmission_method': 'ينتقل بالرياح ويشتي على البراعم والجراثيم الكيسية.',
    'environmental_factors': 'الظروف المعتدلة الجافة الدافئة تناسبه أكثر من الأمطار.',
    'disease_development': 'يخترق الخلايا السطحية ويتغذى بممصات، ويكمل دورته في 5–7 أيام.',
    'general_notes': 'رش الكبريت أو الستروبيلورين، وتقليم لفتح المجموع الخضري، وأصناف أقل حساسية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd10',
    'name_ar': 'العفن الرمادي',
    'name_en': 'Gray Mold',
    'scientific_name': 'Botrytis cinerea',
    'disease_code': 'FUN-010',
    'description': 'مرض فطري واسع العوائل يصيب الفراولة والعنب والطماطم والخيار والباذنجان وغيرها، ويسبب تعفناً رمادياً للثمار.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الثمار، الأزهار، الأوراق، السيقان',
    'symptoms_description': 'تعفن طري مائي مغطى بغبار رمادي من الجراثيم على الثمار والأزهار، وبقع بنية على الأوراق والسيقان.',
    'causes_description': 'فطر Botrytis cinerea ينشط على الأنسجة الميتة والجريحة.',
    'favorable_conditions': 'حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
    'transmission_method': 'الجراثيم الكونيدية بالهواء والماء، وتبقى في بقايا النباتات والأجسام الحجرية (سكليروتيا).',
    'environmental_factors': 'الرطوبة العالية والزراعة المحمية وجروح الأنسجة.',
    'disease_development': 'تنبت الجراثيم على أنسجة رطبة وتخترقها، وتتكاثر وتنتج كونيديات جديدة بسرعة.',
    'general_notes': 'تهوية جيدة، وإزالة الثمار المصابة، ومبيدات فطرية متعددة المواقع، وتجنب جرح الثمار.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd11',
    'name_ar': 'الذبول الفيوزاريومي',
    'name_en': 'Fusarium Wilt',
    'scientific_name': 'Fusarium oxysporum',
    'disease_code': 'FUN-011',
    'description': 'مرض فطري يسبب الذبول في الطماطم والبطيخ والموز والعدس والحمص وغيرها، ويقيم في التربة سنوات طويلة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذور، الأوعية الناقلة، الساق، الأوراق',
    'symptoms_description': 'اصفرار الأوراق السفلى وذبول من جانب واحد من النبات، وتلون بني للأوعية عند قطع الساق، وموت النبات.',
    'causes_description': 'فطر Fusarium oxysporum بسلالات متخصصة لكل عائل (formae speciales).',
    'favorable_conditions': 'حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
    'transmission_method': 'ينتقل بالتربة والماء والتقاوي المصابة والأدوات.',
    'environmental_factors': 'الحرارة المرتفعة وقلة التهوية والإجهاد المائي.',
    'disease_development': 'يخترق الجذور ويستعمر الأوعية ويسدها فيمنع نقل الماء، ثم تذبل النباتات خلال أسابيع.',
    'general_notes': 'تُزرع أصناف أو أصول مقاومة، ويُعقّم التربة (تشميس)، ودورة زراعية طويلة، وتجنب التسميد النيتروجيني الأمونيومي الزائد.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd12',
    'name_ar': 'الذبول الفيرتسيليومي',
    'name_en': 'Verticillium Wilt',
    'scientific_name': 'Verticillium dahliae',
    'disease_code': 'FUN-012',
    'description': 'مرض فطري ينتقل في التربة ويصيب الزيتون والباذنجان والبطاطس والطماطم والقطن والمشمش وغيرها.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذور، الأوعية الناقلة، الأغصان',
    'symptoms_description': 'ذبول الأوراق من جانب واحد وجفاف الأفرع، وتلون بني في الأوعية عند القطع، وموت الأفرع تدريجياً.',
    'causes_description': 'فطر Verticillium dahliae يكوّن أجساماً حجرية دقيقة (ميكروسكليروتيا) تبقى في التربة سنوات.',
    'favorable_conditions': 'حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
    'transmission_method': 'ينتقل بالتربة وبالتقاوي وبالشتلات المصابة وأدوات الزراعة.',
    'environmental_factors': 'الري الزائد وارتفاع ملوحة التربة والمحاصيل الحساسة المتتابعة.',
    'disease_development': 'يخترق الجذور ويصل للأوعية ويتكاثر فيها فيسد حركة الماء وتظهر الأعراض في الطقس الحار.',
    'general_notes': 'أصول مقاومة، وتشميس التربة، وتجنب الزراعة بعد محاصيل عائلة، وتقليل الري الزائد.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd13',
    'name_ar': 'سقوط البادرات',
    'name_en': 'Damping-off',
    'scientific_name': 'Pythium spp. / Rhizoctonia solani',
    'disease_code': 'FUN-013',
    'description': 'مرض يصيب البذور والبادرات الحديثة في المشاتل والحقول فيسبب موتها قبل أو بعد الإنبات.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'البذور، الجذور، قاعدة الساق',
    'symptoms_description': 'فشل إنبات البذور أو ضمور ساق البادرة عند مستوى التربة، وتلون بني ناعم وانهيارها.',
    'causes_description': 'فطريات التربة Pythium وRhizoctonia وFusarium.',
    'favorable_conditions': 'تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
    'transmission_method': 'تنتقل بالتربة والماء والبذور وأدوات المشتل.',
    'environmental_factors': 'الرطوبة الزائدة والتربة الثقيلة والحرارة المنخفضة.',
    'disease_development': 'تهاجم الجذور والساق الغضة في المرحلة الأولى بعد الإنبات وتنتشر بسرعة في الصواني.',
    'general_notes': 'تعقيم التربة والصواني، وبذور معاملة بمبيد فطري، وتجنب الري الزائد، وأوساط جيدة الصرف.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd14',
    'name_ar': 'جرب التفاح',
    'name_en': 'Apple Scab',
    'scientific_name': 'Venturia inaequalis',
    'disease_code': 'FUN-014',
    'description': 'أهم مرض فطري للتفاح في المناطق الرطبة المعتدلة، ويشوه الثمار والأوراق ويقلل قيمتها التسويقية.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الثمار، الأغصان الصغيرة',
    'symptoms_description': 'بقع زيتية زيتونية على الأوراق تتحول إلى سوداء مخملية، وتشقق وتفلين على الثمار، وتشوه وسقوط مبكر.',
    'causes_description': 'فطر Venturia inaequalis يشتي في الأوراق المتساقطة.',
    'favorable_conditions': 'حرارة 10–25°م، وبلل الأوراق 9–10 ساعات فأكثر في الربيع.',
    'transmission_method': 'الأبواغ الكيسية تقذف من الأوراق المتساقطة في الربيع وتنتقل بالرياح والمطر.',
    'environmental_factors': 'ربيع رطب وبارد وأمطار متكررة وكثافة التاج.',
    'disease_development': 'تبدأ العدوى الأولية من أبواغ الأوراق القديمة وتتبعها عدوى ثانوية بالكونيديات.',
    'general_notes': 'إزالة الأوراق المتساقطة، وتقليم التهوية، وأصناف مقاومة، ورش وقائي بمبيدات فطرية في الربيع.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd15',
    'name_ar': 'عين الطاووس في الزيتون',
    'name_en': 'Olive Leaf Spot (Peacock Spot)',
    'scientific_name': 'Fusicladium oleagineum',
    'disease_code': 'FUN-015',
    'description': 'مرض فطري شائع في الزيتون يسبب تبقعاً دائرياً على الأوراق وتساقطها، ويقلل الإنتاج.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، الثمار، الأعناق',
    'symptoms_description': 'بقع دائرية داكنة محاطة بهالة صفراء (شكل عين الطاووس) على السطح العلوي للأوراق، وسقوط الأوراق المصابة.',
    'causes_description': 'فطر Fusicladium oleagineum (سابقاً Spilocaea oleagina).',
    'favorable_conditions': 'حرارة 15–20°م ورطوبة عالية وأمطار الخريف والربيع.',
    'transmission_method': 'ينتقل بالمطر والرياح ويبقى على الأوراق المصابة.',
    'environmental_factors': 'الظل الكثيف وسوء التهوية والأصناف الحساسة.',
    'disease_development': 'تظهر الأعراض بعد 2–3 أسابيع من العدوى، ويتفاقم الضرر في الخريف والربيع.',
    'general_notes': 'رش وقائي بمركبات النحاس بعد الحصاد وقبل الأمطار، وتقليم لتهوية الشجرة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd16',
    'name_ar': 'لفحة الأسكوكيتا في الحمص',
    'name_en': 'Ascochyta Blight of Chickpea',
    'scientific_name': 'Ascochyta rabiei',
    'disease_code': 'FUN-016',
    'description': 'مرض فطري خطير يصيب الحمص ويسبب خسائر شديدة في الأجواء الباردة الرطبة.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، السيقان، القرون، البذور',
    'symptoms_description': 'بقع بنية دائرية على الأوراق والقرون بحلقات متحدة المركز، وبقع مستطيلة على الساق قد تقطعها، وتشوه البذور وانكماشها.',
    'causes_description': 'فطر Ascochyta rabiei (الطور الكامل Didymella rabiei).',
    'favorable_conditions': 'حرارة 15–25°م ورطوبة عالية وأمطار.',
    'transmission_method': 'البذور المصابة وبقايا المحصول والرياح والمطر.',
    'environmental_factors': 'طقس بارد رطب وكثافة النباتات.',
    'disease_development': 'ينتشر بالرذاذ المطري، ويقتل النباتات خلال أسابيع في الإصابات الشديدة.',
    'general_notes': 'بذور سليمة ومعاملة بمبيد، وأصناف مقاومة، ودورة زراعية 3–4 سنوات، ورش وقائي.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd17',
    'name_ar': 'لفحة الأرز (البلاست)',
    'name_en': 'Rice Blast',
    'scientific_name': 'Magnaporthe oryzae',
    'disease_code': 'FUN-017',
    'description': 'أخطر أمراض الأرز في العالم وأكثرها انتشاراً، يسبب خسائر تتراوح بين 10 و30% وأكثر.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، العقد، العنق السنبلي، السنابل',
    'symptoms_description': 'بقع معينة رمادية مركزها بنية محاطة بحافة داكنة على الأوراق، وتعفن عنق السنبلة (عنق السنبلة الأسود) فتسقط السنابل وتخلو من الحبوب.',
    'causes_description': 'فطر Magnaporthe oryzae (الطور اللاجنسي Pyricularia oryzae).',
    'favorable_conditions': 'حرارة 24–28°م ورطوبة أكثر من 90% وندى طويل وتسميد نيتروجيني عالٍ.',
    'transmission_method': 'الهواء والجراثيم الكونيدية والبذور وبقايا القش.',
    'environmental_factors': 'الري المتقطع والتربة الجافة نسبياً والنيتروجين الزائد.',
    'disease_development': 'تنبت الجراثيم على الأوراق وتكوّن بقعاً خلال 4–7 أيام وتنتج جراثيم جديدة.',
    'general_notes': 'أصناف مقاومة، وتسميد متوازن، وتجنب الشتل المتأخر، ومبيدات التريسايكلازول أو الأزوكسيستروبين.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd18',
    'name_ar': 'التفحم السائب في القمح',
    'name_en': 'Loose Smut of Wheat',
    'scientific_name': 'Ustilago tritici',
    'disease_code': 'FUN-018',
    'description': 'مرض فطري يصيب السنابل فيحوّلها إلى كتلة سوداء مسحوقية، وينتقل عبر البذور.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'السنابل',
    'symptoms_description': 'تتحول السنابل المصابة إلى مسحوق أسود من الجراثيم تتناثر بالرياح فتبقى سفا السنبلة فقط.',
    'causes_description': 'فطر Ustilago tritici يعيش داخل جنين الحبة (إصابة داخلية).',
    'favorable_conditions': 'حرارة 16–22°م ورطوبة عالية في وقت الإزهار.',
    'transmission_method': 'بالبذور المصابة داخلياً، والرياح التي تنقل الجراثيم أثناء الإزهار.',
    'environmental_factors': 'طقس رطب بارد أثناء الإزهار.',
    'disease_development': 'تدخل الجراثيم أثناء الإزهار وتبقى كامنة في الجنين، وتنبت مع البذرة في الموسم التالي.',
    'general_notes': 'معاملة البذور بمبيدات جهازية (كاربوكسين أو تريازول)، أو المعاملة بالماء الساخن، واستخدام بذور سليمة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd19',
    'name_ar': 'العفن الأبيض في البصل والثوم',
    'name_en': 'Allium White Rot',
    'scientific_name': 'Stromatinia cepivora (Sclerotium cepivorum)',
    'disease_code': 'FUN-019',
    'description': 'مرض فطري تربة يصيب جذور وأبصال البصل والثوم، ويبقى في التربة عشرات السنين.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور، الأبصال، قاعدة الساق',
    'symptoms_description': 'اصفرار وذبول الأوراق المسنة، وتعفن الجذور، وظهور ميسيليوم أبيض قطني على قاعدة البصلة مع أجسام حجرية سوداء صغيرة.',
    'causes_description': 'فطر Stromatinia cepivora يكوّن أجساماً حجرية (سكليروتيا) صغيرة.',
    'favorable_conditions': 'حرارة التربة 10–20°م ورطوبة معتدلة.',
    'transmission_method': 'التربة الملوثة والأدوات والشتلات والمياه الجارية.',
    'environmental_factors': 'الطقس البارد المعتدل والتربة الرطبة.',
    'disease_development': 'تنبت السكليروتيا قرب جذور الألليوم بتأثير إفرازاتها فتصيب الجذور وتعفن البصلة.',
    'general_notes': 'تجنب الأراضي الملوثة، ودورة زراعية 8–10 سنوات، وتشميس التربة، وحرق النباتات المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd20',
    'name_ar': 'تجعد أوراق الخوخ',
    'name_en': 'Peach Leaf Curl',
    'scientific_name': 'Taphrina deformans',
    'disease_code': 'FUN-020',
    'description': 'مرض فطري ربيعي يصيب الخوخ واللوز والنكتارين فيشوه الأوراق ويضعف الأشجار.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، البراعم، الثمار الصغيرة',
    'symptoms_description': 'انتفاخ وتجعد الأوراق وتلونها بالأحمر ثم الأصفر، وتغطيتها بطبقة رمادية مسحوقية، وسقوطها المبكر.',
    'causes_description': 'فطر Taphrina deformans يشتي على البراعم وأغصان الأشجار.',
    'favorable_conditions': 'ربيع بارد رطب (حرارة 10–16°م) أثناء تفتح البراعم.',
    'transmission_method': 'ينتقل بالمطر والرياح من البراعم المصابة.',
    'environmental_factors': 'الأمطار في بداية الربيع والرطوبة المرتفعة.',
    'disease_development': 'تصيب الجراثيم البراعم المتفتحة، وتظهر التجعدات خلال أسبوعين.',
    'general_notes': 'رش النحاس أو الجيرة بعد تساقط الأوراق وقبل تفتح البراعم، وإزالة الأوراق المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd21',
    'name_ar': 'أنثراكنوز المانجو',
    'name_en': 'Mango Anthracnose',
    'scientific_name': 'Colletotrichum gloeosporioides',
    'disease_code': 'FUN-021',
    'description': 'المرض الرئيسي للمانجو في المناطق الرطبة، يصيب الأزهار والثمار ويقلل التسويق.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأزهار، الثمار، الأوراق الغضة، الأغصان',
    'symptoms_description': 'بقع سوداء على الأزهار والعناقيد تؤدي لسقوطها، وبقع بنية غائرة على الثمار تتسع وتتعفن أثناء التخزين.',
    'causes_description': 'فطر Colletotrichum gloeosporioides ومجموعته.',
    'favorable_conditions': 'حرارة 25–30°م ورطوبة عالية وأمطار أثناء الإزهار.',
    'transmission_method': 'المطر والرياح والحشرات، ويبقى على الأغصان الميتة.',
    'environmental_factors': 'الأمطار والندى وعدم جمع بقايا الثمار.',
    'disease_development': 'تبقى العدوى كامنة في الثمار الخضراء وتظهر أثناء النضج والتخزين.',
    'general_notes': 'رش بمبيدات النحاس أو الأزوكسيستروبين أثناء الإزهار، وغمر الثمار بالماء الساخن بعد الحصاد.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd22',
    'name_ar': 'اللفحة النارية',
    'name_en': 'Fire Blight',
    'scientific_name': 'Erwinia amylovora',
    'disease_code': 'BAC-001',
    'description': 'مرض بكتيري خطير يصيب الكمثرى والتفاح والسفرجل والزعرور، وتبدو الأجزاء المصابة كأنها محروقة بالنار.',
    'disease_category': 'بكتيري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع',
    'symptoms_description': 'ذبول وتحول لون الأزهار والأغصان إلى بني أسود، وانحناء الأطراف على شكل عصا الراعي، وخروج إفراز لزج بني، وظهور تقرحات على الجذع.',
    'causes_description': 'بكتيريا Erwinia amylovora تنتقل من التقرحات (الكانكر) المتشتية.',
    'favorable_conditions': 'حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
    'transmission_method': 'النحل والحشرات والمطر والرياح وأدوات التقليم.',
    'environmental_factors': 'الطقس الدافئ الرطب في الربيع، والتسميد النيتروجيني المفرط الذي ينشط النمو الغض.',
    'disease_development': 'تدخل عبر الأزهار والجروح ثم تتحرك داخل الأغصان وتقتل النسيج خلال أسابيع.',
    'general_notes': 'تقليم الأفرع المصابة بـ 30–40 سم تحت حدود الإصابة وتعقيم الأدوات، ورش النحاس أو المضادات الحيوية المسموحة قانونياً أثناء الإزهار، وأصناف أقل حساسية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd23',
    'name_ar': 'تقرح الحمضيات',
    'name_en': 'Citrus Canker',
    'scientific_name': 'Xanthomonas citri subsp. citri',
    'disease_code': 'BAC-002',
    'description': 'مرض بكتيري يسبب بقعاً فلينية على الأوراق والثمار، ويؤدي إلى سقوط الثمار وتدني جودتها.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الثمار، الأغصان',
    'symptoms_description': 'بقع بنية مرتفعة بحافة صفراء مائية على الأوراق والثمار والأغصان، وتشقق الجلد، وسقوط مبكر للثمار.',
    'causes_description': 'بكتيريا Xanthomonas citri subsp. citri تدخل عبر الثغور والجروح.',
    'favorable_conditions': 'حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
    'transmission_method': 'المطر المصحوب بالرياح والأدوات والشتلات المصابة والحشرات.',
    'environmental_factors': 'طقس دافئ رطب وعواصف.',
    'disease_development': 'تدخل الجروح وتتكاثر في الأنسجة الغضة خلال 7–10 أيام وتزداد مع الأوراق الصغيرة.',
    'general_notes': 'شتلات خالية من المرض، رش النحاس، مصدات رياح، مكافحة حفار الأوراق، وإزالة الأشجار الشديدة الإصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd24',
    'name_ar': 'التدرن التاجي',
    'name_en': 'Crown Gall',
    'scientific_name': 'Agrobacterium tumefaciens',
    'disease_code': 'BAC-003',
    'description': 'مرض بكتيري ينتج أورام تدرنية على الجذور وعنق الجذع في أنواع كثيرة من الأشجار المثمرة والعنب والورد.',
    'disease_category': 'بكتيري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'عنق الجذر، الجذور، الجذع',
    'symptoms_description': 'أورام كروية خشنة تتكون عند عنق الجذر أو الجذور، وتضعف نمو النبات وقد تؤدي لموته.',
    'causes_description': 'بكتيريا Agrobacterium tumefaciens تنقل جزءاً من الـ DNA (T-DNA) إلى خلايا النبات.',
    'favorable_conditions': 'تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
    'transmission_method': 'التربة والشتلات المصابة وأدوات التقليم والمياه.',
    'environmental_factors': 'التربة القلوية والرطبة وضعف الصرف.',
    'disease_development': 'تدخل عبر الجروح وتحث الخلايا على التضاعف المفرط وتكوين الورم خلال أسابيع.',
    'general_notes': 'استخدام شتلات سليمة، وتجنب جروح الجذور، ومعاملة الجذور بالبكتيريا المضادة (Agrobacterium radiobacter K84)، وحرق النباتات المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd25',
    'name_ar': 'العفن الطري البكتيري',
    'name_en': 'Bacterial Soft Rot',
    'scientific_name': 'Pectobacterium carotovorum',
    'disease_code': 'BAC-004',
    'description': 'مرض بكتيري يسبب تعفناً مائياً كريه الرائحة للدرنات والجذور والثمار في البطاطس والبصل والخضروات.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الدرنات، الأبصال، الثمار، السيقان',
    'symptoms_description': 'تعفن طري مائي مع رائحة كريهة وتحول اللون إلى بني، وانهيار الأنسجة.',
    'causes_description': 'بكتيريا Pectobacterium carotovorum تنتج إنزيمات تحلل جدر الخلايا.',
    'favorable_conditions': 'حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
    'transmission_method': 'التربة والماء والحشرات وأدوات الحصاد والعبوات.',
    'environmental_factors': 'الرطوبة العالية ونقص الأكسجين وعدم تجفيف الدرنات قبل التخزين.',
    'disease_development': 'تغزو الأنسجة الجريحة وتتكاثر وتفرز إنزيمات بكتينية فتتعفن بسرعة خلال أيام.',
    'general_notes': 'تقليل الجروح، وتجفيف الدرنات والأبصال قبل التخزين، وتهوية جيدة، وتجنب الري الغزير قبل الحصاد.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd26',
    'name_ar': 'التبقع البكتيري في الطماطم والفلفل',
    'name_en': 'Bacterial Spot of Tomato and Pepper',
    'scientific_name': 'Xanthomonas euvesicatoria',
    'disease_code': 'BAC-005',
    'description': 'مرض بكتيري يصيب الطماطم والفلفل ويسبب بقعاً صغيرة على الأوراق والثمار.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، السيقان، الثمار',
    'symptoms_description': 'بقع صغيرة مائية سرعان ما تتحول إلى بنية سوداء بحافة صفراء، وبقع قشرية بارزة على الثمار.',
    'causes_description': 'بكتيريا Xanthomonas euvesicatoria (وأنواع قريبة).',
    'favorable_conditions': 'حرارة 24–30°م ورطوبة عالية وأمطار ورذاذ.',
    'transmission_method': 'البذور والشتلات المصابة والمطر والأدوات.',
    'environmental_factors': 'الطقس الدافئ الرطب والري بالرش.',
    'disease_development': 'تبدأ العدوى على الأوراق عبر الثغور وتتفاقم في الجو المطير.',
    'general_notes': 'بذور وشتلات سليمة، ودورة زراعية، ورش النحاس بالتناوب مع مبيدات أخرى، وتجنب الري الرشاش.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd27',
    'name_ar': 'الذبول البكتيري',
    'name_en': 'Bacterial Wilt',
    'scientific_name': 'Ralstonia solanacearum',
    'disease_code': 'BAC-006',
    'description': 'من أخطر أمراض الباذنجانيات (الطماطم والبطاطس والباذنجان والفلفل) في المناطق الدافئة، ويسبب موتاً سريعاً للنبات.',
    'disease_category': 'بكتيري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور، الأوعية الناقلة، الساق، الدرنات',
    'symptoms_description': 'ذبول مفاجئ لنباتات خضراء دون اصفرار، وخروج إفراز بكتيري لزج أبيض من الساق المقطوعة عند غمسها في الماء، وتلون بني للأوعية.',
    'causes_description': 'بكتيريا Ralstonia solanacearum تعيش في التربة والماء لفترات طويلة.',
    'favorable_conditions': 'حرارة 28–35°م وتربة رطبة وإصابات الجذور بالنيماتودا.',
    'transmission_method': 'التربة الملوثة والماء والتقاوي والأدوات.',
    'environmental_factors': 'الحرارة المرتفعة وغدق التربة ودرجات pH الحمضية.',
    'disease_development': 'تدخل الجذور وتسد الأوعية وتسبب ذبولاً سريعاً خلال أيام.',
    'general_notes': 'دورة زراعية مع محاصيل غير عوائل، وأصول مقاومة، وتجنب الغمر، وتعقيم الأدوات وإتلاف النباتات المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd28',
    'name_ar': 'فيروس تجعد واصفرار أوراق الطماطم',
    'name_en': 'Tomato Yellow Leaf Curl Virus (TYLCV)',
    'scientific_name': 'Begomovirus (TYLCV)',
    'disease_code': 'VIR-001',
    'description': 'أحد أخطر الفيروسات على الطماطم في المناطق الحارة، ينتقل بالذبابة البيضاء ويسبب فقدان المحصول.',
    'disease_category': 'فيروسي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، الأزهار، النمو القمي',
    'symptoms_description': 'تجعد الأوراق إلى الأعلى واصفرار الحواف وتقزم النباتات وسقوط الأزهار وانخفاض عقد الثمار بشكل كبير.',
    'causes_description': 'فيروس من جنس Begomovirus (عائلة Geminiviridae) ينتقل بالذبابة البيضاء Bemisia tabaci.',
    'favorable_conditions': 'حرارة مرتفعة وتزايد أعداد الذبابة البيضاء وبقاء عوائل بديلة.',
    'transmission_method': 'الذبابة البيضاء بالانتقال المثابر، ولا ينتقل بالبذور أو الملامسة عادة.',
    'environmental_factors': 'الصيف الحار وغياب الشباك الواقية.',
    'disease_development': 'يتكاثر في النبات بعد انتقاله بالذباب، وتظهر الأعراض بعد 2–4 أسابيع، وكلما كانت الإصابة مبكرة زادت الخسارة.',
    'general_notes': 'أصناف مقاومة، وشباك مانعة للحشرات، ومكافحة الذبابة البيضاء، وإزالة النباتات المصابة وبقايا المحصول.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd29',
    'name_ar': 'فيروس موزاييك الخيار',
    'name_en': 'Cucumber Mosaic Virus (CMV)',
    'scientific_name': 'Cucumovirus (CMV)',
    'disease_code': 'VIR-002',
    'description': 'فيروس واسع العوائل يصيب الخيار والفلفل والطماطم والموز وغيرها، وينتقل بالمن.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الثمار، النمو القمي',
    'symptoms_description': 'تبرقش الأوراق بين الأخضر الفاتح والداكن، وتجعدها وتشوهها، وتقزم النباتات وتشوه الثمار وتبقعها.',
    'causes_description': 'فيروس CMV ينتقل بالمن بالطريقة غير المثابرة وبالبذور في بعض العوائل.',
    'favorable_conditions': 'وجود أعداد كبيرة من المن وحشائش عائلة.',
    'transmission_method': 'المن (أكثر من 80 نوعاً)، والبذور، والأدوات الميكانيكية قليلاً.',
    'environmental_factors': 'الربيع والخريف مع كثافة المن.',
    'disease_development': 'ينتقل بسرعة خلال دقائق من وخز المن، وتظهر الأعراض بعد 1–2 أسبوع.',
    'general_notes': 'إزالة الحشائش، ومكافحة المن، وشباك واقية، وأصناف مقاومة، وبذور خالية من الفيروس.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd30',
    'name_ar': 'فيروس التقزم الأصفر للشعير',
    'name_en': 'Barley Yellow Dwarf Virus (BYDV)',
    'scientific_name': 'Luteovirus (BYDV)',
    'disease_code': 'VIR-003',
    'description': 'فيروس ينتقل بالمن ويصيب الشعير والقمح والذرة والشوفان، ويسبب اصفراراً وتقزماً وفقداً في المحصول.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الساق، السنابل',
    'symptoms_description': 'اصفرار أو احمرار في الأوراق العلوية وتقزم النبات وتقليل التفريع وصغر السنابل.',
    'causes_description': 'فيروس BYDV أو CYDV ينتقل بالمن بشكل مثابر.',
    'favorable_conditions': 'هجرة المن في الخريف وزراعة مبكرة وأعشاب عائلة.',
    'transmission_method': 'المن بالانتقال المثابر ولا ينتقل بالبذور.',
    'environmental_factors': 'خريف دافئ وطويل يسمح بنشاط المن.',
    'disease_development': 'تظهر الأعراض بعد 2–4 أسابيع وتزداد مع الإصابة المبكرة.',
    'general_notes': 'التأخر في الزراعة، وإزالة النجيليات، والأصناف المتحملة، ومكافحة المن.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd31',
    'name_ar': 'مرض شاركا (جدري البرقوق)',
    'name_en': 'Plum Pox (Sharka)',
    'scientific_name': 'Plum pox virus (PPV)',
    'disease_code': 'VIR-004',
    'description': 'أخطر الأمراض الفيروسية على الخوخ والمشمش والبرقوق، ويقلل جودة الثمار وإنتاجها.',
    'disease_category': 'فيروسي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، الثمار، الأزهار',
    'symptoms_description': 'بقع وحلقات شاحبة على الأوراق، وتشوه وانخفاض في الثمار مع بقع حلقية غائرة ومرارة اللب.',
    'causes_description': 'فيروس Plum pox virus (جنس Potyvirus) ينتقل بالمن وبالتطعيم.',
    'favorable_conditions': 'وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
    'transmission_method': 'المن، وبراعم التطعيم، والعقل، والشتلات المصابة.',
    'environmental_factors': 'الأجواء المعتدلة والحدائق القريبة من الأشجار المصابة.',
    'disease_development': 'يتكاثر في الأنسجة ويظهر بوضوح على الثمار قبل النضج.',
    'general_notes': 'شتلات معتمدة خالية من الفيروس، وإزالة الأشجار المصابة، وأصناف أقل حساسية، والحجر الزراعي.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd32',
    'name_ar': 'مرض التدهور السريع في الحمضيات',
    'name_en': 'Citrus Tristeza (Quick Decline)',
    'scientific_name': 'Citrus tristeza virus (CTV)',
    'disease_code': 'VIR-005',
    'description': 'فيروس يصيب الحمضيات المطعمة على النارنج ويسبب تدهوراً سريعاً وموتاً للأشجار.',
    'disease_category': 'فيروسي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوعية الناقلة، الأوراق، الأغصان',
    'symptoms_description': 'اصفرار الأوراق وتساقطها، وتقزم الأشجار وثمار صغيرة، وموت الشجرة خلال شهور، وتنقر الخشب (تنقر) في بعض السلالات.',
    'causes_description': 'فيروس CTV (جنس Closterovirus) ينتقل بمن الحمضيات الأسود Toxoptera citricida وغيره.',
    'favorable_conditions': 'وجود حشرة المن وأصل النارنج الحساس.',
    'transmission_method': 'المن والتطعيم بالبراعم المصابة.',
    'environmental_factors': 'أجواء دافئة والزراعة على أصل حساس.',
    'disease_development': 'يتحرك في اللحاء ويسد الأنسجة، وقد تموت الشجرة في أسابيع إلى سنوات.',
    'general_notes': 'زراعة الحمضيات على أصول متحملة (مثل سيتروميلو)، واستخدام براعم معتمدة، ومكافحة المن.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd33',
    'name_ar': 'تعقد الجذور',
    'name_en': 'Root-knot Nematode Disease',
    'scientific_name': 'Meloidogyne spp.',
    'disease_code': 'NEM-001',
    'description': 'آفة نيماتودية تصيب أكثر من 2000 نوع نباتي مثل الطماطم والخيار والبطاطس والفلفل والعنب والفول.',
    'disease_category': 'نيماتودا',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذور',
    'symptoms_description': 'عقد وانتفاخات على الجذور، وضعف النمو وذبول في الطقس الحار، واصفرار الأوراق وانخفاض المحصول.',
    'causes_description': 'ديدان نيماتودية دقيقة Meloidogyne incognita وM. javanica وغيرها.',
    'favorable_conditions': 'تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
    'transmission_method': 'التربة والماء والشتلات المصابة والأدوات.',
    'environmental_factors': 'الأراضي الخفيفة والزراعة المتتالية لمحاصيل عائلة.',
    'disease_development': 'تصيب الجذور وتكوّن خلايا عملاقة وتتكاثر فيها، وتكمل جيلاً في 4–6 أسابيع.',
    'general_notes': 'دورة مع محاصيل غير عائلة، وتشميس التربة، وأصول مقاومة، ومبيدات نيماتودية أو عوامل حيوية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd34',
    'name_ar': 'عفن طرف الثمرة الزهري',
    'name_en': 'Blossom End Rot',
    'scientific_name': 'نقص الكالسيوم (اضطراب فسيولوجي)',
    'disease_code': 'PHY-001',
    'description': 'اضطراب فسيولوجي شائع في الطماطم والفلفل والبطيخ يسببه نقص الكالسيوم في الثمرة.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الثمار',
    'symptoms_description': 'بقعة بنية سوداء جلدية غائرة عند طرف الثمرة المقابل للعنق، وتزداد وقد يغزوها فطر ثانوي.',
    'causes_description': 'نقص الكالسيوم في أنسجة الثمرة نتيجة اضطراب الري أو الملوحة أو التسميد الأمونيومي الزائد.',
    'favorable_conditions': 'تذبذب الري، وجفاف أو غدق، وحرارة مرتفعة، وملوحة التربة.',
    'transmission_method': 'غير معدٍ؛ لا ينتقل من نبات لآخر.',
    'environmental_factors': 'التذبذب المائي وقوة النمو الخضري.',
    'disease_development': 'يظهر على الثمار الصغيرة ثم يتوسع عند النمو السريع للثمرة.',
    'general_notes': 'ري منتظم، وتسميد متوازن بالكالسيوم، وتجنب النيتروجين الزائد، وتغطية التربة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd35',
    'name_ar': 'الاصفرار الحديدي (الكلوروزس)',
    'name_en': 'Iron Chlorosis',
    'scientific_name': 'نقص الحديد (اضطراب فسيولوجي)',
    'disease_code': 'PHY-002',
    'description': 'اضطراب غذائي شائع في الأراضي الكلسية القلوية يصيب الحمضيات والخوخ والعنب والأفوكادو وغيرها.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق الحديثة',
    'symptoms_description': 'اصفرار الأنسجة بين العروق مع بقاء العروق خضراء في الأوراق الحديثة، وضعف النمو.',
    'causes_description': 'عدم قدرة النبات على امتصاص الحديد في الأراضي الكلسية (pH أكثر من 7.5).',
    'favorable_conditions': 'تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
    'transmission_method': 'غير معدٍ.',
    'environmental_factors': 'التربة القلوية والغدق والبرودة.',
    'disease_development': 'يبدأ بالأوراق الحديثة وقد يمتد إلى القمة ويضعف الإنتاج.',
    'general_notes': 'إضافة الحديد المخلبي (EDDHA)، وتحسين الصرف، وتحمض التربة، وأصول متحملة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd36',
    'name_ar': 'ذبول بنما في الموز',
    'name_en': 'Fusarium Wilt of Banana (Panama Disease)',
    'scientific_name': 'Fusarium oxysporum f. sp. cubense',
    'disease_code': 'FUN-022',
    'description': 'مرض فطري مدمر يصيب الموز، ومن سلالته TR4 التي تهدد صنف كافنديش.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور، الجذع الكاذب، الأوعية',
    'symptoms_description': 'اصفرار الأوراق السفلى وتشقق الجذع الكاذب، وتلون بني للأوعية عند القطع، وموت النبات.',
    'causes_description': 'فطر Fusarium oxysporum f. sp. cubense (سلالتي R1 وTR4).',
    'favorable_conditions': 'تربة حمضية ورطبة، وحرارة 25–30°م.',
    'transmission_method': 'التربة والماء والفسائل المصابة والأدوات والأحذية.',
    'environmental_factors': 'التربة الملوثة والصرف الضعيف.',
    'disease_development': 'يخترق الجذور وينتشر في الأوعية فيسدها ويسبب موت الأنسجة.',
    'general_notes': 'فسائل نسيجية سليمة، وأصناف مقاومة، وتحجير التربة الملوثة، وتعقيم الأدوات وحركة الأشخاص.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd37',
    'name_ar': 'السيجاتوكا السوداء في الموز',
    'name_en': 'Black Sigatoka',
    'scientific_name': 'Pseudocercospora fijiensis',
    'disease_code': 'FUN-023',
    'description': 'أخطر الأمراض الورقية للموز، يسبب موتاً مبكراً للأوراق وتدني جودة العناقيد.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق',
    'symptoms_description': 'خطوط صغيرة بنية تتحول إلى بقع سوداء مستطيلة مع حافة صفراء، ثم تجف الأوراق وتنضج الثمار قبل أوانها.',
    'causes_description': 'فطر Pseudocercospora fijiensis (الطور الكامل Mycosphaerella fijiensis).',
    'favorable_conditions': 'حرارة 25–28°م ورطوبة عالية وأمطار.',
    'transmission_method': 'أبواغ في الهواء والمطر وبقايا الأوراق.',
    'environmental_factors': 'الرطوبة المستمرة والكثافة النباتية.',
    'disease_development': 'تتطور الأعراض خلال 3–4 أسابيع وتنتشر بسرعة في المزارع.',
    'general_notes': 'رش بمبيدات جهازية بالتناوب، وإزالة الأوراق المصابة، وتحسين الصرف، وأصناف متحملة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd38',
    'name_ar': 'صدأ البن',
    'name_en': 'Coffee Leaf Rust',
    'scientific_name': 'Hemileia vastatrix',
    'disease_code': 'FUN-024',
    'description': 'أهم أمراض البن وأكثرها ضرراً، أدى إلى انهيار زراعة البن في سريلانكا في القرن التاسع عشر.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق',
    'symptoms_description': 'بقع صفراء برتقالية على السطح السفلي للأوراق مع مسحوق برتقالي، وسقوط الأوراق مبكراً وضعف الأشجار.',
    'causes_description': 'فطر Hemileia vastatrix إجباري التطفل.',
    'favorable_conditions': 'حرارة 21–25°م ورطوبة عالية وبلل الأوراق.',
    'transmission_method': 'الرياح والمطر ونقل المواد النباتية.',
    'environmental_factors': 'الظلال القليلة والإنتاج الغزير الذي يضعف الشجرة.',
    'disease_development': 'تنبت الجراثيم على الأوراق وتخترقها وتظهر الأعراض بعد 3–4 أسابيع.',
    'general_notes': 'أصناف مقاومة، ورش مبيدات النحاس، وتقليم وتظليل مناسب.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd39',
    'name_ar': 'عفن الجذور الفيتوفثوري',
    'name_en': 'Phytophthora Root Rot',
    'scientific_name': 'Phytophthora cinnamomi',
    'disease_code': 'FUN-025',
    'description': 'مرض يصيب الأفوكادو والحمضيات والعنب وأشجار كثيرة، وينتشر في الأراضي الثقيلة سيئة الصرف.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور، قاعدة الجذع',
    'symptoms_description': 'اصفرار الأوراق وذبولها وتساقطها وموت الأفرع، وجذور بنية نخرة لا تحوي الجذور الدقيقة.',
    'causes_description': 'الكائن Phytophthora cinnamomi (شبيه بالفطر) ينتج جراثيم متحركة في الماء.',
    'favorable_conditions': 'تربة غدقة، وحرارة 20–30°م.',
    'transmission_method': 'التربة والماء والشتلات.',
    'environmental_factors': 'ضعف الصرف والري الزائد والتربة الثقيلة.',
    'disease_development': 'تهاجم الجذور الدقيقة وتفسدها فتقل امتصاص الماء وتذبل الشجرة.',
    'general_notes': 'تحسين الصرف، وأصول مقاومة، وزراعة على مصاطب مرتفعة، ومبيدات الفوسفونات.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd40',
    'name_ar': 'مرض البيوض (ذبول النخيل)',
    'name_en': 'Bayoud Disease of Date Palm',
    'scientific_name': 'Fusarium oxysporum f. sp. albedinis',
    'disease_code': 'FUN-026',
    'description': 'مرض فطري خطير على نخيل التمر في المغرب والجزائر، أباد ملايين النخيل.',
    'disease_category': 'فطري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور، الأوعية، السعف',
    'symptoms_description': 'اصفرار وابيضاض السعف الداخلي ثم الخارجي، وجفاف سعفة بعد أخرى، وموت النخلة خلال أشهر.',
    'causes_description': 'فطر Fusarium oxysporum f. sp. albedinis يعيش في التربة.',
    'favorable_conditions': 'تربة رملية دافئة ورطوبة عالية.',
    'transmission_method': 'التربة والماء والفسائل المصابة والأدوات.',
    'environmental_factors': 'الري الغزير والأراضي المصابة.',
    'disease_development': 'يخترق الجذور وينتشر في الأوعية ويسد الأنسجة.',
    'general_notes': 'حجر زراعي صارم، وأصناف مقاومة، وعدم نقل فسائل من مناطق موبوءة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd41',
    'name_ar': 'الجرب العادي في البطاطس',
    'name_en': 'Common Scab',
    'scientific_name': 'Streptomyces scabies',
    'disease_code': 'BAC-007',
    'description': 'مرض بكتيري يشوّه قشرة درنات البطاطس ويقلل جودتها التسويقية.',
    'disease_category': 'بكتيري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الدرنات',
    'symptoms_description': 'بقع فلينية خشنة بنية على سطح الدرنات، سطحية أو غائرة.',
    'causes_description': 'بكتيريا خيطية Streptomyces scabies تعيش في التربة.',
    'favorable_conditions': 'تربة قلوية جافة (pH أعلى من 5.5) ودرجة 15–25°م.',
    'transmission_method': 'التربة والدرنات المصابة والسماد العضوي غير المتخمر.',
    'environmental_factors': 'التربة القلوية وقلة الرطوبة في مرحلة تكوين الدرنات.',
    'disease_development': 'تخترق الدرنات الفتية عبر العدسات وتتسبب بتبقع قشرة الدرنة.',
    'general_notes': 'تحمض التربة قليلاً، وري منتظم أثناء تكوين الدرنات، ودورة زراعية، وأصناف متحملة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd42',
    'name_ar': 'الرايزوكتونيا في البطاطس (القشرة السوداء)',
    'name_en': 'Black Scurf and Stem Canker',
    'scientific_name': 'Rhizoctonia solani',
    'disease_code': 'FUN-027',
    'description': 'مرض فطري يسبب تقرح السيقان والجذور، وتكوّن أجسام حجرية سوداء على الدرنات.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الدرنات، السيقان، الجذور',
    'symptoms_description': 'تقرحات بنية على الأفرع تحت التربة، وبثور سوداء صلبة على الدرنات (سكليروتيا)، وتأخر الإنبات.',
    'causes_description': 'فطر Rhizoctonia solani يعيش في التربة وبقايا النباتات.',
    'favorable_conditions': 'تربة باردة ورطبة (12–18°م)، وزراعة عميقة، وإنبات بطيء.',
    'transmission_method': 'التربة والدرنات المصابة.',
    'environmental_factors': 'البرودة والرطوبة العالية.',
    'disease_development': 'يصيب البراعم والسيقان الحديثة ثم يكوّن سكليروتيا عند نهاية الموسم.',
    'general_notes': 'درنات سليمة، ومعاملة التقاوي بمبيد، ودورة زراعية، وزراعة سطحية في تربة دافئة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd43',
    'name_ar': 'العفن البني في الفاكهة الحجرية',
    'name_en': 'Brown Rot of Stone Fruits',
    'scientific_name': 'Monilinia fructicola / M. laxa',
    'disease_code': 'FUN-028',
    'description': 'مرض فطري يصيب الخوخ والمشمش والبرقوق والكرز، ويسبب تعفن الأزهار والثمار.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأزهار، الثمار، الأغصان',
    'symptoms_description': 'تعفن بني للأزهار وموتها، وتعفن الثمار مع جراثيم رمادية متحدة المركز، وجفاف الثمار وتحنطها.',
    'causes_description': 'فطر Monilinia fructicola وM. laxa يشتي على الثمار المحنطة.',
    'favorable_conditions': 'حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
    'transmission_method': 'الرياح والمطر والحشرات وجروح الثمار.',
    'environmental_factors': 'الأمطار والتكاثف والجروح.',
    'disease_development': 'تبدأ العدوى في الأزهار ثم تتغلغل في الثمار وتتعفن خلال أيام.',
    'general_notes': 'تقليم لتهوية الشجرة، وجمع الثمار المحنطة، ورش مبيدات فطرية أثناء الإزهار والنضج.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd44',
    'name_ar': 'صدأ الفول',
    'name_en': 'Faba Bean Rust',
    'scientific_name': 'Uromyces viciae-fabae',
    'disease_code': 'FUN-029',
    'description': 'مرض فطري يصيب الفول والبقوليات ويقلل المحصول في المناطق الرطبة.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، السيقان، القرون',
    'symptoms_description': 'بثرات صغيرة بنية محمرة مستديرة على الأوراق والسيقان تتحول لاحقاً إلى سوداء، وجفاف مبكر للأوراق.',
    'causes_description': 'فطر Uromyces viciae-fabae إجباري التطفل.',
    'favorable_conditions': 'حرارة 15–24°م ورطوبة عالية وندى.',
    'transmission_method': 'الرياح وبقايا المحصول.',
    'environmental_factors': 'الندى والضباب والزراعة الكثيفة.',
    'disease_development': 'تظهر البثرات بعد 7–10 أيام وتتكرر الدورات خلال الموسم.',
    'general_notes': 'أصناف مقاومة، وزراعة مبكرة، ورش مبيدات فطرية عند الحاجة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd45',
    'name_ar': 'تبقع الشوكولاتة في الفول',
    'name_en': 'Chocolate Spot of Faba Bean',
    'scientific_name': 'Botrytis fabae',
    'disease_code': 'FUN-030',
    'description': 'مرض فطري يسبب بقعاً بنية على أوراق الفول وقد يتطور إلى لفحة شديدة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، السيقان، الأزهار، القرون',
    'symptoms_description': 'بقع بنية شوكولاتية دائرية على الأوراق، وفي الحالات الشديدة تلفح الأوراق والسيقان وتموت النباتات.',
    'causes_description': 'فطر Botrytis fabae وB. cinerea.',
    'favorable_conditions': 'حرارة 15–20°م ورطوبة عالية وسقوط أمطار.',
    'transmission_method': 'الجراثيم الهوائية والبذور وبقايا المحصول.',
    'environmental_factors': 'الشتاء الدافئ الرطب والتسميد غير المتوازن.',
    'disease_development': 'تنتشر خلال أسابيع إذا بقيت الرطوبة، وقد تدمر الحقل.',
    'general_notes': 'زراعة أصناف مقاومة، ومسافات مناسبة، ورش مبيدات فطرية وقائية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd46',
    'name_ar': 'الهالوك على الفول والعدس',
    'name_en': 'Broomrape',
    'scientific_name': 'Orobanche crenata',
    'disease_code': 'PAR-001',
    'description': 'نبات طفيلي زهري يتطفل على جذور الفول والعدس والحمص والجزر وغيرها، ويضعف المحصول بشدة.',
    'disease_category': 'نبات طفيلي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور',
    'symptoms_description': 'ظهور سيقان زهرية صفراء إلى بنية خالية من الكلوروفيل بجوار النبات العائل، وضعف نمو النبات وذبول وصغر القرون.',
    'causes_description': 'نبات Orobanche crenata ينتج ملايين البذور الدقيقة التي تبقى في التربة لسنوات.',
    'favorable_conditions': 'تربة رطبة وباردة نسبياً، وزراعة متكررة لمحاصيل عائلة.',
    'transmission_method': 'البذور تنتقل بالتربة والآلات والماء والتقاوي الملوثة.',
    'environmental_factors': 'الشتاء المعتدل والتسميد المنخفض.',
    'disease_development': 'تنبت بذور الهالوك عند إفراز مواد من جذور العائل، وتتصل بالجذور وتسحب الماء والغذاء.',
    'general_notes': 'تشميس التربة، وأصناف متحملة، ودورة زراعية مع محاصيل غير عائلة، ورش جلايفوسات بجرعات منخفضة في بعض البقوليات المتحملة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd47',
    'name_ar': 'تبقع أوراق القمح السبتوري',
    'name_en': 'Septoria Tritici Blotch',
    'scientific_name': 'Zymoseptoria tritici',
    'disease_code': 'FUN-031',
    'description': 'من أهم أمراض الأوراق في القمح بالمناطق الرطبة الباردة، ويقلل مساحة الورقة الفعالة ويخفض المحصول.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، أغماد الأوراق',
    'symptoms_description': 'بقع صفراء ثم بنية مستطيلة بين العروق تحوي نقاطاً سوداء صغيرة (بكنيدات)، ثم جفاف الأوراق من الأسفل إلى الأعلى.',
    'causes_description': 'فطر Zymoseptoria tritici (الطور الكامل Mycosphaerella graminicola).',
    'favorable_conditions': 'حرارة 15–25°م وأمطار متكررة وبلل أوراق مطول.',
    'transmission_method': 'رذاذ المطر والأبواغ الهوائية، ويبقى على بقايا القش والقمح المتطوع.',
    'environmental_factors': 'الربيع الرطب والزراعة الكثيفة والزراعة المبكرة.',
    'disease_development': 'فترة كمون طويلة (14–28 يوماً) ثم تظهر البقع وتزداد مع الأمطار.',
    'general_notes': 'أصناف مقاومة، وتدوير المحاصيل، وإدارة القش، ورش مبيدات التريازول والسترووبيلورين بالتناوب.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd48',
    'name_ar': 'عفن الجذور والتاج في الحبوب (القدم السوداء)',
    'name_en': 'Take-all of Cereals',
    'scientific_name': 'Gaeumannomyces tritici',
    'disease_code': 'FUN-032',
    'description': 'مرض فطري تربة يصيب جذور القمح والشعير ويسبب موتاً جزئياً للنباتات وسنابل بيضاء فارغة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذور، قاعدة الساق',
    'symptoms_description': 'تلون الجذور وقاعدة الساق باللون الأسود، وظهور بقع نباتات متقزمة وسنابل بيضاء فارغة الحبوب (white heads).',
    'causes_description': 'فطر Gaeumannomyces tritici (سابقاً G. graminis var. tritici) يعيش على بقايا الجذور.',
    'favorable_conditions': 'تربة رطبة قلوية قليلة الخصوبة وزراعة متتالية للحبوب.',
    'transmission_method': 'التربة وبقايا النباتات والآلات.',
    'environmental_factors': 'الخريف والشتاء الدافئ الرطب ونقص النيتروجين والفوسفور.',
    'disease_development': 'يغزو الجذور بعد الإنبات ويتقدم إلى التاج، وتزداد الأعراض عند الإسبال.',
    'general_notes': 'دورة زراعية مع محاصيل غير نجيلية، وتسميد متوازن، وتجنب القمح المتتالي، ومعاملة البذور.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd49',
    'name_ar': 'التبقع الشبكي في الشعير',
    'name_en': 'Barley Net Blotch',
    'scientific_name': 'Pyrenophora teres',
    'disease_code': 'FUN-033',
    'description': 'مرض فطري شائع على الشعير يسبب تبقعاً شبكياً على الأوراق ويخفض وزن الحبوب.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، أغماد الأوراق',
    'symptoms_description': 'بقع بنية بخطوط متقاطعة شبكية على الأوراق، وبقع بيضاوية بنية محاطة بهالة صفراء في النوع الآخر.',
    'causes_description': 'فطر Pyrenophora teres f. teres (الشبكي) وf. maculata.',
    'favorable_conditions': 'حرارة 15–25°م ورطوبة عالية وأمطار.',
    'transmission_method': 'البذور المصابة وبقايا الشعير والرياح.',
    'environmental_factors': 'الربيع الرطب والزراعة المتتالية للشعير.',
    'disease_development': 'يبدأ على البادرات من البذور أو بقايا القش وينتشر بالأبواغ الهوائية.',
    'general_notes': 'بذور سليمة ومعاملة بمبيد، ودورة زراعية، وأصناف مقاومة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd50',
    'name_ar': 'الأرجوت',
    'name_en': 'Ergot',
    'scientific_name': 'Claviceps purpurea',
    'disease_code': 'FUN-034',
    'description': 'مرض فطري يصيب سنابل الحبوب (الجاودار والقمح والشعير) وتنتج أجسامه الحجرية سموماً قلوانية تضر الإنسان والحيوان.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'السنابل (الأزهار)',
    'symptoms_description': 'ظهور أجسام سوداء بنفسجية طويلة (سكليروتيا) بدل الحبوب في السنبلة وخروج إفراز عسلي لزج في البداية.',
    'causes_description': 'فطر Claviceps purpurea ينتج قلويدات الأرجوت السامة.',
    'favorable_conditions': 'طقس بارد رطب أثناء الإزهار، وإزهار مفتوح.',
    'transmission_method': 'الرياح والحشرات والحبوب الملوثة بالسكليروتيا في البذور.',
    'environmental_factors': 'الأمطار والرطوبة أثناء الإزهار.',
    'disease_development': 'تنبت السكليروتيا في الربيع وتنتج أبواغاً تصيب المبايض المفتوحة، وتفرز ندوة عسلية تجذب الحشرات التي تنقل الجراثيم.',
    'general_notes': 'تنظيف البذور من السكليروتيا، ودورة زراعية، وإزالة النجيليات البرية، وتجنب استخدام الحبوب الملوثة غذاءً.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd51',
    'name_ar': 'لفحة الأوراق الشمالية في الذرة',
    'name_en': 'Northern Corn Leaf Blight',
    'scientific_name': 'Exserohilum turcicum',
    'disease_code': 'FUN-035',
    'description': 'مرض فطري يصيب الذرة الصفراء ويسبب لفحة أوراق وخفض المحصول في الأجواء الرطبة المعتدلة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق',
    'symptoms_description': 'بقع مستطيلة رمادية خضراء بطول 5–15 سم على الأوراق تتحول إلى بنية، وقد تتحد فتجف الورقة.',
    'causes_description': 'فطر Exserohilum turcicum (الطور الكامل Setosphaeria turcica).',
    'favorable_conditions': 'حرارة 18–27°م ورطوبة عالية وندى طويل.',
    'transmission_method': 'الأبواغ الهوائية وبقايا الذرة المصابة.',
    'environmental_factors': 'الأجواء الرطبة المعتدلة والزراعة الكثيفة.',
    'disease_development': 'تبدأ الأعراض على الأوراق السفلى وتتقدم إلى العلوية، وتزداد بعد الإزهار.',
    'general_notes': 'أصناف مقاومة، وحرث بقايا الذرة، وتناوب المحاصيل، ورش مبيدات عند الحاجة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd52',
    'name_ar': 'تفحم الذرة الشائع',
    'name_en': 'Common Smut of Maize',
    'scientific_name': 'Ustilago maydis',
    'disease_code': 'FUN-036',
    'description': 'مرض فطري يكوّن أورام منتفخة رمادية على الذرة، ويُعتبر في المكسيك طعاماً (هويتلاكوتشي).',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الكيزان، الحرير، الأوراق، الشيابة (النورة الذكرية)',
    'symptoms_description': 'أورام منتفخة رمادية فضية تتحول إلى سوداء ومسحوقية تحتوي على جراثيم، وتشوه الكيزان.',
    'causes_description': 'فطر Ustilago maydis يصيب الأنسجة النامية.',
    'favorable_conditions': 'حرارة 26–34°م وتربة غنية بالنيتروجين وإجهاد مائي.',
    'transmission_method': 'الجراثيم في التربة والرياح والجروح الميكانيكية.',
    'environmental_factors': 'الطقس الحار الجاف يعقب الأمطار والأضرار الجسدية.',
    'disease_development': 'تدخل عبر الجروح والأنسجة الحديثة وتكوّن الأورام خلال 1–2 أسبوع.',
    'general_notes': 'أصناف مقاومة، وتجنب الجروح والتسميد النيتروجيني الزائد، وإزالة الأورام قبل نضجها.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd53',
    'name_ar': 'العفن الأبيض (سكليروتينيا)',
    'name_en': 'White Mold (Sclerotinia)',
    'scientific_name': 'Sclerotinia sclerotiorum',
    'disease_code': 'FUN-037',
    'description': 'مرض فطري واسع العوائل يصيب الفول والخيار والطماطم والباذنجان والبطاطس وغيرها، ويكوّن أجساماً حجرية صلبة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'السيقان، الثمار، الأزهار، القرون',
    'symptoms_description': 'تعفن مائي ينتشر عليه ميسيليوم أبيض قطني، وتكوين سكليروتيا سوداء داخل أو على الساق، وانهيار الأنسجة.',
    'causes_description': 'فطر Sclerotinia sclerotiorum تبقى سكليروتياه في التربة سنوات.',
    'favorable_conditions': 'حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
    'transmission_method': 'أبواغ كيسية تُقذف من أجسام ثمرية صغيرة، والتربة والبذور.',
    'environmental_factors': 'الرطوبة العالية والتهوية الضعيفة والزراعة الكثيفة.',
    'disease_development': 'تنبت السكليروتيا وتنتج أبواغاً تصيب الأزهار والأنسجة الميتة وتنتشر للساق.',
    'general_notes': 'دورة زراعية مع حبوب، وتهوية جيدة، وتقليل الكثافة، وإزالة النباتات المصابة، ومبيدات مثل البوسكاليد.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd54',
    'name_ar': 'اللفحة الغمدية في الأرز',
    'name_en': 'Rice Sheath Blight',
    'scientific_name': 'Rhizoctonia solani',
    'disease_code': 'FUN-038',
    'description': 'مرض فطري مهم في الأرز يسبب بقعاً على الأغماد والأوراق ويخفض المحصول بشدة في الكثافات العالية.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'أغماد الأوراق، الأوراق، الساق',
    'symptoms_description': 'بقع بيضاوية رمادية بخضراء بحواف بنية على الأغماد قرب مستوى الماء، وتنتشر إلى الأعلى مسببة جفاف الأوراق ورقاد النباتات.',
    'causes_description': 'فطر Rhizoctonia solani AG1-IA يكوّن سكليروتيا تطفو على الماء.',
    'favorable_conditions': 'حرارة 28–32°م ورطوبة عالية وكثافة شتل وتسميد نيتروجيني عالٍ.',
    'transmission_method': 'سكليروتيا تطفو على ماء الحقل وبقايا القش.',
    'environmental_factors': 'الري المستمر والتسميد النيتروجيني الزائد.',
    'disease_development': 'تنبت السكليروتيا وتلتصق بالأغماد وتنمو الخيوط إلى الأعلى مع نمو النبات.',
    'general_notes': 'أصناف متحملة، وتخفيف الكثافة، وتجفيف الحقل مؤقتاً، وتجنب الزيادة في النيتروجين، ومبيدات الفالدامايسين أو التريازول.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd55',
    'name_ar': 'التبقع السبتوري في الطماطم',
    'name_en': 'Septoria Leaf Spot of Tomato',
    'scientific_name': 'Septoria lycopersici',
    'disease_code': 'FUN-039',
    'description': 'مرض فطري يسبب بقعاً صغيرة كثيرة على أوراق الطماطم ويؤدي إلى جفافها وسقوطها.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، السيقان، الكؤوس',
    'symptoms_description': 'بقع صغيرة دائرية (2–3 مم) رمادية المركز بحافة داكنة تحوي نقاطاً سوداء، وتصفر الأوراق وتسقط من الأسفل.',
    'causes_description': 'فطر Septoria lycopersici يعيش على بقايا النباتات.',
    'favorable_conditions': 'حرارة 20–25°م ورطوبة عالية وأمطار أو ري رشاش.',
    'transmission_method': 'رذاذ الماء والأدوات والبذور وبقايا المحصول.',
    'environmental_factors': 'الأجواء الرطبة وغياب التهوية.',
    'disease_development': 'تبدأ على الأوراق السفلى بعد الإزهار وتتقدم صعوداً.',
    'general_notes': 'دورة زراعية، وري بالتنقيط، وإزالة الأوراق السفلى، ومبيدات النحاس أو الكلوروثالونيل.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd56',
    'name_ar': 'العفن الورقي في الطماطم',
    'name_en': 'Tomato Leaf Mold',
    'scientific_name': 'Passalora fulva',
    'disease_code': 'FUN-040',
    'description': 'مرض فطري شائع في البيوت المحمية يصيب أوراق الطماطم في الرطوبة العالية.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، أحياناً الأزهار والثمار',
    'symptoms_description': 'بقع صفراء شاحبة على السطح العلوي للأوراق مع زغب زيتوني أخضر ثم بني على السطح السفلي المقابل.',
    'causes_description': 'فطر Passalora fulva (سابقاً Fulvia fulva).',
    'favorable_conditions': 'حرارة 22–25°م ورطوبة فوق 85% وسوء تهوية.',
    'transmission_method': 'أبواغ هوائية والبذور وبقايا النباتات.',
    'environmental_factors': 'البيوت المحمية الكثيفة والرطبة.',
    'disease_development': 'تتطور خلال أسبوعين وتنتج جراثيم تتطاير بسهولة.',
    'general_notes': 'تهوية وتخفيض الرطوبة، وأصناف مقاومة، وإزالة الأوراق المصابة، ومبيدات فطرية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd57',
    'name_ar': 'البياض الدقيقي في الطماطم',
    'name_en': 'Tomato Powdery Mildew',
    'scientific_name': 'Leveillula taurica / Oidium neolycopersici',
    'disease_code': 'FUN-041',
    'description': 'مرض فطري يصيب الطماطم والفلفل والباذنجان ويسبب غباراً أبيض على الأوراق.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، السيقان',
    'symptoms_description': 'بقع صفراء على السطح العلوي مع غبار أبيض أسفله (L. taurica) أو على السطحين (O. neolycopersici)، ثم جفاف الأوراق.',
    'causes_description': 'فطر Leveillula taurica (داخلي) وOidium neolycopersici (سطحي).',
    'favorable_conditions': 'حرارة 20–30°م، ورطوبة جوية معتدلة إلى عالية.',
    'transmission_method': 'الرياح والأبواغ الهوائية.',
    'environmental_factors': 'الدفء مع الرطوبة الجوية والزراعة المحمية.',
    'disease_development': 'يظهر في منتصف الموسم وتزداد الإصابة مع كثافة النباتات.',
    'general_notes': 'مبيدات الكبريت والتريازول، وأصناف مقاومة، وتهوية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd58',
    'name_ar': 'أنثراكنوز الفلفل',
    'name_en': 'Pepper Anthracnose',
    'scientific_name': 'Colletotrichum scovillei / C. capsici',
    'disease_code': 'FUN-042',
    'description': 'مرض فطري يسبب تعفن الثمار وتبقعها، ويقلل الجودة خاصة بعد الحصاد.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الثمار، الأوراق، السيقان',
    'symptoms_description': 'بقع غائرة دائرية بنية على الثمار تتسع وتغطيها نقاط سوداء وإفرازات وردية، ثم تتعفن.',
    'causes_description': 'فطر Colletotrichum scovillei وC. capsici وأنواع أخرى.',
    'favorable_conditions': 'حرارة 20–30°م وأمطار ورطوبة عالية.',
    'transmission_method': 'البذور والرذاذ والثمار المصابة وبقايا النباتات.',
    'environmental_factors': 'الطقس الدافئ الرطب.',
    'disease_development': 'يبقى كامناً في الثمرة الخضراء ثم يظهر عند النضج.',
    'general_notes': 'بذور سليمة، ودورة زراعية، وري بالتنقيط، ومبيدات الأزوكسيستروبين.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd59',
    'name_ar': 'البياض الزغبي في القرعيات',
    'name_en': 'Cucurbit Downy Mildew',
    'scientific_name': 'Pseudoperonospora cubensis',
    'disease_code': 'FUN-043',
    'description': 'مرض يصيب الخيار والشمام والبطيخ والقرع ويسبب بقعاً زاويّة صفراء وجفاف أوراق سريع.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق',
    'symptoms_description': 'بقع صفراء زاويّة محددة بالعروق على السطح العلوي مع زغب رمادي بنفسجي أسفلها، ثم تحول الأوراق إلى بني وجفافها.',
    'causes_description': 'كائن Pseudoperonospora cubensis (شبيه بالفطر).',
    'favorable_conditions': 'حرارة 15–25°م ورطوبة عالية وندى.',
    'transmission_method': 'الرياح والأبواغ الحركية وبقايا القرعيات.',
    'environmental_factors': 'ليالٍ رطبة ونهار دافئ وزراعة محمية سيئة التهوية.',
    'disease_development': 'تنتشر بسرعة وتجفف الأوراق خلال أسبوع.',
    'general_notes': 'أصناف مقاومة، وتهوية، ورش مبيدات فطرية جهازية بالتناوب.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd60',
    'name_ar': 'البياض الزغبي في البصل',
    'name_en': 'Onion Downy Mildew',
    'scientific_name': 'Peronospora destructor',
    'disease_code': 'FUN-044',
    'description': 'مرض يصيب البصل ويسبب موتاً مبكراً للأوراق وصغر الأبصال.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الشماريخ',
    'symptoms_description': 'بقع شاحبة بيضاوية على الأوراق مع زغب رمادي بنفسجي، ثم انحناء الأوراق وجفافها.',
    'causes_description': 'كائن Peronospora destructor يبقى كجراثيم بيضية في التربة.',
    'favorable_conditions': 'حرارة 8–20°م ورطوبة عالية وندى كثيف.',
    'transmission_method': 'الرياح والتربة والشتلات والأبصال المصابة.',
    'environmental_factors': 'الربيع البارد الرطب.',
    'disease_development': 'تظهر الأعراض بعد 10–14 يوماً وتتحد في الحقل بسرعة.',
    'general_notes': 'أبصال سليمة، ودورة زراعية 3 سنوات، ورش مبيدات الفوسيتيل والنحاس، وتجنب الري الغزير.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd61',
    'name_ar': 'لفحة فومبسيس في الباذنجان',
    'name_en': 'Phomopsis Blight of Eggplant',
    'scientific_name': 'Phomopsis vexans',
    'disease_code': 'FUN-045',
    'description': 'مرض فطري يسبب لفحة الأوراق وتعفن الثمار والشتلات في الباذنجان.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، السيقان، الثمار',
    'symptoms_description': 'بقع دائرية رمادية بنقاط سوداء على الأوراق، وتقرحات على الساق، وتعفن غائر على الثمار مغطى ببكنيدات.',
    'causes_description': 'فطر Phomopsis vexans ينتقل بالبذور.',
    'favorable_conditions': 'حرارة 25–30°م ورطوبة عالية.',
    'transmission_method': 'البذور المصابة وبقايا النباتات والرذاذ.',
    'environmental_factors': 'الجو الدافئ الرطب.',
    'disease_development': 'يبدأ في المشتل وينتقل إلى الحقل، وتتعفن الثمار قرب الحصاد.',
    'general_notes': 'بذور سليمة، ومعاملة بالماء الساخن، ودورة زراعية، ومبيدات فطرية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd62',
    'name_ar': 'البقع السوداء في الحمضيات',
    'name_en': 'Citrus Black Spot',
    'scientific_name': 'Phyllosticta citricarpa',
    'disease_code': 'FUN-046',
    'description': 'مرض فطري يسبب بقعاً غائرة على قشرة الثمار، ويخضع للحجر الزراعي في بعض الدول.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الثمار، الأوراق',
    'symptoms_description': 'بقع صلبة بنية إلى سوداء غائرة على القشرة (بقع صلبة)، وبقع حمراء ناعمة، ولا يؤثر على العصير.',
    'causes_description': 'فطر Phyllosticta citricarpa (سابقاً Guignardia citricarpa).',
    'favorable_conditions': 'حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
    'transmission_method': 'الأبواغ الكيسية من الأوراق المتساقطة، والثمار والشتلات.',
    'environmental_factors': 'الصيف الرطب والمناخ شبه الاستوائي.',
    'disease_development': 'تبقى العدوى كامنة وتظهر عند النضج.',
    'general_notes': 'إزالة الأوراق المتساقطة، ورش مبيدات النحاس والستروبيلورين، والحجر الزراعي.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd63',
    'name_ar': 'العفن الأخضر والأزرق في الحمضيات',
    'name_en': 'Citrus Green and Blue Mold',
    'scientific_name': 'Penicillium digitatum / P. italicum',
    'disease_code': 'FUN-047',
    'description': 'أهم أمراض ما بعد الحصاد في الحمضيات، يسبب تعفناً سريعاً أثناء التخزين والنقل.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الثمار',
    'symptoms_description': 'بقعة مائية طرية تغطيها كتلة بيضاء ثم أبواغ خضراء (P. digitatum) أو زرقاء (P. italicum)، وتعفن الثمرة بالكامل.',
    'causes_description': 'فطر Penicillium digitatum (الأخضر) وPenicillium italicum (الأزرق).',
    'favorable_conditions': 'حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
    'transmission_method': 'الأبواغ الهوائية وجروح الحصاد والتخزين الملوث.',
    'environmental_factors': 'التخزين الدافئ الرطب والجروح.',
    'disease_development': 'يدخل عبر الجروح ويسبب تعفناً بسرعة خلال 3–7 أيام.',
    'general_notes': 'تجنب جروح الحصاد، ومعاملة الثمار بمبيدات الإيمازاليل، والتبريد، ونظافة المخازن.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd64',
    'name_ar': 'صمغ الحمضيات (الصمغ)',
    'name_en': 'Citrus Gummosis (Foot Rot)',
    'scientific_name': 'Phytophthora citrophthora / P. nicotianae',
    'disease_code': 'FUN-048',
    'description': 'مرض فطري يصيب جذع الحمضيات ويسبب خروج صمغ وتشقق القلف.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذع، الجذور، الأغصان الكبيرة',
    'symptoms_description': 'خروج صمغ من الجذع وتشقق وتحول القلف لبني، واصفرار الأوراق وتساقطها، وضعف الشجرة.',
    'causes_description': 'كائنات Phytophthora citrophthora وP. nicotianae (شبيهة بالفطر).',
    'favorable_conditions': 'تربة غدقة ورطبة، وحرارة 18–28°م، وجروح الجذع.',
    'transmission_method': 'التربة والماء والأدوات.',
    'environmental_factors': 'الري على الجذع والتطعيم المنخفض.',
    'disease_development': 'يتقدم داخل القلف حول الجذع ويحزم الشجرة ويقتلها.',
    'general_notes': 'التطعيم على ارتفاع 30–40 سم، وتحسين الصرف، وكشط القلف المصاب، ومبيدات الفوسيتيل.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd65',
    'name_ar': 'الخياس (عفن طلع النخيل)',
    'name_en': 'Inflorescence Rot (Khamedj) of Date Palm',
    'scientific_name': 'Mauginiella scaettae',
    'disease_code': 'FUN-049',
    'description': 'مرض فطري يصيب النورات (الطلع) في نخيل التمر ويقلل الإنتاج.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'النورات (الطلع)، قنابات الطلع',
    'symptoms_description': 'ظهور بقع بنية على القنابات الخارجية، وتعفن الطلع الداخلي وتحوله لبني مع جذب العفن وانقباض الشماريخ.',
    'causes_description': 'فطر Mauginiella scaettae.',
    'favorable_conditions': 'أمطار شتوية وربيعية ورطوبة عالية وبرودة.',
    'transmission_method': 'الأبواغ الهوائية والمطر والنخيل المصاب.',
    'environmental_factors': 'المناخ الرطب في بداية الموسم.',
    'disease_development': 'يغزو الطلع وهو مغلق ثم يتسع قبل تفتحه ويتلف الأزهار.',
    'general_notes': 'إزالة وحرق الطلع المصاب، ورش مبيدات النحاس، وتهوية وتقليم السعف.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd66',
    'name_ar': 'أنثراكنوز الزيتون',
    'name_en': 'Olive Anthracnose',
    'scientific_name': 'Colletotrichum acutatum / C. gloeosporioides',
    'disease_code': 'FUN-050',
    'description': 'مرض يصيب ثمار الزيتون ويسبب تعفناً وسقوطاً وخفضاً لجودة الزيت.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الثمار، الأوراق، الأغصان',
    'symptoms_description': 'بقع بنية غائرة على الثمار المنضجة مع إفرازات برتقالية، وجفاف وتجعد الثمار وسقوطها.',
    'causes_description': 'فطر Colletotrichum acutatum وC. gloeosporioides.',
    'favorable_conditions': 'حرارة 15–25°م وأمطار الخريف والرطوبة العالية.',
    'transmission_method': 'الأمطار والرياح والثمار المصابة على الأرض.',
    'environmental_factors': 'الخريف الرطب والأصناف الحساسة.',
    'disease_development': 'يبقى كامناً في الثمار الخضراء ثم يظهر عند النضج.',
    'general_notes': 'تجنب أصناف حساسة، ورش النحاس قبل الأمطار، وجمع الثمار المتساقطة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd67',
    'name_ar': 'تبقع أوراق الكرز',
    'name_en': 'Cherry Leaf Spot',
    'scientific_name': 'Blumeriella jaapii',
    'disease_code': 'FUN-051',
    'description': 'مرض فطري يسبب تساقط الأوراق مبكراً في الكرز، ويضعف الأشجار.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، الأعناق، الثمار',
    'symptoms_description': 'بقع صغيرة أرجوانية إلى بنية على الأوراق تتحول إلى ثقوب، واصفرار وسقوط مبكر قبل الصيف.',
    'causes_description': 'فطر Blumeriella jaapii يشتي على الأوراق المتساقطة.',
    'favorable_conditions': 'حرارة 15–25°م وأمطار الربيع.',
    'transmission_method': 'الأبواغ الكيسية من الأوراق المتساقطة ورذاذ المطر.',
    'environmental_factors': 'الربيع الرطب والظل.',
    'disease_development': 'تبدأ العدوى بعد الإزهار وتزداد في الصيف الرطب.',
    'general_notes': 'جمع الأوراق المتساقطة، ورش مبيدات فطرية بعد الإزهار، وتقليم للتهوية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd68',
    'name_ar': 'البياض الدقيقي في التفاح',
    'name_en': 'Apple Powdery Mildew',
    'scientific_name': 'Podosphaera leucotricha',
    'disease_code': 'FUN-052',
    'description': 'مرض فطري مهم في التفاح يظهر على الأوراق والبراعم والثمار ويقلل جودة الثمار.',
    'disease_category': 'فطري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، البراعم، الأزهار، الثمار',
    'symptoms_description': 'طبقة بيضاء مسحوقية على الأوراق الحديثة والبراعم، وتجعد الأوراق، وتشبك (رسم شبكي) على قشرة الثمار.',
    'causes_description': 'فطر Podosphaera leucotricha يشتي في البراعم.',
    'favorable_conditions': 'حرارة 10–25°م ورطوبة معتدلة.',
    'transmission_method': 'الرياح من البراعم المصابة.',
    'environmental_factors': 'الربيع الدافئ المعتدل الرطوبة.',
    'disease_development': 'تبدأ العدوى من براعم مصابة وتنتشر في الربيع.',
    'general_notes': 'تقليم الأغصان المصابة، وأصناف متحملة، ورش الكبريت والمبيدات الجهازية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd69',
    'name_ar': 'العفن الأسود في العنب',
    'name_en': 'Grape Black Rot',
    'scientific_name': 'Guignardia bidwellii',
    'disease_code': 'FUN-053',
    'description': 'مرض فطري يسبب تعفن الحبات وتحولها إلى سوداء متجعدة في المناطق الدافئة الرطبة.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الثمار، الأوراق، الأغصان',
    'symptoms_description': 'بقع بنية على الأوراق بحافة سوداء، وبقع بنية دائرية على الحبات تتحول بسرعة إلى سوداء متحنطة.',
    'causes_description': 'فطر Guignardia bidwellii (Phyllosticta ampelicida).',
    'favorable_conditions': 'حرارة 20–27°م وأمطار متكررة وبلل أوراق.',
    'transmission_method': 'أبواغ من الثمار المحنطة والتقليم والمطر.',
    'environmental_factors': 'الربيع والصيف الرطبان.',
    'disease_development': 'تنتج الثمار المحنطة أبواغاً تصيب الأوراق الجديدة، ثم ينتشر المرض إلى العناقيد.',
    'general_notes': 'إزالة العناقيد المحنطة، وتقليم التهوية، ورش مبيدات فطرية قبل وبعد الإزهار.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd70',
    'name_ar': 'موت الأفرع في العنب (يوتيبا)',
    'name_en': 'Eutypa Dieback',
    'scientific_name': 'Eutypa lata',
    'disease_code': 'FUN-054',
    'description': 'مرض فطري خشبي مزمن يصيب العنب والمشمش وغيرها، ويسبب تقرحات وموت الأفرع.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الخشب، الأغصان، الأذرع',
    'symptoms_description': 'تقزم الأفرع الجديدة وأوراق صغيرة مشوهة، وتقرح خشبي، وموت الأذرع تدريجياً.',
    'causes_description': 'فطر Eutypa lata يدخل عبر جروح التقليم.',
    'favorable_conditions': 'أمطار شتوية وجروح تقليم مفتوحة.',
    'transmission_method': 'أبواغ الكؤوس الفطرية بالمطر والرياح على جروح التقليم.',
    'environmental_factors': 'التقليم في الجو الرطب.',
    'disease_development': 'يتقدم داخل الخشب ببطء لسنوات ويقتل الأفرع.',
    'general_notes': 'التقليم في الطقس الجاف وتغطية الجروح بمعجون فطري، وإزالة الخشب المصاب وحرقه.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd71',
    'name_ar': 'عفن التاج والجذور في الفراولة',
    'name_en': 'Phytophthora Crown Rot of Strawberry',
    'scientific_name': 'Phytophthora cactorum',
    'disease_code': 'FUN-055',
    'description': 'مرض يصيب تاج الفراولة وجذورها فيسبب ذبول النباتات وموتها.',
    'disease_category': 'فطري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'التاج، الجذور',
    'symptoms_description': 'ذبول مفاجئ للنباتات وتلون بني أحمر داخل التاج عند القطع، وتعفن الثمار الملامسة للتربة.',
    'causes_description': 'كائن Phytophthora cactorum (شبيه بالفطر).',
    'favorable_conditions': 'تربة باردة رطبة وسوء الصرف.',
    'transmission_method': 'الشتلات المصابة والتربة والماء.',
    'environmental_factors': 'الغدق والتربة الثقيلة.',
    'disease_development': 'يغزو التاج ويقتل النسيج الوعائي خلال أسابيع.',
    'general_notes': 'شتلات سليمة، ومصاطب مرتفعة، وتحسين الصرف، وتعقيم التربة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd72',
    'name_ar': 'الجرب الفضي في البطاطس',
    'name_en': 'Silver Scurf',
    'scientific_name': 'Helminthosporium solani',
    'disease_code': 'FUN-056',
    'description': 'مرض فطري يسبب بقعاً فضية على قشرة الدرنات ويؤثر في مظهرها وتخزينها.',
    'disease_category': 'فطري',
    'severity_level': 'منخفضة',
    'affected_plant_parts': 'الدرنات',
    'symptoms_description': 'بقع رمادية فضية لامعة على قشرة الدرنات وتبخر الماء وانكماش الدرنات في التخزين.',
    'causes_description': 'فطر Helminthosporium solani ينتقل بالتقاوي.',
    'favorable_conditions': 'تخزين دافئ رطب وتربة مصابة.',
    'transmission_method': 'الدرنات المصابة والتربة.',
    'environmental_factors': 'رطوبة التخزين العالية.',
    'disease_development': 'يتكاثر في المخزن ويزداد مع طول التخزين.',
    'general_notes': 'درنات سليمة، ومعاملة بمبيد، وتخزين بارد جاف، وجمع الدرنات في موعدها.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd73',
    'name_ar': 'اللفحة الزاوية في القطن',
    'name_en': 'Cotton Bacterial Blight (Angular Leaf Spot)',
    'scientific_name': 'Xanthomonas citri pv. malvacearum',
    'disease_code': 'BAC-008',
    'description': 'مرض بكتيري يصيب القطن ويسبب تبقعاً زاويّاً على الأوراق وتعفناً في اللوزات.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، السيقان، اللوزات',
    'symptoms_description': 'بقع مائية زاويّة محددة بالعروق تتحول بنية، وتبقع اللوزات وتعفنها، وتقرحات سوداء على الساق.',
    'causes_description': 'بكتيريا Xanthomonas citri pv. malvacearum تنتقل بالبذور.',
    'favorable_conditions': 'حرارة 25–35°م ورطوبة عالية وأمطار.',
    'transmission_method': 'البذور غير المعاملة والرذاذ وبقايا النباتات.',
    'environmental_factors': 'الطقس الدافئ الرطب.',
    'disease_development': 'تبدأ على الأوراق الفلقية وتنتقل للأوراق الحقيقية.',
    'general_notes': 'بذور معاملة بالحمض أو المبيد، وأصناف مقاومة، ودورة زراعية، وجمع بقايا القطن.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd74',
    'name_ar': 'الساق السوداء في البطاطس',
    'name_en': 'Blackleg of Potato',
    'scientific_name': 'Pectobacterium atrosepticum',
    'disease_code': 'BAC-009',
    'description': 'مرض بكتيري ينتقل بالتقاوي ويسبب تعفناً أسود للساق وعفن الدرنات.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الساق، الدرنات',
    'symptoms_description': 'تلون أسود غائر في قاعدة الساق، وذبول واصفرار النبات، وعفن طري كريه الرائحة في الدرنة الأم.',
    'causes_description': 'بكتيريا Pectobacterium atrosepticum وDickeya spp.',
    'favorable_conditions': 'تربة باردة رطبة (حرارة 15–20°م) وغدق.',
    'transmission_method': 'التقاوي المصابة والماء والتربة.',
    'environmental_factors': 'الرطوبة العالية وتقطيع التقاوي بأدوات ملوثة.',
    'disease_development': 'تنتقل من الدرنة الأم إلى الساق وتتحلل الأنسجة.',
    'general_notes': 'تقاوي معتمدة، وتجنب تقطيع التقاوي، وتحسين الصرف، وتعقيم الأدوات.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd75',
    'name_ar': 'البقع الزاويّة البكتيرية في القرعيات',
    'name_en': 'Angular Leaf Spot of Cucurbits',
    'scientific_name': 'Pseudomonas syringae pv. lachrymans',
    'disease_code': 'BAC-010',
    'description': 'مرض بكتيري يصيب الخيار والقرع والشمام ويسبب بقعاً زاويّة على الأوراق والثمار.',
    'disease_category': 'بكتيري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق، الثمار',
    'symptoms_description': 'بقع مائية زاويّة تتحول إلى بنية وتجف وتسقط (ثقوب)، وبقع صغيرة على الثمار تفرز سائلاً أبيض.',
    'causes_description': 'بكتيريا Pseudomonas syringae pv. lachrymans تنتقل بالبذور.',
    'favorable_conditions': 'حرارة 24–28°م ورطوبة عالية وأمطار.',
    'transmission_method': 'البذور والرذاذ والأدوات.',
    'environmental_factors': 'ليالٍ رطبة وري رشاش.',
    'disease_development': 'تدخل عبر الثغور وتتكاثر بين الخلايا.',
    'general_notes': 'بذور سليمة، ودورة زراعية، وري بالتنقيط، ورش النحاس.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd76',
    'name_ar': 'التقرح البكتيري في الفاكهة الحجرية',
    'name_en': 'Bacterial Canker of Stone Fruits',
    'scientific_name': 'Pseudomonas syringae pv. syringae',
    'disease_code': 'BAC-011',
    'description': 'مرض بكتيري يصيب الكرز والمشمش والخوخ والبرقوق ويسبب تقرحات وصمغاً وموت أفرع.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأغصان، البراعم، الأزهار، الثمار',
    'symptoms_description': 'تقرحات غائرة على الأغصان مع صمغ، وموت البراعم والأزهار، وبقع على الأوراق والثمار.',
    'causes_description': 'بكتيريا Pseudomonas syringae pv. syringae (وغيرها).',
    'favorable_conditions': 'طقس بارد رطب (10–20°م) وصقيع وأمطار.',
    'transmission_method': 'المطر والرياح والأدوات والحشرات.',
    'environmental_factors': 'الصقيع الذي يجرح الأنسجة، والتسميد النيتروجيني الزائد.',
    'disease_development': 'تدخل عبر الجروح وتتكاثر في الخشب خلال الشتاء.',
    'general_notes': 'تقليم صيفي، ورش النحاس في الخريف، وأصول ومقاومة، وتجنب الجروح.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd77',
    'name_ar': 'اللفحة البكتيرية في الأرز',
    'name_en': 'Rice Bacterial Blight',
    'scientific_name': 'Xanthomonas oryzae pv. oryzae',
    'disease_code': 'BAC-012',
    'description': 'مرض بكتيري خطير يسبب لفحة الأوراق وذبول الأرز، وقد يخفض المحصول حتى 20–50%.',
    'disease_category': 'بكتيري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، البادرات',
    'symptoms_description': 'خطوط مائية صفراء من حافة الورقة تتحول إلى رمادية بيضاء وتجف الورقة، وذبول (كريسك) في البادرات.',
    'causes_description': 'بكتيريا Xanthomonas oryzae pv. oryzae.',
    'favorable_conditions': 'حرارة 25–34°م ورطوبة عالية وأمطار ورياح.',
    'transmission_method': 'المطر والرياح وماء الري وبقايا القش والبذور.',
    'environmental_factors': 'العواصف والمطر والتسميد النيتروجيني الزائد.',
    'disease_development': 'تدخل عبر المسام المائية والجروح وتنتشر في الأوعية.',
    'general_notes': 'أصناف مقاومة، وبذور سليمة، وتوازن التسميد، وتجنب إغراق الحقول بعد العواصف.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd78',
    'name_ar': 'اخضرار الحمضيات (هوانغلونغبينغ)',
    'name_en': 'Citrus Greening (Huanglongbing, HLB)',
    'scientific_name': 'Candidatus Liberibacter asiaticus',
    'disease_code': 'BAC-013',
    'description': 'أخطر أمراض الحمضيات في العالم، تسببه بكتيريا تنقلها حشرة سيلا الحمضيات الآسيوية، وتؤدي إلى تدهور الأشجار.',
    'disease_category': 'بكتيري',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، الثمار، الجذور، اللحاء',
    'symptoms_description': 'تبرقش الأوراق بلون أصفر غير متماثل، وثمار صغيرة مشوهة ومرة تبقى خضراء من الأسفل، وتساقط الأوراق وموت الأفرع.',
    'causes_description': 'بكتيريا Candidatus Liberibacter asiaticus تعيش في اللحاء (وناقلها Diaphorina citri).',
    'favorable_conditions': 'وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
    'transmission_method': 'حشرة سيلا الحمضيات الآسيوية والتطعيم بالأصناف المصابة والشتلات.',
    'environmental_factors': 'المناخ الدافئ وكثرة الحشرة.',
    'disease_development': 'تتكاثر في اللحاء وتسد الأوعية، وتظهر الأعراض بعد أشهر أو سنوات.',
    'general_notes': 'شتلات معتمدة، ومكافحة الحشرة الناقلة، وإزالة الأشجار المصابة، والحجر الزراعي.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd79',
    'name_ar': 'درن الزيتون',
    'name_en': 'Olive Knot',
    'scientific_name': 'Pseudomonas savastanoi pv. savastanoi',
    'disease_code': 'BAC-014',
    'description': 'مرض بكتيري يسبب أورام وتدرنات على فروع الزيتون وقد يضعف الأشجار.',
    'disease_category': 'بكتيري',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأغصان، الفروع، الأوراق',
    'symptoms_description': 'أورام خشنة كروية على الأغصان تتشقق مع الزمن، وضعف النمو وجفاف الفروع المصابة.',
    'causes_description': 'بكتيريا Pseudomonas savastanoi pv. savastanoi تدخل عبر الجروح.',
    'favorable_conditions': 'طقس بارد رطب وجروح الصقيع والتقليم والجني.',
    'transmission_method': 'المطر والرياح وأدوات التقليم والحشرات.',
    'environmental_factors': 'الصقيع والأمطار والجروح.',
    'disease_development': 'تدخل عبر الجروح وتحفز الأنسجة على تكوين أورام، وتبقى سنوات.',
    'general_notes': 'تقليم الفروع المصابة وتعقيم الأدوات، ورش النحاس بعد الصقيع والجني، وأصناف متحملة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd80',
    'name_ar': 'لفحة الجوز البكتيرية',
    'name_en': 'Walnut Blight',
    'scientific_name': 'Xanthomonas arboricola pv. juglandis',
    'disease_code': 'BAC-015',
    'description': 'مرض بكتيري يصيب الجوز ويسبب تبقعاً وتفحماً للأوراق والبراعم والثمار.',
    'disease_category': 'بكتيري',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الأزهار الأنثوية، الثمار، الأغصان',
    'symptoms_description': 'بقع سوداء صغيرة على الأوراق والأزهار، وبقع سوداء غائرة على الثمار تؤدي إلى سقوطها وتلف اللب.',
    'causes_description': 'بكتيريا Xanthomonas arboricola pv. juglandis تشتي في البراعم.',
    'favorable_conditions': 'ربيع رطب (حرارة 15–25°م) وأمطار أثناء الإزهار.',
    'transmission_method': 'المطر والرذاذ وحبوب اللقاح والبراعم المصابة.',
    'environmental_factors': 'الأمطار الربيعية والرطوبة العالية.',
    'disease_development': 'تدخل من الثغور والأزهار وتسبب تساقط الثمار خلال أسابيع.',
    'general_notes': 'رش النحاس عند تفتح البراعم والإزهار، وأصناف مبكرة التفتح أقل عرضة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd81',
    'name_ar': 'فيروس موزاييك الطماطم',
    'name_en': 'Tomato Mosaic Virus (ToMV)',
    'scientific_name': 'Tobamovirus (ToMV)',
    'disease_code': 'VIR-006',
    'description': 'فيروس ثابت شديد العدوى ينتقل بالتلامس والبذور ويصيب الطماطم والفلفل.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الثمار',
    'symptoms_description': 'تبرقش أخضر فاتح وداكن على الأوراق وتشوهها (ورقة السرخس)، وتقزم، وتشوه وبقع بنية داخل الثمار.',
    'causes_description': 'فيروس Tobamovirus يبقى في بقايا النباتات والبذور سنوات.',
    'favorable_conditions': 'ملامسة النباتات المصابة والأدوات والأيدي.',
    'transmission_method': 'البذور والتلامس الميكانيكي والأدوات والتربة الملوثة.',
    'environmental_factors': 'حرارة مرتفعة وملامسة متكررة.',
    'disease_development': 'ينتشر داخل النبات خلال 1–2 أسبوع ويستمر على الأدوات.',
    'general_notes': 'بذور معاملة، وأصناف مقاومة، وتعقيم الأدوات وغسل الأيدي، وإزالة بقايا النباتات.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd82',
    'name_ar': 'فيروس الذبول المبقع في الطماطم',
    'name_en': 'Tomato Spotted Wilt Virus (TSWV)',
    'scientific_name': 'Orthotospovirus (TSWV)',
    'disease_code': 'VIR-007',
    'description': 'فيروس واسع العوائل ينقله التربس ويصيب الطماطم والفلفل وغيرها ويسبب بقعاً وذبولاً.',
    'disease_category': 'فيروسي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، الثمار، النمو القمي',
    'symptoms_description': 'بقع بنية دائرية على الأوراق، وتبرقش، وذبول القمة، وثمار بحلقات صفراء وحمراء شاحبة.',
    'causes_description': 'فيروس TSWV ينتقل بالتربس Frankliniella occidentalis.',
    'favorable_conditions': 'وجود التربس والحشائش العائلة.',
    'transmission_method': 'التربس بالانتقال المثابر.',
    'environmental_factors': 'الدفء وكثرة التربس.',
    'disease_development': 'يتكاثر في الحشرة ويصيب النباتات خلال أسابيع.',
    'general_notes': 'مكافحة التربس، وأصناف مقاومة، وإزالة الحشائش والنباتات المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd83',
    'name_ar': 'فيروس التفاف أوراق البطاطس',
    'name_en': 'Potato Leafroll Virus (PLRV)',
    'scientific_name': 'Polerovirus (PLRV)',
    'disease_code': 'VIR-008',
    'description': 'فيروس ينتقل بالمن ويسبب التفاف الأوراق وتقزم نباتات البطاطس وتنخر الدرنات.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الدرنات',
    'symptoms_description': 'التفاف وتجلد الأوراق إلى أعلى واصفرار الأوراق السفلى، وتقزم، وتنخر الشبكي في الدرنات.',
    'causes_description': 'فيروس PLRV ينتقل بمن الخوخ الأخضر Myzus persicae.',
    'favorable_conditions': 'وجود المن وتقاوي مصابة.',
    'transmission_method': 'المن بالانتقال المثابر والتقاوي.',
    'environmental_factors': 'الدفء وكثافة المن.',
    'disease_development': 'ينتقل من التقاوي المصابة وينتشر بالمن في الحقل.',
    'general_notes': 'تقاوي معتمدة، ومكافحة المن، وإزالة النباتات المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd84',
    'name_ar': 'فيروس البطاطس Y',
    'name_en': 'Potato Virus Y (PVY)',
    'scientific_name': 'Potyvirus (PVY)',
    'disease_code': 'VIR-009',
    'description': 'فيروس ينقله المن ويصيب البطاطس والطماطم والفلفل ويسبب تبرقشاً وتنخراً.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الدرنات',
    'symptoms_description': 'تبرقش وتجعد الأوراق، وتنخر العروق، وتقزم النباتات، وحلقات نخرية على الدرنات في بعض السلالات.',
    'causes_description': 'فيروس PVY ينتقل بالمن بالطريقة غير المثابرة.',
    'favorable_conditions': 'أعداد كبيرة من المن وتقاوي مصابة.',
    'transmission_method': 'المن والتقاوي والأدوات.',
    'environmental_factors': 'الربيع والخريف مع نشاط المن.',
    'disease_development': 'ينتقل خلال ثوانٍ من وخز المن ويتراكم في الدرنات سنوياً.',
    'general_notes': 'تقاوي معتمدة، وأصناف مقاومة، وزراعة محاصيل حاجزة، وتقليل المن.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd85',
    'name_ar': 'فيروس موزاييك البطيخ',
    'name_en': 'Watermelon Mosaic Virus (WMV)',
    'scientific_name': 'Potyvirus (WMV)',
    'disease_code': 'VIR-010',
    'description': 'فيروس ينقله المن ويصيب القرعيات (البطيخ والخيار والشمام) ويسبب تبرقشاً وتشوه الثمار.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الثمار',
    'symptoms_description': 'تبرقش وتجعد الأوراق، وتشوه الثمار، وتقزم النباتات، وضعف الإنتاج.',
    'causes_description': 'فيروس WMV ينتقل بالمن.',
    'favorable_conditions': 'وجود المن وحشائش عائلة.',
    'transmission_method': 'المن (غير مثابر).',
    'environmental_factors': 'الربيع والخريف.',
    'disease_development': 'ينتقل بسرعة ويبرز في مراحل النمو المبكرة.',
    'general_notes': 'مكافحة المن، وأصناف مقاومة، وإزالة الحشائش، وتغطية بشباك.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd86',
    'name_ar': 'فيروس القمة الحزمية في الموز',
    'name_en': 'Banana Bunchy Top Virus (BBTV)',
    'scientific_name': 'Babuvirus (BBTV)',
    'disease_code': 'VIR-011',
    'description': 'أخطر الفيروسات على الموز، ينتقل بمن الموز ويسبب تقزماً وعدم إثمار.',
    'disease_category': 'فيروسي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الأوراق، الجذع الكاذب',
    'symptoms_description': 'خطوط خضراء داكنة على العروق والأعناق، وأوراق ضيقة قصيرة متجمعة في قمة النبات، وتقزم وعدم الإثمار.',
    'causes_description': 'فيروس BBTV ينتقل بمن الموز Pentalonia nigronervosa.',
    'favorable_conditions': 'وجود المن وفسائل مصابة.',
    'transmission_method': 'المن والفسائل المصابة.',
    'environmental_factors': 'الدفء والرطوبة.',
    'disease_development': 'يتكاثر داخل النبات وينتشر عبر الفسائل.',
    'general_notes': 'فسائل نسيجية خالية من الفيروس، وإزالة النباتات المصابة، ومكافحة المن.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd87',
    'name_ar': 'فيروس اصفرار الفول النخري',
    'name_en': 'Faba Bean Necrotic Yellows Virus (FBNYV)',
    'scientific_name': 'Nanovirus (FBNYV)',
    'disease_code': 'VIR-012',
    'description': 'فيروس ينقله المن ويصيب الفول والعدس والحمص ويسبب اصفراراً وتقزماً.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، النمو القمي',
    'symptoms_description': 'اصفرار الأوراق وتجعدها، وتقزم النباتات، وتنخر في الأنسجة، وقلة القرون.',
    'causes_description': 'فيروس FBNYV ينتقل بالمن Aphis craccivora.',
    'favorable_conditions': 'وجود المن وعوائل برية.',
    'transmission_method': 'المن بالانتقال المثابر.',
    'environmental_factors': 'الدفء وكثافة المن.',
    'disease_development': 'تظهر الأعراض بعد 2–3 أسابيع من العدوى.',
    'general_notes': 'زراعة مبكرة، ومكافحة المن، وإزالة العوائل البرية، وأصناف متحملة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd88',
    'name_ar': 'فيروس التفاف أوراق العنب',
    'name_en': 'Grapevine Leafroll Virus (GLRaV-3)',
    'scientific_name': 'Ampelovirus (GLRaV-3)',
    'disease_code': 'VIR-013',
    'description': 'فيروس يصيب الكروم ويسبب التفاف الأوراق وتأخر النضج ويقلل جودة السكر.',
    'disease_category': 'فيروسي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، العناقيد',
    'symptoms_description': 'احمرار أو اصفرار الأوراق بين العروق مع بقاء العروق خضراء، والتفاف حواف الأوراق، وتأخر النضج.',
    'causes_description': 'فيروس GLRaV-3 تنقله البق الدقيقي والتطعيم.',
    'favorable_conditions': 'عقل مصابة وبق دقيق.',
    'transmission_method': 'البق الدقيقي والتطعيم والعقل.',
    'environmental_factors': 'الدفء ووجود البق.',
    'disease_development': 'يبقى لسنوات ويُضعف الإنتاج تدريجياً.',
    'general_notes': 'شتلات معتمدة، ومكافحة البق، وإزالة الكروم المصابة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd89',
    'name_ar': 'نيماتودا تقرح الجذور',
    'name_en': 'Root-lesion Nematodes',
    'scientific_name': 'Pratylenchus spp.',
    'disease_code': 'NEM-002',
    'description': 'نيماتودا تصيب جذور الحبوب والبطاطس والفاكهة وتسبب تقرحات وضعف نمو.',
    'disease_category': 'نيماتودا',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذور',
    'symptoms_description': 'تقرحات بنية على الجذور، وتقزم، واصفرار، وانخفاض الإنتاج.',
    'causes_description': 'ديدان Pratylenchus penetrans وP. thornei.',
    'favorable_conditions': 'تربة رملية دافئة ورطبة.',
    'transmission_method': 'التربة والماء والشتلات.',
    'environmental_factors': 'الزراعة المتتالية للعوائل.',
    'disease_development': 'تهاجم الجذور داخلياً وتتكاثر وتخرج لجذور أخرى.',
    'general_notes': 'دورة زراعية، وتشميس التربة، ومحاصيل مقاومة، ومبيدات نيماتودية عند الحاجة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd90',
    'name_ar': 'نيماتودا الحمضيات',
    'name_en': 'Citrus Nematode',
    'scientific_name': 'Tylenchulus semipenetrans',
    'disease_code': 'NEM-003',
    'description': 'نيماتودا شبه داخلية الطفيل تصيب جذور الحمضيات وتسبب تدهوراً بطيئاً.',
    'disease_category': 'نيماتودا',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الجذور',
    'symptoms_description': 'ضعف وتقزم الأشجار، وأوراق صغيرة وثمار صغيرة، وجذور مغطاة بتراب ملتصق بالبيض.',
    'causes_description': 'دودة Tylenchulus semipenetrans.',
    'favorable_conditions': 'تربة رملية دافئة ورطبة.',
    'transmission_method': 'التربة والشتلات والأدوات.',
    'environmental_factors': 'الجفاف والري غير المنتظم.',
    'disease_development': 'تغرس رأسها في الجذور وتتغذى وتتكاثر ببطء.',
    'general_notes': 'أصول مقاومة، وشتلات سليمة، وتحسين التغذية والري، ومبيدات نيماتودية.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd91',
    'name_ar': 'نيماتودا الحويصلات في الحبوب',
    'name_en': 'Cereal Cyst Nematode',
    'scientific_name': 'Heterodera avenae',
    'disease_code': 'NEM-004',
    'description': 'نيماتودا تصيب جذور القمح والشعير وتسبب تقزماً وفقداً للمحصول.',
    'disease_category': 'نيماتودا',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الجذور',
    'symptoms_description': 'تقزم النباتات وأوراق صفراء وجذور متفرعة بكثافة مع حويصلات بيضاء ثم بنية.',
    'causes_description': 'دودة Heterodera avenae.',
    'favorable_conditions': 'تربة طميية رملية وبرودة.',
    'transmission_method': 'التربة والآلات والرياح المحملة بالتراب.',
    'environmental_factors': 'الزراعة المتتابعة للحبوب.',
    'disease_development': 'تفقس اليرقات في الشتاء وتخترق الجذور وتكون حويصلات.',
    'general_notes': 'دورة مع محاصيل غير عائلة، وأصناف مقاومة، وتسميد جيد.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd92',
    'name_ar': 'لفحة الشمس',
    'name_en': 'Sunscald',
    'scientific_name': 'إجهاد حراري وإشعاعي (اضطراب فسيولوجي)',
    'disease_code': 'PHY-003',
    'description': 'اضطراب ناتج عن تعرض الثمار أو الأغصان لأشعة شمس شديدة وحرارة عالية.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الثمار، الأوراق، الجذع',
    'symptoms_description': 'بقع بيضاء أو صفراء ورقية على الثمار، وجلد جاف، وتفتق القلف على الجذع، وتساقط الأوراق.',
    'causes_description': 'أشعة شمس شديدة وحرارة عالية مع نقص الغطاء النباتي أو بعد التقليم الجائر.',
    'favorable_conditions': 'حرارة فوق 35°م وجفاف وتعرض مباشر.',
    'transmission_method': 'غير معدٍ.',
    'environmental_factors': 'موجات الحر وقلة تظليل الثمار.',
    'disease_development': 'يظهر خلال أيام من التعرض ويزداد مع الجفاف.',
    'general_notes': 'تظليل الثمار وتقليم معتدل، وطلاء الجذوع بالجير، وري منتظم.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd93',
    'name_ar': 'تشقق الثمار',
    'name_en': 'Fruit Cracking',
    'scientific_name': 'اضطراب مائي (اضطراب فسيولوجي)',
    'disease_code': 'PHY-004',
    'description': 'اضطراب يصيب الطماطم والكرز والرمان والحمضيات والعنب بسبب تذبذب الرطوبة.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الثمار',
    'symptoms_description': 'شقوق شعاعية أو دائرية في قشرة الثمرة، ودخول فطريات ثانوية وتعفن.',
    'causes_description': 'امتصاص ماء مفاجئ بعد جفاف أو ري غير منتظم.',
    'favorable_conditions': 'ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
    'transmission_method': 'غير معدٍ.',
    'environmental_factors': 'التذبذب في الرطوبة والتسميد النيتروجيني.',
    'disease_development': 'يحدث عند النضج أو بعد سقوط الأمطار.',
    'general_notes': 'ري منتظم، وتغطية التربة، وأصناف أقل حساسية، ورش الكالسيوم.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd94',
    'name_ar': 'ضرر الصقيع',
    'name_en': 'Frost Injury',
    'scientific_name': 'برد وصقيع (اضطراب فسيولوجي)',
    'disease_code': 'PHY-005',
    'description': 'تلف الأنسجة النباتية عند انخفاض الحرارة إلى ما دون نقطة التجمد، ويصيب الأزهار والبراعم والثمار.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأزهار، البراعم، الأوراق، الثمار',
    'symptoms_description': 'اسوداد الأزهار والبراعم، وذبول وتجمد الأوراق، وتشقق القلف، وتشوه الثمار.',
    'causes_description': 'انخفاض الحرارة تحت 0°م (أقل في الأزهار) لمدة كافية لتشكل بلورات جليد داخل الأنسجة.',
    'favorable_conditions': 'ليالٍ صافية وهادئة، وأزهار مبكرة.',
    'transmission_method': 'غير معدٍ.',
    'environmental_factors': 'الربيع المتقلب والمناطق المنخفضة.',
    'disease_development': 'يظهر الضرر خلال ساعات إلى أيام بعد الصقيع.',
    'general_notes': 'اختيار موقع مرتفع، وتدفئة وتحريك الهواء، وري قبل الصقيع، وأصناف متأخرة التزهير.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd95',
    'name_ar': 'ضرر الملوحة',
    'name_en': 'Salinity Injury',
    'scientific_name': 'ملوحة التربة والماء (اضطراب فسيولوجي)',
    'disease_code': 'PHY-006',
    'description': 'ضرر ينتج عن تراكم الأملاح في التربة أو ماء الري ويؤثر على الحمضيات والأفوكادو والفاصوليا والفراولة وغيرها.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'الأوراق، الجذور',
    'symptoms_description': 'احتراق حواف الأوراق، وتقزم، وصغر الأوراق والثمار، وجفاف الجذور.',
    'causes_description': 'ارتفاع كلوريد الصوديوم والأملاح في التربة وماء الري.',
    'favorable_conditions': 'ري بماء مالح، وتصريف ضعيف، وجفاف.',
    'transmission_method': 'غير معدٍ.',
    'environmental_factors': 'المناطق الجافة والساحلية والري المتكرر.',
    'disease_development': 'يتراكم تدريجياً ويشتد في الصيف.',
    'general_notes': 'غسيل التربة، وتحسين الصرف، وأصول وأصناف متحملة، وماء ري أنقى.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd96',
    'name_ar': 'نقص الزنك (التبرقش)',
    'name_en': 'Zinc Deficiency (Little Leaf)',
    'scientific_name': 'نقص الزنك (اضطراب فسيولوجي)',
    'disease_code': 'PHY-007',
    'description': 'اضطراب غذائي شائع في الحمضيات والخوخ والتفاح والذرة في الأراضي الكلسية.',
    'disease_category': 'فسيولوجي',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأوراق الحديثة، الأغصان',
    'symptoms_description': 'تبرقش الأوراق بين العروق، وأوراق صغيرة ضيقة، وقصر السلاميات (وردية)، وانخفاض الإنتاج.',
    'causes_description': 'نقص الزنك المتاح في التربة القلوية الكلسية.',
    'favorable_conditions': 'تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
    'transmission_method': 'غير معدٍ.',
    'environmental_factors': 'التسميد الفوسفاتي الزائد والتربة الكلسية.',
    'disease_development': 'تتفاقم الأعراض في الربيع ويضعف النمو.',
    'general_notes': 'رش أوراق بكبريتات الزنك أو الزنك المخلبي، وتعديل pH التربة.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd97',
    'name_ar': 'الحامول',
    'name_en': 'Dodder',
    'scientific_name': 'Cuscuta campestris',
    'disease_code': 'PAR-002',
    'description': 'نبات طفيلي خيطي كامل التطفل يلتف حول سيقان عوائل كثيرة مثل البرسيم والبطاطس والطماطم والموالح.',
    'disease_category': 'نبات طفيلي',
    'severity_level': 'عالية',
    'affected_plant_parts': 'السيقان، الأوراق',
    'symptoms_description': 'خيوط صفراء إلى برتقالية تلتف حول السيقان وتتغذى عليها بممصات، وتجفف النباتات المصابة وتخفض المحصول.',
    'causes_description': 'نبات Cuscuta campestris ينتج بذوراً تبقى حية في التربة سنوات.',
    'favorable_conditions': 'حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
    'transmission_method': 'التقاوي الملوثة والآلات والماء والحيوانات.',
    'environmental_factors': 'الحقول الكثيفة المتتالية للعوائل.',
    'disease_development': 'تنبت البذور وتلتف الساق على العائل وتصل ممصاتها إلى الأوعية.',
    'general_notes': 'بذور نظيفة، وإزالة بؤر الإصابة وحرقها، ودورة مع نجيليات، ومبيدات ما قبل الإنبات.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd98',
    'name_ar': 'الهالوك على الطماطم',
    'name_en': 'Egyptian Broomrape',
    'scientific_name': 'Phelipanche aegyptiaca',
    'disease_code': 'PAR-003',
    'description': 'نبات طفيلي جذري يصيب الطماطم والباذنجان والفلفل والبطاطس والقرعيات في المناطق الجافة.',
    'disease_category': 'نبات طفيلي',
    'severity_level': 'شديدة',
    'affected_plant_parts': 'الجذور',
    'symptoms_description': 'ظهور سيقان زهرية بنفسجية من التربة قرب الجذور، وضعف النمو وذبول وانخفاض كبير في الإنتاج.',
    'causes_description': 'نبات Phelipanche aegyptiaca ينتج بذوراً دقيقة جداً بكميات كبيرة.',
    'favorable_conditions': 'تربة رملية جافة نسبياً وحرارة 20–30°م.',
    'transmission_method': 'التربة والماء والآلات والتقاوي والشتلات.',
    'environmental_factors': 'الزراعة المتتالية للعوائل.',
    'disease_development': 'تنبت البذور بتأثير إفرازات الجذور وتتصل بالجذور وتغذي نفسها منها.',
    'general_notes': 'تشميس التربة، ودورة زراعية مع محاصيل غير عائلة، وري بالتنقيط، وتحمل الأصناف.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
  {
    'id': 'd99',
    'name_ar': 'الدبق',
    'name_en': 'European Mistletoe',
    'scientific_name': 'Viscum album',
    'disease_code': 'PAR-004',
    'description': 'نبات شبه طفيلي دائم الخضرة ينمو على أغصان الأشجار المثمرة (التفاح والكمثرى والجوز) ويستنزف الماء والمعادن.',
    'disease_category': 'نبات طفيلي',
    'severity_level': 'متوسطة',
    'affected_plant_parts': 'الأغصان',
    'symptoms_description': 'كرات خضراء وأوراق جلدية على الأغصان العلوية، وضعف الفرع المصاب وخروج ثمار بيضاء لزجة، وموت الأفرع تدريجياً.',
    'causes_description': 'نبات Viscum album يتغذى من الخشب عبر ممصات.',
    'favorable_conditions': 'أشجار مسنة وطيور تنقل البذور.',
    'transmission_method': 'الطيور التي تأكل الثمار وتنقل البذور.',
    'environmental_factors': 'الأشجار الضعيفة.',
    'disease_development': 'تنمو الممصات داخل الخشب وتتضخم مع الزمن.',
    'general_notes': 'تقليم الأفرع المصابة، وإزالة الدبق من أسفل نقطة الاتصال، وإبعاد الطيور.',
    'primary_image_path': '---',
    'is_active': 1,
    'source': 'Amr',
    'created_at': '2026-12-04T00:00:00',
    'updated_at': '2026-12-04T00:00:00',
  },
];

// ===== 3. Medicines (دواء/مبيد) =====
const List<Map<String, Object?>> medicinesSeedData = [
  {
    'id': 'm1',
    'generic_name_ar': 'أوكسي كلوريد النحاس',
    'generic_name_en': 'Copper oxychloride',
    'active_ingredient': 'Copper oxychloride (Cu₂Cl(OH)₃)',
    'trade_name_ar': 'كوبرافيت',
    'trade_name_en': 'Cupravit',
    'manufacturer': 'Bayer (وعدة شركات أخرى)',
    'formulation': 'مسحوق قابل للبلل (WP)',
    'concentration': '50% (نحاس معدني نحو 30–35%)',
    'medicine_type': 'مبيد فطري وبكتيري',
    'mode_of_action': 'تماس متعدد المواقع (FRAC M1): تُطلق أيونات النحاس التي تعطل إنزيمات الجراثيم الفطرية والبكتيريا.',
    'target_pests_or_diseases': 'البياض الزغبي في العنب، اللفحة المتأخرة، تبقع الأوراق البكتيري، التقرح في الحمضيات، عين الطاووس في الزيتون، تجعد أوراق الخوخ، اللفحة النارية (وقائياً).',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage_information': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'safety_precautions': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 0–14 يوماً حسب المحصول؛ التزم بما هو مكتوب على الملصق.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أقدم المبيدات الفطرية والبكتيرية وأوسعها استخداماً، ويُسمح به في الزراعة العضوية بحدود في بعض الدول. طبيعة العمل: مبيد فطري وبكتيري وقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm2',
    'generic_name_ar': 'هيدروكسيد النحاس',
    'generic_name_en': 'Copper hydroxide',
    'active_ingredient': 'Copper hydroxide (Cu(OH)₂)',
    'trade_name_ar': 'كوسايد',
    'trade_name_en': 'Kocide',
    'manufacturer': 'Certis Belchim / UPL (حسب المنطقة)',
    'formulation': 'حبيبات قابلة للتشتت (WG) / WP',
    'concentration': '77% WP أو 53.8% DF',
    'medicine_type': 'مبيد فطري وبكتيري',
    'mode_of_action': 'تماس متعدد المواقع (FRAC M1): أيونات النحاس تثبط الإنزيمات.',
    'target_pests_or_diseases': 'تقرح الحمضيات البكتيري، تبقع الطماطم والفلفل البكتيري، البياض الزغبي، اللفحة المتأخرة، لفحة الجوز، درن الزيتون، التقرح البكتيري في الفاكهة الحجرية.',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage_information': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'safety_precautions': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 0–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'نحاس بتركيز عالٍ وجسيمات دقيقة يلتصق جيداً بالأوراق، ويتحمل المطر نسبياً. طبيعة العمل: مبيد فطري وبكتيري وقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm3',
    'generic_name_ar': 'مانكوزيب',
    'generic_name_en': 'Mancozeb',
    'active_ingredient': 'Mancozeb (مركب ثنائي ثيوكربامات من المنغنيز والزنك)',
    'trade_name_ar': 'ديثان إم-45',
    'trade_name_en': 'Dithane M-45',
    'manufacturer': 'Corteva Agriscience (وشركات أخرى)',
    'formulation': 'مسحوق قابل للبلل (WP) / حبيبات (WG)',
    'concentration': '80% WP',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': 'تماس متعدد المواقع (FRAC M3): يتفاعل مع مجموعات السلفهيدريل في إنزيمات الفطر.',
    'target_pests_or_diseases': 'اللفحة المتأخرة والمبكرة، البياض الزغبي، الصدأ في الحبوب والفول، جرب التفاح، التبقع السبتوري والتبقع في الأوراق.',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage_information': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'safety_precautions': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 7–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد فطري قديم واسع الطيف قليل ظهور المقاومة، يُستخدم غالباً مخلوطاً مع مبيدات جهازية. طبيعة العمل: مبيد فطري وقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm4',
    'generic_name_ar': 'كلوروثالونيل',
    'generic_name_en': 'Chlorothalonil',
    'active_ingredient': 'Chlorothalonil',
    'trade_name_ar': 'برافو',
    'trade_name_en': 'Bravo',
    'manufacturer': 'Syngenta',
    'formulation': 'معلق مركز (SC) أو WP',
    'concentration': '720 جم/لتر SC أو 75% WP',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': 'تماس متعدد المواقع (FRAC M5): يعطل إنزيمات مهمة في التنفس.',
    'target_pests_or_diseases': 'اللفحة المبكرة والمتأخرة، التبقع السبتوري، العفن الرمادي، البياض الزغبي، تبقع الأوراق في الموز، أمراض الأوراق في الفول.',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage_information': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'safety_precautions': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 7–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد وقائي واسع الطيف منخفض خطر المقاومة، شائع في الخضروات والبطاطس والموز. طبيعة العمل: مبيد فطري وقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm5',
    'generic_name_ar': 'ميتالاكسيل-م + مانكوزيب',
    'generic_name_en': 'Metalaxyl-M + Mancozeb',
    'active_ingredient': 'Metalaxyl-M (mefenoxam) + Mancozeb',
    'trade_name_ar': 'ريدوميل جولد إم زد',
    'trade_name_en': 'Ridomil Gold MZ',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '4% ميتالاكسيل-م + 64% مانكوزيب',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': 'ميتالاكسيل-م (FRAC 4): يمنع تخليق RNA الريبوسومي في فطريات البيض؛ مانكوزيب (M3) تماس متعدد المواقع.',
    'target_pests_or_diseases': 'اللفحة المتأخرة، البياض الزغبي في العنب والقرعيات والبصل، سقوط البادرات الناتج عن Pythium.',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage_information': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'safety_precautions': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 7–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مزيج جهازي ووقائي شائع لأمراض الأوموسيتات، ويُنصح بالتناوب مع مبيدات من مجموعات أخرى. طبيعة العمل: مبيد فطري جهازي ووقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm6',
    'generic_name_ar': 'فوسيتيل-ألومنيوم',
    'generic_name_en': 'Fosetyl-aluminium',
    'active_ingredient': 'Fosetyl-aluminium',
    'trade_name_ar': 'أليت',
    'trade_name_en': 'Aliette',
    'manufacturer': 'Bayer',
    'formulation': 'مسحوق قابل للبلل (WP) / حبيبات (WG)',
    'concentration': '80% WP/WG',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC P07): يحفز الدفاع الطبيعي للنبات ويثبط نمو الفطريات البيضية.',
    'target_pests_or_diseases': 'البياض الزغبي في العنب والقرعيات والبصل، عفن الجذور والتاج (Phytophthora)، صمغ الحمضيات، عفن الأفوكادو.',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage_information': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'safety_precautions': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أفضل المبيدات ضد أمراض الأوموسيتات وعفن الجذور، ومناسب لحقن الأشجار. طبيعة العمل: مبيد فطري جهازي (يتحرك في الأعلى والأسفل).',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm7',
    'generic_name_ar': 'ديميثومورف',
    'generic_name_en': 'Dimethomorph',
    'active_ingredient': 'Dimethomorph',
    'trade_name_ar': 'فوروم',
    'trade_name_en': 'Forum',
    'manufacturer': 'BASF',
    'formulation': 'حبيبات (WG) / WP',
    'concentration': '50% WG/WP أو 150 جم/لتر SC',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 40): يثبط تخليق جدار الخلية في الفطريات البيضية.',
    'target_pests_or_diseases': 'البياض الزغبي في العنب والقرعيات والبصل، اللفحة المتأخرة.',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage_information': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'safety_precautions': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 3–21 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد جهازي انتقائي ضد الفطريات البيضية، ويُستخدم غالباً في تركيبات مع مانكوزيب أو النحاس. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm8',
    'generic_name_ar': 'بروباموكارب',
    'generic_name_en': 'Propamocarb hydrochloride',
    'active_ingredient': 'Propamocarb hydrochloride',
    'trade_name_ar': 'بريفيكور إن',
    'trade_name_en': 'Previcur N',
    'manufacturer': 'Bayer',
    'formulation': 'محلول قابل للذوبان (SL)',
    'concentration': '722 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 28): يثبط تخليق الأحماض الدهنية والفوسفوليبيدات في الفطريات البيضية.',
    'target_pests_or_diseases': 'سقوط البادرات الناتج عن Pythium، عفن الجذور، البياض الزغبي في الخيار والخضروات المحمية.',
    'application_method': 'سقي تربة أو غمر جذور الشتلات أو رش ورقي.',
    'dosage_information': '2–3 مل/لتر ماء للسقي أو غمر الشتلات؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً عند الحاجة.',
    'safety_precautions': 'منخفض السمية نسبياً، ويهيّج العين، وينبغي تجنب الإفراط الذي قد يؤثر على نمو الشتلات.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 3–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد مهم للمشاتل والزراعة المحمية لمكافحة أمراض التربة الفطرية البيضية. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm9',
    'generic_name_ar': 'أزوكسيستروبين',
    'generic_name_en': 'Azoxystrobin',
    'active_ingredient': 'Azoxystrobin',
    'trade_name_ar': 'أميستار',
    'trade_name_en': 'Amistar',
    'manufacturer': 'Syngenta',
    'formulation': 'معلق مركز (SC)',
    'concentration': '250 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 11) QoI: يثبط التنفس الميتوكوندري في موقع Qo للسيتوكروم bc1.',
    'target_pests_or_diseases': 'صدأ القمح، البياض الدقيقي والزغبي، اللفحة المبكرة، لفحة الأرز، الأنثراكنوز، الجرب، تبقع الأوراق في الموز.',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage_information': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'safety_precautions': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 1–14 يوماً (الحبوب حتى 35 يوماً حسب مرحلة النمو).',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أشهر مبيدات الستروبيلورين، واسع الطيف ويؤثر على أربع فئات فطرية. طبيعة العمل: مبيد فطري جهازي (انتقال عبر النسيج الورقي).',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm10',
    'generic_name_ar': 'بيراكلوستروبين',
    'generic_name_en': 'Pyraclostrobin',
    'active_ingredient': 'Pyraclostrobin',
    'trade_name_ar': 'كابريو',
    'trade_name_en': 'Cabrio',
    'manufacturer': 'BASF',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '250 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 11) QoI: يثبط التنفس الميتوكوندري.',
    'target_pests_or_diseases': 'الصدأ، البياض الدقيقي والزغبي، اللفحة المبكرة، الجرب، الأنثراكنوز، التبقع في الذرة والشعير.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'safety_precautions': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 0–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد ستروبيلوريني قوي، ويُباع أيضاً في مزيج مع بوسكاليد (سيجنوم). طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm11',
    'generic_name_ar': 'تريفلوكسيستروبين',
    'generic_name_en': 'Trifloxystrobin',
    'active_ingredient': 'Trifloxystrobin',
    'trade_name_ar': 'فلنت',
    'trade_name_en': 'Flint',
    'manufacturer': 'Bayer',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '50%',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 11) QoI: يثبط التنفس الميتوكوندري.',
    'target_pests_or_diseases': 'الجرب في التفاح والكمثرى، البياض الدقيقي والزغبي، أمراض أوراق الحبوب، الأنثراكنوز.',
    'application_method': 'رش ورقي وقائي.',
    'dosage_information': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد الرشات.',
    'safety_precautions': 'سام للأسماك والكائنات المائية، وقد يهيّج الجلد.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من مبيدات الستروبيلورين التي تلتصق جيداً بالأوراق وتقاوم المطر. طبيعة العمل: مبيد فطري شبه جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm12',
    'generic_name_ar': 'تيبوكونازول',
    'generic_name_en': 'Tebuconazole',
    'active_ingredient': 'Tebuconazole',
    'trade_name_ar': 'فوليكور',
    'trade_name_en': 'Folicur',
    'manufacturer': 'Bayer',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '250 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 3) DMI: يثبط إنزيم C14-demethylase في تخليق الإرغوستيرول.',
    'target_pests_or_diseases': 'الصدأ الأصفر والبني والأسود في القمح، البياض الدقيقي، الفوزاريوم في السنابل، التفحم، لفحة الأوراق.',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage_information': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'safety_precautions': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 14–35 يوماً حسب المحصول والمرحلة.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أكثر مبيدات التريازول استخداماً في الحبوب والبقوليات والفاكهة. طبيعة العمل: مبيد فطري جهازي علاجي ووقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm13',
    'generic_name_ar': 'ديفينوكونازول',
    'generic_name_en': 'Difenoconazole',
    'active_ingredient': 'Difenoconazole',
    'trade_name_ar': 'سكور',
    'trade_name_en': 'Score',
    'manufacturer': 'Syngenta',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '250 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 3) DMI: يثبط تخليق الإرغوستيرول.',
    'target_pests_or_diseases': 'اللفحة المبكرة، البياض الدقيقي، جرب التفاح، التبقع السركوسبوري، أنثراكنوز، الصدأ.',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage_information': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'safety_precautions': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–28 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد تريازولي واسع الطيف علاجي ووقائي، شائع في الخضروات والفاكهة. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm14',
    'generic_name_ar': 'بروبيكونازول',
    'generic_name_en': 'Propiconazole',
    'active_ingredient': 'Propiconazole',
    'trade_name_ar': 'تيلت',
    'trade_name_en': 'Tilt',
    'manufacturer': 'Syngenta',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '250 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 3) DMI: يثبط تخليق الإرغوستيرول.',
    'target_pests_or_diseases': 'الصدأ والبياض الدقيقي في الحبوب، تبقع الأوراق، التفحم، البياض الدقيقي في العنب.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'safety_precautions': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 30–40 يوماً (الحبوب حسب مرحلة النمو).',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أقدم التريازولات المستعملة في الحبوب لمكافحة الصدأ والبياض. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm15',
    'generic_name_ar': 'الكبريت',
    'generic_name_en': 'Sulfur',
    'active_ingredient': 'Elemental sulfur (S)',
    'trade_name_ar': 'ثيوفيت جت',
    'trade_name_en': 'Thiovit Jet',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات قابلة للتشتت (WG) / مسحوق قابل للبلل (WP)',
    'concentration': '80% WG',
    'medicine_type': 'مبيد فطري وأكاروسي',
    'mode_of_action': 'تماس متعدد المواقع (FRAC M2): يُختزل إلى كبريتيد الهيدروجين السام للجراثيم.',
    'target_pests_or_diseases': 'البياض الدقيقي في العنب والقرعيات والطماطم والتفاح، وبعض الأكاروسات (الصدأ الأكاروسي).',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage_information': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'safety_precautions': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 0–7 أيام.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أقدم المبيدات، ويُسمح به في الزراعة العضوية، ويستخدم أيضاً لمكافحة الأكاروسات. طبيعة العمل: مبيد فطري وأكاروسي وقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm16',
    'generic_name_ar': 'ثيوفانات-ميثيل',
    'generic_name_en': 'Thiophanate-methyl',
    'active_ingredient': 'Thiophanate-methyl',
    'trade_name_ar': 'توبسين إم',
    'trade_name_en': 'Topsin-M',
    'manufacturer': 'Nippon Soda / UPL',
    'formulation': 'مسحوق قابل للبلل (WP)',
    'concentration': '70%',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 1): يتحول إلى كاربندازيم ويثبط تجمع التيوبيولين في الانقسام الخيطي.',
    'target_pests_or_diseases': 'العفن الرمادي، البياض الدقيقي، الجرب، الذبول الفيوزاريومي (معاملة تربة)، عفن الجذور في المشاتل.',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage_information': '0.7–1.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يُكرر بشكل مستمر بسبب سرعة ظهور المقاومة.',
    'safety_precautions': 'قد يسبب تحسساً، ويُشتبه بكونه مسرطناً محتملاً عند التعرض الطويل، ويضر بالكائنات المائية.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 1–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد جهازي واسع الطيف، يتحول داخل النبات إلى كاربندازيم. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm17',
    'generic_name_ar': 'إيبروديون',
    'generic_name_en': 'Iprodione',
    'active_ingredient': 'Iprodione',
    'trade_name_ar': 'روفرال',
    'trade_name_en': 'Rovral',
    'manufacturer': 'BASF',
    'formulation': 'معلق مركز (SC) / WP',
    'concentration': '500 جم/لتر SC',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 2): يثبط ناقل البروتين كيناز في الفطر.',
    'target_pests_or_diseases': 'العفن الرمادي (Botrytis)، العفن الأبيض (Sclerotinia)، التبقع بـ Alternaria، عفن الثمار بعد الحصاد.',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage_information': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'safety_precautions': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد مهم ضد العفن الرمادي والأبيض، ويُنصح بالتناوب مع مجموعات أخرى. طبيعة العمل: مبيد فطري تماسي وجهازي محدود.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm18',
    'generic_name_ar': 'سيبروديونيل + فلوديوكسونيل',
    'generic_name_en': 'Cyprodinil + Fludioxonil',
    'active_ingredient': 'Cyprodinil + Fludioxonil',
    'trade_name_ar': 'سويتش',
    'trade_name_en': 'Switch',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '37.5% + 25% (62.5 WG)',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': 'سيبروديونيل (FRAC 9): يثبط تخليق الميثيونين؛ فلوديوكسونيل (FRAC 12): يؤثر على إشارات الأسمولية.',
    'target_pests_or_diseases': 'العفن الرمادي في الفراولة والعنب والخضروات، العفن في الفاكهة الحجرية.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'safety_precautions': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مزيج مهم لمكافحة العفن الرمادي، ويحتاج لإدارة المقاومة. طبيعة العمل: مبيد فطري جهازي وتماسي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm19',
    'generic_name_ar': 'بوسكاليد',
    'generic_name_en': 'Boscalid (in Signum with Pyraclostrobin)',
    'active_ingredient': 'Boscalid + Pyraclostrobin',
    'trade_name_ar': 'سيجنوم',
    'trade_name_en': 'Signum',
    'manufacturer': 'BASF',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '26.7% بوسكاليد + 6.7% بيراكلوستروبين',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': 'بوسكاليد (FRAC 7) SDHI: يثبط نازعة هيدروجين السكسينات؛ بيراكلوستروبين (FRAC 11) QoI.',
    'target_pests_or_diseases': 'العفن الرمادي، العفن الأبيض، التبقع، البياض الدقيقي، اللفحة المبكرة.',
    'application_method': 'رش ورقي.',
    'dosage_information': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'safety_precautions': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مزيج لمجموعتين مختلفتين لمكافحة أوسع ولتأخير المقاومة. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm20',
    'generic_name_ar': 'تريسيكلازول',
    'generic_name_en': 'Tricyclazole',
    'active_ingredient': 'Tricyclazole',
    'trade_name_ar': 'بيم',
    'trade_name_en': 'Beam',
    'manufacturer': 'Corteva Agriscience',
    'formulation': 'مسحوق قابل للبلل (WP)',
    'concentration': '75%',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 16.1) MBI-R: يثبط تخليق الميلانين في فطر لفحة الأرز.',
    'target_pests_or_diseases': 'لفحة الأرز (البلاست) على الأوراق وعنق السنبلة.',
    'application_method': 'رش ورقي أو معاملة شتلات.',
    'dosage_information': '0.3–0.6 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً أثناء الظروف المناسبة للمرض.',
    'safety_precautions': 'سام للأسماك، ويهيّج العين، وتجنب التصريف في المياه المفتوحة.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 14–30 يوماً حسب الملصق.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'المبيد الرئيسي ضد لفحة الأرز، مخصص للأرز بالدرجة الأولى. طبيعة العمل: مبيد فطري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm21',
    'generic_name_ar': 'إيمازاليل',
    'generic_name_en': 'Imazalil (Enilconazole)',
    'active_ingredient': 'Imazalil',
    'trade_name_ar': 'فونغافلور',
    'trade_name_en': 'Fungaflor',
    'manufacturer': 'Janssen / Nufarm',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '500 جم/لتر',
    'medicine_type': 'مبيد فطري',
    'mode_of_action': '(FRAC 3) DMI: يثبط تخليق الإرغوستيرول.',
    'target_pests_or_diseases': 'العفن الأخضر والأزرق في الحمضيات، عفن ثمار التفاح والموز بعد الحصاد.',
    'application_method': 'غمر الثمار أو رش في خط التعبئة أو تغليف شمع.',
    'dosage_information': '0.5–1 مل/لتر ماء (500–1000 جزء في المليون)؛ راجع الملصق.',
    'application_interval': 'معاملة مرة واحدة بعد الحصاد.',
    'safety_precautions': 'يُشتبه بتأثيره على الغدد الصماء، ويجب التخلص من مياه الغمر بشكل آمن، ويُتجنب تعريض الأسماك والمياه له.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'لا ينطبق (استعمال بعد الحصاد)، ويجب مراعاة الحد الأقصى لمتبقيات المبيد.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'أكثر المبيدات استخداماً في مصانع تعبئة الحمضيات لتقليل العفن في التخزين والتصدير. طبيعة العمل: مبيد فطري لما بعد الحصاد.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm22',
    'generic_name_ar': 'كاسوغاميسين',
    'generic_name_en': 'Kasugamycin',
    'active_ingredient': 'Kasugamycin',
    'trade_name_ar': 'كاسومين',
    'trade_name_en': 'Kasumin',
    'manufacturer': 'Hokko Chemical',
    'formulation': 'محلول (SL)',
    'concentration': '2%',
    'medicine_type': 'مبيد بكتيري وفطري',
    'mode_of_action': '(FRAC 24): يثبط تخليق البروتين عبر الارتباط بالريبوسوم 30S.',
    'target_pests_or_diseases': 'لفحة الأرز البكتيرية والفطرية، اللفحة النارية، لفحة الجوز، التبقع البكتيري.',
    'application_method': 'رش ورقي.',
    'dosage_information': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'safety_precautions': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 7–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مضاد حيوي زراعي مهم في آسيا، ويكاد ينعدم تسجيله في الاتحاد الأوروبي. طبيعة العمل: مبيد بكتيري وفطري جهازي (مضاد حيوي).',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm23',
    'generic_name_ar': 'ستربتومايسين',
    'generic_name_en': 'Streptomycin sulfate',
    'active_ingredient': 'Streptomycin sulfate',
    'trade_name_ar': 'أغري-مايسين',
    'trade_name_en': 'Agri-Mycin',
    'manufacturer': 'Nufarm (وشركات أخرى)',
    'formulation': 'مسحوق قابل للذوبان (SP/WP)',
    'concentration': '17–20%',
    'medicine_type': 'مبيد بكتيري',
    'mode_of_action': 'يثبط تخليق البروتين بالارتباط بالريبوسوم 30S في البكتيريا.',
    'target_pests_or_diseases': 'اللفحة النارية في التفاح والكمثرى، لفحة الجوز، التبقع البكتيري في الطماطم والفلفل.',
    'application_method': 'رش ورقي أثناء الإزهار.',
    'dosage_information': '100–200 جزء في المليون (نحو 0.6–1.2 جم/لتر لمنتج 17%)؛ راجع الملصق.',
    'application_interval': 'كل 3–5 أيام أثناء الإزهار الرطب، وبحد أقصى 3–4 مرات.',
    'safety_precautions': 'يُحظر أو يُقيّد في كثير من الدول لخطر مقاومة المضادات الحيوية؛ ويسبب تحسساً، ويُمنع على من لديه حساسية من الأمينوغليكوزيدات.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 30–50 يوماً (التفاح والكمثرى) حسب الملصق.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أقدم الوسائل لمكافحة اللفحة النارية، ولا يزال محدود الاستعمال تنظيمياً. طبيعة العمل: مبيد بكتيري (مضاد حيوي).',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm24',
    'generic_name_ar': 'ترايكوديرما هارزيانوم',
    'generic_name_en': 'Trichoderma harzianum',
    'active_ingredient': 'Trichoderma harzianum (فطر مفيد)',
    'trade_name_ar': 'تريانوم',
    'trade_name_en': 'Trianum',
    'manufacturer': 'Koppert',
    'formulation': 'مسحوق قابل للبلل (WP)',
    'concentration': '≥ 10⁷–10⁹ وحدة تكوين مستعمرة/جم',
    'medicine_type': 'مبيد حيوي',
    'mode_of_action': 'مضاد حيوي (BM02)/تطفل فطري، منافسة وإنتاج إنزيمات، ويحفز مقاومة النبات.',
    'target_pests_or_diseases': 'الذبول الفيوزاريومي، عفن الجذور، سقوط البادرات (Pythium/Rhizoctonia)، العفن الأبيض، العفن الرمادي.',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage_information': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'safety_precautions': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
    'protective_equipment': 'قناع غبار وقفازات ونظارات واقية.',
    'pre_harvest_interval': 'لا ينطبق (0 أيام).',
    'storage_conditions': 'في مكان بارد (4–15°م) بعيداً عن الشمس والحرارة، وتُستعمل قبل انتهاء الصلاحية لأنها كائنات حية.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'عامل مكافحة حيوية يُنصح به في الزراعة العضوية والمتكاملة، ويعمل أفضل وقائياً. طبيعة العمل: مبيد حيوي فطري.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm25',
    'generic_name_ar': 'باسيلس سبتلس',
    'generic_name_en': 'Bacillus subtilis',
    'active_ingredient': 'Bacillus subtilis QST 713',
    'trade_name_ar': 'سيرينيد',
    'trade_name_en': 'Serenade',
    'manufacturer': 'Bayer',
    'formulation': 'معلق مركز (SC)',
    'concentration': '1.34% (≥ 1×10⁹ cfu/جم)',
    'medicine_type': 'مبيد حيوي',
    'mode_of_action': '(FRAC BM02): ينتج مضادات حيوية ويحفز مقاومة النبات ويتنافس مع الفطريات.',
    'target_pests_or_diseases': 'البياض الدقيقي، العفن الرمادي، التبقع البكتيري، اللفحة المبكرة، الأنثراكنوز.',
    'application_method': 'رش ورقي.',
    'dosage_information': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'safety_precautions': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
    'protective_equipment': 'قناع غبار وقفازات ونظارات.',
    'pre_harvest_interval': 'لا ينطبق (0 أيام).',
    'storage_conditions': 'في مكان بارد (4–15°م) بعيداً عن الشمس والحرارة، وتُستعمل قبل انتهاء الصلاحية لأنها كائنات حية.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد حيوي مسموح في الزراعة العضوية، أكثر فعالية وقائياً. طبيعة العمل: مبيد حيوي فطري وبكتيري.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm26',
    'generic_name_ar': 'إيميداكلوبريد',
    'generic_name_en': 'Imidacloprid',
    'active_ingredient': 'Imidacloprid',
    'trade_name_ar': 'كونفيدور',
    'trade_name_en': 'Confidor',
    'manufacturer': 'Bayer',
    'formulation': 'معلق مركز (SC)',
    'concentration': '350 جم/لتر',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 4A) نيونيكوتينويد: مضاد لمستقبلات الأسيتيل كولين النيكوتينية في الحشرات.',
    'target_pests_or_diseases': 'الذبابة البيضاء (ناقل TYLCV)، المن، حفار الأوراق، التربس، بق الحمضيات وسيلا.',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage_information': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'safety_precautions': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 7–21 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أكثر المبيدات الجهازية الحشرية استخداماً عالمياً، وتظهر مقاومة في الذبابة البيضاء. طبيعة العمل: مبيد حشري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm27',
    'generic_name_ar': 'ثياميثوكسام',
    'generic_name_en': 'Thiamethoxam',
    'active_ingredient': 'Thiamethoxam',
    'trade_name_ar': 'أكتارا',
    'trade_name_en': 'Actara',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '25%',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 4A) نيونيكوتينويد.',
    'target_pests_or_diseases': 'الذبابة البيضاء، المن، التربس، حفار أوراق الحمضيات، سيلا.',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage_information': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'safety_precautions': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–21 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد جهازي سريع الأثر، ويحتاج إدارة مقاومة وتناوب. طبيعة العمل: مبيد حشري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm28',
    'generic_name_ar': 'أسيتامبريد',
    'generic_name_en': 'Acetamiprid',
    'active_ingredient': 'Acetamiprid',
    'trade_name_ar': 'موسبيلان',
    'trade_name_en': 'Mospilan',
    'manufacturer': 'Nippon Soda',
    'formulation': 'مسحوق قابل للذوبان (SP)',
    'concentration': '20%',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 4A) نيونيكوتينويد.',
    'target_pests_or_diseases': 'المن، الذبابة البيضاء، حشرات القطن، التربس، بعض الخنافس.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.1–0.25 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'safety_precautions': 'أقل سمية للنحل من بعض النيونيكوتينويدات لكنه ما زال ضاراً، ويُمنع الرش أثناء الإزهار.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد جهازي ويستخدم في دورات مكافحة المن والذبابة البيضاء. طبيعة العمل: مبيد حشري جهازي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm29',
    'generic_name_ar': 'فلونيكاميد',
    'generic_name_en': 'Flonicamid',
    'active_ingredient': 'Flonicamid',
    'trade_name_ar': 'تيبيكي',
    'trade_name_en': 'Teppeki',
    'manufacturer': 'ISK / FMC',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '50%',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 29): يمنع تغذية الحشرات ماصة العصارة.',
    'target_pests_or_diseases': 'المن، الذبابة البيضاء (جزئياً)، بعض البق.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'safety_precautions': 'آمن نسبياً للنحل والمفترسات، ويهيّج العين قليلاً.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد انتقائي للمن ويصلح في برامج المكافحة المتكاملة. طبيعة العمل: مبيد حشري جهازي انتقائي للمن.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm30',
    'generic_name_ar': 'بيريميكارب',
    'generic_name_en': 'Pirimicarb',
    'active_ingredient': 'Pirimicarb',
    'trade_name_ar': 'بيريمور',
    'trade_name_en': 'Pirimor',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات قابلة للتشتت (WG)',
    'concentration': '50%',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 1A) كربامات: يثبط أستيل كولين استراز.',
    'target_pests_or_diseases': 'المن (الخوخ والبطاطس والحبوب) وناقلات الفيروسات.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'safety_precautions': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد انتقائي للمن وآمن نسبياً على المفترسات. طبيعة العمل: مبيد حشري انتقائي للمن.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm31',
    'generic_name_ar': 'سبينوساد',
    'generic_name_en': 'Spinosad',
    'active_ingredient': 'Spinosad',
    'trade_name_ar': 'تريسر',
    'trade_name_en': 'Tracer',
    'manufacturer': 'Corteva Agriscience',
    'formulation': 'معلق مركز (SC)',
    'concentration': '240 جم/لتر',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 5): ينشط مستقبلات الأسيتيل كولين النيكوتينية بطريقة مختلفة.',
    'target_pests_or_diseases': 'التربس، دودة ورق القطن، حفارات الأوراق، ذبابة الفاكهة (طعوم)، دودة الثمار.',
    'application_method': 'رش ورقي أو طعوم.',
    'dosage_information': '0.2–0.4 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام، ويُنوّع مع مجموعات أخرى.',
    'safety_precautions': 'سام جداً للنحل عند الرش المبلل، ولا يُرش أثناء الإزهار؛ ضار بالأسماك.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 1–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد حشري متخمر من بكتيريا Saccharopolyspora spinosa، ويُسمح به في الزراعة العضوية. طبيعة العمل: مبيد حشري ومن أصل بيولوجي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm32',
    'generic_name_ar': 'أبامكتين',
    'generic_name_en': 'Abamectin',
    'active_ingredient': 'Abamectin',
    'trade_name_ar': 'فيرتيمك',
    'trade_name_en': 'Vertimec',
    'manufacturer': 'Syngenta',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '18 جم/لتر (1.8%)',
    'medicine_type': 'مبيد حشري وأكاروسي',
    'mode_of_action': '(IRAC 6): يفتح قنوات الكلوريد المعتمدة على الجلوتامات.',
    'target_pests_or_diseases': 'العنكبوت الأحمر، حفار الأوراق، التربس، بيض ديدان، نيماتودا تعقد الجذور (جزئياً).',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'safety_precautions': 'سام جداً للأسماك والنحل، وسام عصبي للإنسان بجرعات عالية.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد أكاروسي حشري واسع الاستعمال في الخضروات والحمضيات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm33',
    'generic_name_ar': 'إيمامكتين بنزوات',
    'generic_name_en': 'Emamectin benzoate',
    'active_ingredient': 'Emamectin benzoate',
    'trade_name_ar': 'بروكليم',
    'trade_name_en': 'Proclaim',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات قابلة للذوبان (SG)',
    'concentration': '5%',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 6): يفتح قنوات الكلوريد.',
    'target_pests_or_diseases': 'دودة ورق القطن، حفار ثمار الطماطم (التوتا)، دودة الثمار، الذبابة البيضاء (جزئياً).',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.15–0.3 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام.',
    'safety_precautions': 'سام جداً للأسماك والنحل، ويؤثر على الجهاز العصبي بجرعات عالية.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أكثر مبيدات يرقات الفراشات فعالية، ويُناوب مع مجموعات أخرى.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm34',
    'generic_name_ar': 'كلورانترانيليبرول',
    'generic_name_en': 'Chlorantraniliprole',
    'active_ingredient': 'Chlorantraniliprole',
    'trade_name_ar': 'كوراجين',
    'trade_name_en': 'Coragen',
    'manufacturer': 'FMC',
    'formulation': 'معلق مركز (SC)',
    'concentration': '200 جم/لتر',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 28): ينشط مستقبلات الريانودين فتتحرر كمية كبيرة من الكالسيوم.',
    'target_pests_or_diseases': 'التوتا أبسلوتا، دودة القطن، ثاقبة الذرة، دودة التفاح.',
    'application_method': 'رش ورقي أو سقي تربة.',
    'dosage_information': '0.15–0.25 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'safety_precautions': 'سام للأسماك والنحل بدرجة معتدلة، ويُنصح بمنع الدخول بعد الرش حسب الملصق.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 1–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد حديث انتقائي ليرقات الفراشات وآمن نسبياً للمفترسات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm35',
    'generic_name_ar': 'باسيلس ثورينجينسيس',
    'generic_name_en': 'Bacillus thuringiensis (kurstaki)',
    'active_ingredient': 'Bacillus thuringiensis subsp. kurstaki',
    'trade_name_ar': 'ديبل',
    'trade_name_en': 'Dipel',
    'manufacturer': 'Valent BioSciences',
    'formulation': 'مسحوق قابل للبلل (WP)',
    'concentration': '32,000 وحدة دولية/ملجم',
    'medicine_type': 'مبيد حيوي',
    'mode_of_action': '(IRAC 11A): بروتينات Cry تثقب أمعاء اليرقات.',
    'target_pests_or_diseases': 'يرقات الفراشات: دودة ورق القطن، دودة الكرنب، التوتا، دودة الثمار.',
    'application_method': 'رش ورقي مغطياً الأوراق، ويُفضل مساءً.',
    'dosage_information': '0.5–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–7 أيام.',
    'safety_precautions': 'آمن للإنسان والنحل والمفترسات، لكنه يتحلل بالشمس.',
    'protective_equipment': 'قناع غبار وقفازات.',
    'pre_harvest_interval': 'لا ينطبق (0–1 يوم).',
    'storage_conditions': 'في مكان بارد (4–15°م) بعيداً عن الشمس والحرارة، وتُستعمل قبل انتهاء الصلاحية لأنها كائنات حية.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد حيوي مسموح في الزراعة العضوية، ويؤثر على اليرقات التي تتغذى به فقط. طبيعة العمل: مبيد حيوي حشري.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm36',
    'generic_name_ar': 'دلتامثرين',
    'generic_name_en': 'Deltamethrin',
    'active_ingredient': 'Deltamethrin',
    'trade_name_ar': 'ديسيس',
    'trade_name_en': 'Decis',
    'manufacturer': 'Bayer',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '25 جم/لتر (2.5%)',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 3A) بيريثرويد: يبقي قنوات الصوديوم مفتوحة.',
    'target_pests_or_diseases': 'يرقات الفراشات، المن، الذبابة البيضاء (جزئياً)، الخنافس، ذبابة الفاكهة.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.3–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'safety_precautions': 'سام جداً للنحل والأسماك، ويهيّج الجلد (وخز)، ويقتل المفترسات.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد بيريثرويدي سريع المفعول، لكن يُنصح بتجنبه في المكافحة المتكاملة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm37',
    'generic_name_ar': 'لامبدا سيهالوثرين',
    'generic_name_en': 'Lambda-cyhalothrin',
    'active_ingredient': 'Lambda-cyhalothrin',
    'trade_name_ar': 'كاراتيه زيون',
    'trade_name_en': 'Karate Zeon',
    'manufacturer': 'Syngenta',
    'formulation': 'معلق كبسولات (CS)',
    'concentration': '50 جم/لتر (5%)',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 3A) بيريثرويد.',
    'target_pests_or_diseases': 'يرقات الفراشات، المن، ثاقبات الذرة والقطن، الخنافس، البق.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.1–0.3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'safety_precautions': 'سام جداً للنحل والأسماك، ويهيّج الجلد والعين.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'بيريثرويد ثابت على الأوراق ويقاوم المطر نسبياً.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm38',
    'generic_name_ar': 'سبيروتيترامات',
    'generic_name_en': 'Spirotetramat',
    'active_ingredient': 'Spirotetramat',
    'trade_name_ar': 'موفينتو',
    'trade_name_en': 'Movento',
    'manufacturer': 'Bayer',
    'formulation': 'معلق زيتي (OD)',
    'concentration': '150 جم/لتر',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC 23): يثبط تخليق الدهون (ACC).',
    'target_pests_or_diseases': 'البق الدقيقي، المن، سيلا، الذبابة البيضاء (الأطوار غير الكاملة)، الحشرات القشرية.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'safety_precautions': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 3–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد جهازي ينتقل في الخشب واللحاء، ويفيد ضد الحشرات المخفية. طبيعة العمل: مبيد حشري جهازي ثنائي الاتجاه.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm39',
    'generic_name_ar': 'بيريبروكسيفين',
    'generic_name_en': 'Pyriproxyfen',
    'active_ingredient': 'Pyriproxyfen',
    'trade_name_ar': 'أدميرال',
    'trade_name_en': 'Admiral',
    'manufacturer': 'Sumitomo Chemical',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '100 جم/لتر (10%)',
    'medicine_type': 'منظم نمو حشري',
    'mode_of_action': '(IRAC 7C): يقلد هرمون الشباب ويمنع نمو الحوريات وفقس البيض.',
    'target_pests_or_diseases': 'الذبابة البيضاء، الحشرات القشرية، البق الدقيقي، سيلا.',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.5–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'safety_precautions': 'سام للأسماك والكائنات المائية، وآمن نسبياً للبالغين من الحشرات النافعة.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 7–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'منظم نمو يعمل ببطء، ويُستخدم عادة مع مبيد يقتل البالغين.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm40',
    'generic_name_ar': 'سبيروميسيفين',
    'generic_name_en': 'Spiromesifen',
    'active_ingredient': 'Spiromesifen',
    'trade_name_ar': 'أوبيرون',
    'trade_name_en': 'Oberon',
    'manufacturer': 'Bayer',
    'formulation': 'معلق مركز (SC)',
    'concentration': '240 جم/لتر',
    'medicine_type': 'مبيد حشري وأكاروسي',
    'mode_of_action': '(IRAC 23): يثبط تخليق الدهون (ACC).',
    'target_pests_or_diseases': 'العنكبوت الأحمر، الذبابة البيضاء (الأطوار غير الكاملة).',
    'application_method': 'رش ورقي.',
    'dosage_information': '0.4–0.6 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'safety_precautions': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 1–7 أيام حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد مهم لمكافحة العنكبوت الأحمر والذبابة البيضاء. طبيعة العمل: مبيد أكاروسي وحشري.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm41',
    'generic_name_ar': 'فلوبيرام',
    'generic_name_en': 'Fluopyram',
    'active_ingredient': 'Fluopyram',
    'trade_name_ar': 'فيلوم برايم',
    'trade_name_en': 'Velum Prime',
    'manufacturer': 'Bayer',
    'formulation': 'معلق مركز (SC)',
    'concentration': '400 جم/لتر',
    'medicine_type': 'مبيد نيماتودي',
    'mode_of_action': '(FRAC 7) SDHI: يثبط نازعة هيدروجين السكسينات في الميتوكوندريا.',
    'target_pests_or_diseases': 'نيماتودا تعقد الجذور، نيماتودا تقرح الجذور، البياض الدقيقي، العفن الرمادي.',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage_information': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'safety_precautions': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'عادة 7–14 يوماً حسب المحصول.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أحدث المبيدات النيماتودية الانتقائية ويعمل أيضاً كمبيد فطري. طبيعة العمل: مبيد نيماتودي وفطري.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm42',
    'generic_name_ar': 'أزاديراختين',
    'generic_name_en': 'Azadirachtin (Neem extract)',
    'active_ingredient': 'Azadirachtin A',
    'trade_name_ar': 'نيم أزال',
    'trade_name_en': 'NeemAzal',
    'manufacturer': 'Trifolio-M',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '1%',
    'medicine_type': 'مبيد حشري',
    'mode_of_action': '(IRAC UN): يتداخل مع الإكديزون ويثبط التغذية والنمو.',
    'target_pests_or_diseases': 'المن، الذبابة البيضاء، التربس، حفار الأوراق، يرقات الفراشات الصغيرة.',
    'application_method': 'رش ورقي.',
    'dosage_information': '2–3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–7 أيام.',
    'safety_precautions': 'آمن نسبياً للثدييات، لكنه يهيّج العين، وسام للأسماك بتركيزات عالية، ويتحلل بالضوء.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'عادة 0–3 أيام.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد حشري نباتي يُسمح به في الزراعة العضوية، ويحتاج تكراراً. طبيعة العمل: مبيد حشري نباتي المصدر.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm43',
    'generic_name_ar': 'جليفوسات',
    'generic_name_en': 'Glyphosate',
    'active_ingredient': 'Glyphosate (isopropylamine salt)',
    'trade_name_ar': 'راوند أب',
    'trade_name_en': 'Roundup',
    'manufacturer': 'Bayer (Monsanto)',
    'formulation': 'محلول قابل للذوبان (SL)',
    'concentration': '360 جم/لتر',
    'medicine_type': 'مبيد أعشاب',
    'mode_of_action': '(HRAC 9): يثبط EPSP synthase في مسار الشيكيمات.',
    'target_pests_or_diseases': 'الحشائش الحولية والمعمرة قبل الزراعة أو حول الأشجار.',
    'application_method': 'رش على الأعشاب النامية مع تجنب النبات المزروع.',
    'dosage_information': '2–4 لتر/هكتار حسب نوع الحشائش؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الحاجة.',
    'safety_precautions': 'يتلف أي نبات أخضر يتعرض له، ويُشتبه في تصنيفه كمادة مسرطنة محتملة، ويُقيّد في بعض الدول.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'لا ينطبق قبل الزراعة؛ وفي البساتين يراعى الملصق.',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'أكثر مبيدات الأعشاب انتشاراً، يتحلل في التربة بسرعة نسبية. طبيعة العمل: مبيد أعشاب جهازي غير انتقائي.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm44',
    'generic_name_ar': 'بنديميثالين',
    'generic_name_en': 'Pendimethalin',
    'active_ingredient': 'Pendimethalin',
    'trade_name_ar': 'ستومب',
    'trade_name_en': 'Stomp',
    'manufacturer': 'BASF',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '330 جم/لتر',
    'medicine_type': 'مبيد أعشاب',
    'mode_of_action': '(HRAC 3) / K1: يثبط انقسام الخلايا في جذور الأعشاب النامية.',
    'target_pests_or_diseases': 'الحشائش الحولية النجيلية وبعض عريضة الأوراق في الحبوب والبصل والثوم والبطاطس والخضروات.',
    'application_method': 'رش على التربة بعد الزراعة وقبل الإنبات.',
    'dosage_information': '3–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة واحدة في الموسم.',
    'safety_precautions': 'ضار بالأسماك، ويهيّج الجلد والعين، ولا يُستعمل على أراضٍ رملية جداً دون ملصق.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'لا ينطبق (يُطبق عند الزراعة).',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد أعشاب شائع قبل الإنبات في المحاصيل الحولية. طبيعة العمل: مبيد أعشاب انتقائي قبل الإنبات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm45',
    'generic_name_ar': 'كلودينافوب-بروبارجيل',
    'generic_name_en': 'Clodinafop-propargyl',
    'active_ingredient': 'Clodinafop-propargyl',
    'trade_name_ar': 'توبيك',
    'trade_name_en': 'Topik',
    'manufacturer': 'Syngenta',
    'formulation': 'مركز قابل للاستحلاب (EC)',
    'concentration': '240 جم/لتر',
    'medicine_type': 'مبيد أعشاب',
    'mode_of_action': '(HRAC 1): يثبط أسيتيل-CoA كربوكسيليز في النجيليات.',
    'target_pests_or_diseases': 'الأعشاب النجيلية (الزوان، الشوفان البري) في القمح.',
    'application_method': 'رش على الأعشاب النامية في مرحلة 2–4 أوراق.',
    'dosage_information': '0.25–0.4 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة واحدة في الموسم.',
    'safety_precautions': 'سام للأسماك، ويهيّج الجلد والعين، ولا يؤثر على الأعشاب عريضة الأوراق.',
    'protective_equipment': 'قفازات نتريل أو مطاطية، نظارات واقية، قناع تنفس مناسب، ملابس طويلة الأكمام، وجزمة مطاطية؛ ويُغسل الجسم والملابس بعد الرش.',
    'pre_harvest_interval': 'لا ينطبق (قبل مرحلة التفريع المتأخرة).',
    'storage_conditions': 'في العبوة الأصلية المغلقة، بعيداً عن الصقيع والحرارة الشديدة (5–30°م)، وبعيداً عن الأطفال والأغذية؛ ولا يُحفظ مخلوطاً.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'مبيد متخصص لأعشاب القمح النجيلية، ومقاومة بعض الأعشاب موثقة. طبيعة العمل: مبيد أعشاب انتقائي بعد الإنبات (للنجيليات).',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm46',
    'generic_name_ar': 'حديد مخلبي (EDDHA)',
    'generic_name_en': 'Iron chelate (Fe-EDDHA)',
    'active_ingredient': 'Iron EDDHA (Fe 6%)',
    'trade_name_ar': 'سيكوسترين',
    'trade_name_en': 'Sequestrene',
    'manufacturer': 'Syngenta',
    'formulation': 'حبيبات / مسحوق قابل للذوبان',
    'concentration': '6% حديد',
    'medicine_type': 'مغذٍ دقيق (ليس مبيداً)',
    'mode_of_action': 'يوفر الحديد بصورة مخلبية ثابتة في التربة القلوية والكلسية.',
    'target_pests_or_diseases': 'الاصفرار الحديدي (الكلوروزس) في الحمضيات والخوخ والعنب والأفوكادو.',
    'application_method': 'إضافة للتربة أو سقي بالتنقيط.',
    'dosage_information': '30–100 جم/شجرة حسب العمر؛ أو 20–40 كجم/هكتار للخضروات؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'safety_precautions': 'آمن نسبياً، لكن الإفراط يسبب حرق الجذور، ويتلف الأواني المعدنية.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'لا ينطبق (سماد/مغذٍّ).',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'من أفضل مصادر الحديد للأراضي الكلسية القلوية، ويدخل في برامج التسميد.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'm47',
    'generic_name_ar': 'كبريتات الزنك',
    'generic_name_en': 'Zinc sulfate',
    'active_ingredient': 'Zinc sulfate heptahydrate (ZnSO₄·7H₂O)',
    'trade_name_ar': 'كبريتات الزنك',
    'trade_name_en': 'Zinc Sulfate',
    'manufacturer': 'عدة شركات',
    'formulation': 'بلورات / مسحوق قابل للذوبان',
    'concentration': '21–23% زنك',
    'medicine_type': 'مغذٍ دقيق (ليس مبيداً)',
    'mode_of_action': 'يوفر الزنك الضروري لتخليق الأوكسينات والإنزيمات.',
    'target_pests_or_diseases': 'نقص الزنك (التبرقش والوردية) في الحمضيات والخوخ والتفاح والذرة والأرز.',
    'application_method': 'رش ورقي أو إضافة للتربة.',
    'dosage_information': 'رشاً 2–4 جم/لتر؛ أو 20–40 كجم/هكتار للتربة؛ راجع المصدر.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'safety_precautions': 'قد يحرق الأوراق عند التركيز الزائد، ويهيّج العين والجلد.',
    'protective_equipment': 'قفازات وملابس واقية ونظارات، وقناع تنفس خفيف عند التحضير والرش؛ وتجنب لمس الوجه أثناء العمل.',
    'pre_harvest_interval': 'لا ينطبق (سماد/مغذٍّ).',
    'storage_conditions': 'في العبوة الأصلية المغلقة، في مكان جاف بارد مظلل (5–30°م) جيد التهوية، بعيداً عن الأطفال والأغذية والأعلاف والمياه ومصادر الحرارة.',
    'registration_information': 'غير موحد عالمياً؛ يجب التحقق من تسجيل المادة الفعالة والاسم التجاري لدى الجهة الزراعية الرسمية في بلدك قبل الاستخدام، والتقيد بالمحاصيل المسموحة على الملصق.',
    'description': 'يُستخدم لتصحيح نقص الزنك، ويُنصح بإضافة الجير لمنع حرق الأوراق في الرش.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
];

// ===== 4. Prevention Methods (طريقة وقاية) =====
const List<Map<String, Object?>> preventionMethodsSeedData = [
  {
    'id': 'pr1',
    'name_ar': 'الدورة الزراعية',
    'name_en': 'Crop Rotation',
    'prevention_type': 'زراعية',
    'description': 'تعاقب زراعة محاصيل من عائلات نباتية مختلفة في الحقل نفسه لكسر دورة حياة الممرضات والآفات المتخصصة وتقليل مخزونها في التربة. يُستخدم ضد: الذبول الفيوزاريومي والفيرتسيليومي، العفن الأبيض، الرايزوكتونيا، القدم السوداء في الحبوب، نيماتودا تعقد الجذور وتقرح الجذور والحويصلات، الهالوك، صدأ الفول. المحاصيل المناسبة: القمح والشعير، الطماطم والبطاطس والباذنجان، البصل والثوم، الفول والعدس والحمص، القرعيات، الذرة. المزايا: قليلة التكلفة، وتحسن خصوبة التربة وتقلل المبيدات، وتصلح للزراعة العضوية. القيود: لا تفيد ضد الممرضات الهوائية المنتشرة بالرياح، وتتطلب مساحة وتخطيطاً، ومدة بعض الممرضات في التربة طويلة جداً (مثل العفن الأبيض 8–10 سنوات). مستوى الفعالية: متوسطة إلى عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) تحديد عوائل المرض الرئيسية في الحقل. 2) زراعة محصول غير عائل لمدة 2–4 مواسم (وأطول للأمراض ذات الأجسام الحجرية). 3) إدخال بقوليات أو نجيليات حسب المرض. 4) تجنب الزراعة المتتالية لمحاصيل العائلة الباذنجانية أو القرعية.',
    'recommended_timing': 'قبل كل موسم زراعي في خطة طويلة المدى.',
    'frequency': 'مرة كل موسم زراعي ضمن خطة دورة من 2–4 سنوات (وأطول للأمراض ذات الأجسام الحجرية مثل العفن الأبيض).',
    'precautions': 'تجنب أن يكون المحصول التالي من العائلة نفسها أو عائلاً بديلاً للمرض. ملاحظة: فاعلية الدورة تختلف بحسب عمر بقاء الممرض في التربة؛ تُستخدم مع وسائل أخرى.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr2',
    'name_ar': 'الأصناف المقاومة والمتحملة',
    'name_en': 'Use of Resistant Varieties',
    'prevention_type': 'وراثية (أصناف وأصول)',
    'description': 'زراعة أصناف تحمل جينات مقاومة أو تحمل لأمراض محددة، وهي من أرخص وأكثر وسائل الوقاية استدامة. يُستخدم ضد: الصدأ في القمح، التفحم، لفحة الأرز، الذبول الفيوزاريومي، فيروس تجعد أوراق الطماطم، فيروسات البطاطس، اللفحة المتأخرة، البياض الدقيقي. المحاصيل المناسبة: القمح، الأرز، الطماطم، البطاطس، الخيار، القرعيات، الفول، الحمص. المزايا: لا تحتاج مبيدات أو بجرعات أقل، وثابتة المفعول، وسهلة التطبيق. القيود: قد تنكسر المقاومة بظهور سلالات جديدة، وقد تكون الأصناف المقاومة أقل جودة أو إنتاجاً. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) مراجعة قوائم الأصناف المقاومة الموصى بها محلياً. 2) اختيار الصنف المناسب للمنطقة والمرض السائد. 3) تنويع الأصناف بين الحقول لتقليل ضغط الانتخاب. 4) متابعة ظهور سلالات جديدة وتحديث الصنف.',
    'recommended_timing': 'عند التخطيط للزراعة واختيار التقاوي.',
    'frequency': 'عند كل زراعة جديدة، مع مراجعة الصنف كل 2–3 مواسم بحسب ظهور سلالات جديدة من المرض.',
    'precautions': 'يُنصح بالتحقق من اسم الجين أو رمز المقاومة على بطاقة الصنف قبل الشراء. ملاحظة: أحد أعمدة الإدارة المتكاملة للآفات (IPM)؛ ويُفضل الجمع بين أكثر من جين.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr3',
    'name_ar': 'التقاوي والشتلات المعتمدة الخالية من الأمراض',
    'name_en': 'Certified Disease-Free Seed and Planting Material',
    'prevention_type': 'زراعية',
    'description': 'استخدام بذور وشتلات ودرنات وفسائل معتمدة من جهات رسمية وخالية من الفيروسات والبكتيريا والفطريات. يُستخدم ضد: التفحم السائب، الفيروسات (TYLCV وPVY وPLRV)، الساق السوداء، التبقع البكتيري، الذبول البكتيري، فيروس القمة الحزمية في الموز، درن التاج. المحاصيل المناسبة: القمح، البطاطس، الطماطم، الفلفل، الموز، الفراولة، العنب، الأشجار المثمرة. المزايا: تمنع إدخال المرض إلى الحقل من الأساس وتقلل الخسائر المبكرة. القيود: أغلى من التقاوي العادية، ولا تحمي من الإصابة من مصادر خارجية بعد الزراعة. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) الشراء من مصدر معتمد مع شهادة فحص. 2) فحص الشتلات عند الاستلام (الجذور والساق والأوراق). 3) رفض الشتلات المصابة أو المشكوك بها. 4) معاملة التقاوي بالمطهرات المسموحة عند الحاجة.',
    'recommended_timing': 'قبل الزراعة مباشرة.',
    'frequency': 'في كل موسم زراعة عند شراء التقاوي والشتلات.',
    'precautions': 'لا تُخزن التقاوي المعتمدة مع أصناف غير معتمدة، وتحفظ في أماكن جافة. ملاحظة: في كثير من الدول توجد برامج وطنية لاعتماد التقاوي، وتحقق منها.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr4',
    'name_ar': 'تعقيم التربة بالتشميس',
    'name_en': 'Soil Solarization',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'تغطية التربة الرطبة بأغطية بلاستيكية شفافة في أشهر الصيف الحارة لرفع حرارتها وقتل الممرضات والنيماتودا وبذور الحشائش. يُستخدم ضد: الذبول الفيوزاريومي والفيرتسيليومي، العفن الأبيض، الرايزوكتونيا، نيماتودا تعقد الجذور، الهالوك، الحامول، سقوط البادرات. المحاصيل المناسبة: الطماطم، الفلفل، الباذنجان، القرعيات، البصل، الفراولة، المشاتل. المزايا: بديل آمن عن مبيدات التربة المدخنة، ويقضي على الحشائش أيضاً. القيود: يحتاج مدة طويلة ويعطل الأرض، وتأثيره ضعيف في الأعماق (أكثر من 30 سم)، ولا يناسب المناطق الباردة. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) تسوية التربة وحرثها وإزالة بقايا النباتات. 2) ري التربة حتى التشبع. 3) تغطيتها ببلاستيك شفاف سمك 25–50 ميكرون وتثبيت أطرافه. 4) إبقاؤها مغطاة 4–8 أسابيع في أشد فترات الحر. 5) إزالة الغطاء والزراعة دون قلب عميق للتربة.',
    'recommended_timing': 'أشهر الصيف الأكثر حرارة وسطوعاً.',
    'frequency': 'مرة في الصيف قبل زراعة المحصول، وتُكرر كل 2–3 سنوات أو عند عودة المرض.',
    'precautions': 'يجب أن تكون التربة رطبة قبل التغطية لتعمل الحرارة بفعالية. ملاحظة: ترتفع حرارة التربة إلى نحو 40–50°م على عمق 5 سم في الظروف المثالية.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr5',
    'name_ar': 'التصريف الجيد والمصاطب المرتفعة',
    'name_en': 'Good Drainage and Raised Beds',
    'prevention_type': 'زراعية',
    'description': 'تحسين صرف التربة وزراعة النباتات على مصاطب أو خطوط مرتفعة لمنع تراكم الماء حول الجذور. يُستخدم ضد: عفن الجذور والتاج (Phytophthora وPythium)، صمغ الحمضيات، الذبول الفيوزاريومي، سقوط البادرات، الذبول البكتيري. المحاصيل المناسبة: الأفوكادو، الحمضيات، الفراولة، الطماطم، الفلفل، الخيار، الأشجار المثمرة. المزايا: تقلل الأمراض الفطرية البيضية والجذرية، وتحسن التهوية ونمو الجذور. القيود: تكلفة أولية، وتحتاج تعديلاً للري، وقد تجف التربة بسرعة في الأراضي الرملية. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) إنشاء قنوات تصريف وتسوية التربة. 2) زراعة الأشجار والخضروات على مصاطب مرتفعة 20–40 سم في الأراضي الثقيلة. 3) تجنب الري الزائد. 4) إضافة المادة العضوية لتحسين بنية التربة.',
    'recommended_timing': 'عند تجهيز الأرض قبل الزراعة.',
    'frequency': 'إنشاء مرة واحدة قبل الزراعة، وصيانة قنوات التصريف سنوياً.',
    'precautions': 'لا تُغطَّ جذع الأشجار بالتربة عند التسوية لأن ذلك يسبب التعفن. ملاحظة: من أهم وسائل الوقاية من أمراض الأوموسيتات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr6',
    'name_ar': 'الري بالتنقيط وتجنب الري بالرش',
    'name_en': 'Drip Irrigation Instead of Overhead Sprinkling',
    'prevention_type': 'زراعية',
    'description': 'إيصال الماء مباشرة إلى منطقة الجذور وتجنب بلل الأوراق والثمار لتقليل نمو الفطريات والبكتيريا. يُستخدم ضد: اللفحة المبكرة والمتأخرة، التبقع السبتوري، البياض الزغبي، العفن الرمادي، التبقع البكتيري، لفحة الجوز، الأنثراكنوز. المحاصيل المناسبة: الطماطم، البطاطس، الخيار، الفلفل، الفراولة، العنب، الجوز، الحمضيات. المزايا: يوفر الماء، ويقلل الأمراض الورقية، ويحسن التسميد (الري التسميدي). القيود: تكلفة إنشاء ومتابعة، وانسداد النقاطات، ولا يمنع الأمراض المنتقلة بالتربة. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) تركيب شبكة تنقيط بدل الرش العلوي. 2) الري صباحاً إن لزم الرش لتجف الأوراق قبل الليل. 3) تنظيم كمية الماء حسب الاحتياج. 4) تجنب بلل الأوراق أثناء الإزهار.',
    'recommended_timing': 'طوال الموسم، ويُركَّب قبل الزراعة.',
    'frequency': 'يومياً أو حسب جدول الري طوال الموسم؛ وإن لزم الرش فيكون صباحاً.',
    'precautions': 'تحتاج الشبكة إلى غسيل وفحص دوري لتجنب ترسب الأملاح. ملاحظة: يقلل الرطوبة في المجموع الخضري من دون خفض التروية.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr7',
    'name_ar': 'التسميد المتوازن وتجنب الإفراط في النيتروجين',
    'name_en': 'Balanced Fertilization',
    'prevention_type': 'إدارة التربة والتغذية',
    'description': 'تقديم العناصر الغذائية بكميات متوازنة بحسب تحليل التربة، لأن الإفراط في النيتروجين يزيد نمو الأنسجة الغضة الأكثر عرضة للأمراض. يُستخدم ضد: الصدأ، البياض الدقيقي، اللفحة النارية، العفن الرمادي، لفحة الأرز، عفن طرف الثمرة، الاصفرار الحديدي، نقص الزنك. المحاصيل المناسبة: جميع المحاصيل خاصة القمح والأرز والتفاح والكمثرى والطماطم. المزايا: تحسن مقاومة النبات الطبيعية وتقلل الفاقد من الأسمدة. القيود: تتطلب تحاليل وتكلفة، وتختلف التوصيات من تربة لأخرى. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) تحليل التربة والأوراق قبل الموسم. 2) تقسيم النيتروجين على دفعات. 3) إضافة البوتاسيوم والكالسيوم والفوسفور حسب الحاجة. 4) تجنب التسميد الغزير قبل الإزهار والنضج.',
    'recommended_timing': 'قبل الزراعة وخلال مراحل النمو الرئيسية.',
    'frequency': 'على دفعات كل 2–4 أسابيع حسب مرحلة النمو، مع تحليل التربة مرة سنوياً.',
    'precautions': 'تجنب إضافة النيتروجين الأمونيومي بكثرة في الأراضي المصابة بالفيوزاريوم. ملاحظة: يجب أن تكون خطة التسميد مبنية على تحليل فعلي لا على عادة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr8',
    'name_ar': 'إزالة بقايا المحصول المصابة والتخلص منها',
    'name_en': 'Crop Residue Sanitation',
    'prevention_type': 'زراعية',
    'description': 'جمع بقايا النباتات والأوراق والثمار المصابة وحرقها أو دفنها أو تحليلها لتقليل مخزون الممرضات التي تشتي عليها. يُستخدم ضد: جرب التفاح، عين الطاووس، تبقع أوراق الكرز، العفن البني، لفحة الأوراق في الذرة، الأنثراكنوز، العفن الأسود في العنب. المحاصيل المناسبة: التفاح، الزيتون، الكرز، العنب، الذرة، المانجو، الخوخ. المزايا: تقلل المرض الابتدائي بشكل كبير وبتكلفة قليلة. القيود: تحتاج عمالة، ولا تمنع الإصابات القادمة من حقول مجاورة. مستوى الفعالية: متوسطة إلى عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) جمع الأوراق والثمار المتساقطة والمحنطة بعد الحصاد. 2) حرق أو دفن عميق للبقايا المصابة، أو تحويلها لسماد عضوي كامل التخمر. 3) حرث البقايا في التربة عند الاقتضاء. 4) عدم ترك الثمار المصابة على الأشجار.',
    'recommended_timing': 'بعد الحصاد وقبل بداية الموسم التالي.',
    'frequency': 'مرة بعد كل حصاد، وجمع الأوراق المتساقطة أسبوعياً في الخريف.',
    'precautions': 'لا يُترك المصاب في كومات قريبة من الحقل، ولا يُستخدم سماداً غير ناضج. ملاحظة: للتفاح يمكن رش الأوراق المتساقطة باليوريا 5% لتسريع تحللها وتقليل أبواغ الجرب.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr9',
    'name_ar': 'التقليم الصحي والتهوية',
    'name_en': 'Sanitary Pruning for Ventilation',
    'prevention_type': 'زراعية',
    'description': 'إزالة الأفرع المصابة والميتة والمتزاحمة لتحسين دخول الضوء والهواء وتجفيف الأوراق بسرعة. يُستخدم ضد: اللفحة النارية، التقرح البكتيري في الفاكهة الحجرية، موت الأفرع في العنب (Eutypa)، البياض الدقيقي في التفاح، العفن البني، الدبق. المحاصيل المناسبة: التفاح، الكمثرى، الخوخ، المشمش، الكرز، العنب، الزيتون، الجوز. المزايا: يحسن الجودة والإنتاج وكفاءة الرش، ويخفض الرطوبة داخل التاج. القيود: التقليم الخاطئ أو في طقس رطب ينشر الأمراض، ويتطلب عمالة ماهرة. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) تقليم الأفرع الميتة والمصابة تحت منطقة الإصابة بـ 30 سم أو أكثر حسب المرض. 2) فتح مركز الشجرة لتهوية أفضل. 3) تعقيم المقص بين الأشجار. 4) حرق الأفرع المقصوصة. 5) تغطية الجروح الكبيرة بمعجون فطري.',
    'recommended_timing': 'في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
    'frequency': 'مرة سنوياً في الشتاء، وعند ظهور أفرع مصابة خلال الموسم.',
    'precautions': 'لا تقلم في الطقس الرطب أو الماطر، ولا تقلم بعد الصقيع مباشرة. ملاحظة: أدوات التقليم من أهم وسائل نقل العدوى؛ عقمها دائماً.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr10',
    'name_ar': 'إدارة الحشائش وإزالة العوائل البديلة',
    'name_en': 'Weed and Alternate Host Management',
    'prevention_type': 'زراعية',
    'description': 'إزالة الحشائش والنباتات المتطوعة التي تأوي الفيروسات والفطريات والحشرات الناقلة وتشكل مصدراً للعدوى. يُستخدم ضد: فيروس التقزم الأصفر، فيروس موزاييك الخيار، فيروس تجعد الطماطم، الصدأ في الحبوب، الحامول، الهالوك، العفن الأبيض. المحاصيل المناسبة: القمح، الشعير، الطماطم، الخيار، الفلفل، الفول، العدس. المزايا: تقلل مصادر الفيروسات والحشرات وتحسن نمو المحصول. القيود: تتطلب عمالة أو مبيدات أعشاب، وتعود الحشائش بسرعة. مستوى الفعالية: متوسطة، والتكلفة: منخفضة.',
    'implementation_steps': '1) إزالة الحشائش داخل الحقل وعلى حدوده. 2) التخلص من القمح والشعير المتطوع قبل الزراعة. 3) إزالة الأعشاب العريضة الأوراق التي يعيش عليها المن والذبابة البيضاء. 4) مراقبة بذور الحامول والهالوك.',
    'recommended_timing': 'قبل الزراعة وخلال الموسم.',
    'frequency': 'كل 2–3 أسابيع خلال الموسم، وقبل الزراعة.',
    'precautions': 'لا تترك الحشائش المقتلعة قرب الحقل لأنها قد تنمو من جديد. ملاحظة: تُنفذ بالتوازي مع مكافحة الحشرات الناقلة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr11',
    'name_ar': 'مواعيد الزراعة المناسبة',
    'name_en': 'Optimal Planting Dates',
    'prevention_type': 'زراعية',
    'description': 'اختيار موعد زراعة يتجنب ذروة نشاط الممرض أو الحشرة الناقلة أو الظروف المناسبة للمرض. يُستخدم ضد: فيروس التقزم الأصفر للشعير، اللفحة المتأخرة، سقوط البادرات، الصدأ، فيروس تجعد الطماطم، لفحة الأسكوكيتا. المحاصيل المناسبة: القمح، الشعير، البطاطس، الطماطم، الحمص، الفول، العدس. المزايا: مجانية، وتعتمد على المعرفة المحلية. القيود: تتأثر بتغير الطقس بين السنوات، وقد تقلل الإنتاج المحتمل إن لم تُضبط. مستوى الفعالية: متوسطة، والتكلفة: منخفضة.',
    'implementation_steps': '1) معرفة أوقات هجرة المن والذبابة البيضاء ونشاط الأمراض في المنطقة. 2) تأخير زراعة الحبوب الشتوية قليلاً لتجنب المن الناقل للتقزم الأصفر. 3) زراعة البطاطس مبكراً لتجنب اللفحة المتأخرة. 4) تجنب الزراعة في الأجواء الرطبة الباردة التي تساعد على الأمراض الفطرية.',
    'recommended_timing': 'قبل الموسم بحسب نشرات الإرشاد المحلية.',
    'frequency': 'مرة واحدة في بداية كل موسم عند تحديد موعد الزراعة.',
    'precautions': 'يُفضل الاستعانة بخدمات الإرشاد الزراعي وتنبؤات المناخ. ملاحظة: موعد الزراعة المثالي يوازن بين الغلة وتجنب الأمراض.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr12',
    'name_ar': 'المسافات الزراعية المناسبة وكثافة النباتات',
    'name_en': 'Appropriate Plant Spacing',
    'prevention_type': 'زراعية',
    'description': 'ضبط كثافة الزراعة للحصول على تهوية جيدة وتجفيف سريع للأوراق وتقليل انتقال الأمراض بين النباتات. يُستخدم ضد: البياض الدقيقي، العفن الرمادي، العفن الأبيض، اللفحة المبكرة، التبقع السبتوري، الصدأ، العفن الورقي في الطماطم. المحاصيل المناسبة: الطماطم، الخيار، الفراولة، الحبوب، الفول، العنب، الفلفل. المزايا: تكلفة منخفضة وتحسين جودة الثمار. القيود: قد تنخفض الغلة لكل وحدة مساحة إذا بولغ في تخفيف الكثافة. مستوى الفعالية: متوسطة، والتكلفة: منخفضة.',
    'implementation_steps': '1) اتباع المسافات الموصى بها للمحصول. 2) تجنب الزراعة الكثيفة جداً. 3) توجيه الصفوف باتجاه الرياح السائدة لتحسين التهوية. 4) تدعيم النباتات المتسلقة.',
    'recommended_timing': 'عند الزراعة.',
    'frequency': 'عند الزراعة مرة لكل موسم، ومراجعة التخفيف عند الحاجة.',
    'precautions': 'لا تقلل المسافات في البيوت المحمية فوق الموصى به. ملاحظة: تهوية النباتات هي أفضل وسيلة بسيطة لتقليل الرطوبة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr13',
    'name_ar': 'الزراعة على أصول مقاومة (التطعيم)',
    'name_en': 'Grafting onto Resistant Rootstocks',
    'prevention_type': 'وراثية (أصناف وأصول)',
    'description': 'تطعيم الصنف التجاري على أصل مقاوم لأمراض وآفات التربة أو الملوحة والكلس. يُستخدم ضد: الذبول الفيوزاريومي والفيرتسيليومي والبكتيري، نيماتودا تعقد الجذور، صمغ الحمضيات (Phytophthora)، الاصفرار الحديدي، الملوحة، التدرن التاجي. المحاصيل المناسبة: الطماطم، الباذنجان، الخيار، البطيخ، الحمضيات، الخوخ، العنب، الأفوكادو. المزايا: يوفر مقاومة طويلة الأمد دون مبيدات، ويحسن تحمل الملوحة والكلس. القيود: التكلفة المرتفعة للشتلات، وقد يؤثر الأصل على جودة الثمار، ويحتاج توافقاً بين الأصل والطعم. مستوى الفعالية: عالية، والتكلفة: متوسطة إلى عالية.',
    'implementation_steps': '1) اختيار أصل مقاوم للمرض السائد. 2) التطعيم في المشتل أو شراء شتلات مطعمة. 3) ضبط ارتفاع التطعيم فوق مستوى التربة. 4) متابعة نمو الأصل وإزالة الخلفات.',
    'recommended_timing': 'في المشتل قبل الزراعة.',
    'frequency': 'مرة واحدة عند إنشاء المزرعة أو إعادة الزراعة (يبقى الأصل طوال عمر الشجرة).',
    'precautions': 'في الحمضيات يتجنب النارنج في مناطق التدهور السريع (فيروس تريستيزا) ويستعمل أصولاً متحملة. ملاحظة: أصل مثل Poncirus trifoliata مقاوم لصمغ الحمضيات؛ لكل مرض أصل مناسب.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr14',
    'name_ar': 'تطهير الأدوات والمعدات',
    'name_en': 'Tool and Equipment Disinfection',
    'prevention_type': 'صحية ونظافة',
    'description': 'تطهير مقصات التقليم والسكاكين والآلات بين النباتات والحقول لمنع نقل البكتيريا والفيروسات والفطريات. يُستخدم ضد: اللفحة النارية، فيروس موزاييك الطماطم والتبغ، الذبول البكتيري، العفن الطري، التدرن التاجي، موت الأفرع في العنب، فيروسات البطاطس، ذبول بنما. المحاصيل المناسبة: الطماطم، الفلفل، البطاطس، الكمثرى، التفاح، العنب، الموز، النخيل. المزايا: سهلة ورخيصة ومنع انتشار كثير من الأمراض الخطيرة. القيود: المبيضات تآكل المعادن وتحتاج صيانة الأدوات، والكحول سريع التبخر. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) غمس الأدوات في كحول إيثيلي 70% أو محلول هيبوكلوريت الصوديوم (0.5–1% كلور فعال) لمدة 30 ثانية على الأقل. 2) تنظيف الأدوات من التربة والعصارة قبل التطهير. 3) تبديل المحلول عند اتساخه. 4) تنظيف الآلات الزراعية بالماء قبل الدخول إلى حقل جديد.',
    'recommended_timing': 'قبل التقليم وبين كل نبات أو حقل.',
    'frequency': 'قبل كل عملية تقليم وبين النباتات عند الاشتباه بمرض، وعند الانتقال بين الحقول.',
    'precautions': 'ارتد القفازات عند استخدام المبيضات، ولا تخلطها بالأحماض. ملاحظة: تُعد انتقال العدوى عبر الأدوات من أهم مصادر الانتشار في الحدائق.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr15',
    'name_ar': 'المراقبة والكشف المبكر للآفات والأمراض',
    'name_en': 'Scouting and Early Detection',
    'prevention_type': 'مراقبة وتنبؤ',
    'description': 'فحص الحقل بانتظام لاكتشاف أول الأعراض وأعداد الحشرات واتخاذ القرار قبل تفاقم الوباء. يُستخدم ضد: جميع الأمراض الفطرية والحشرات الناقلة، خصوصاً الصدأ، اللفحة المتأخرة، الذبابة البيضاء، المن، العنكبوت الأحمر، التوتا أبسلوتا. المحاصيل المناسبة: جميع المحاصيل. المزايا: تقلل الرش غير الضروري وتعطي إنذاراً مبكراً. القيود: تتطلب تدريباً ووقتاً، وقد تفوت الإصابات المبكرة جداً. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) زيارة الحقل أسبوعياً على الأقل على مسار ثابت. 2) فحص السطحين العلوي والسفلي للأوراق والجذور. 3) استعمال المصائد اللاصقة والفرمونية. 4) تسجيل النتائج واتخاذ القرار على أساس العتبات الاقتصادية.',
    'recommended_timing': 'طوال الموسم، وبكثافة أعلى في فترات الخطر.',
    'frequency': 'أسبوعياً طوال الموسم، ومرتين أسبوعياً في فترات الخطر.',
    'precautions': 'استخدم عدسة مكبرة وسجلاً مكتوباً للملاحظات. ملاحظة: أساس برامج الإدارة المتكاملة للآفات (IPM).',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr16',
    'name_ar': 'التنبؤ بالأمراض وإنذارها المبكر بالطقس',
    'name_en': 'Disease Forecasting',
    'prevention_type': 'مراقبة وتنبؤ',
    'description': 'استخدام بيانات الحرارة والرطوبة والمطر ونماذج التنبؤ لتحديد وقت الرش أو الإجراء الوقائي قبل الإصابة. يُستخدم ضد: اللفحة المتأخرة، جرب التفاح، البياض الزغبي في العنب، الصدأ، لفحة الأسكوكيتا، عين الطاووس. المحاصيل المناسبة: البطاطس، الطماطم، التفاح، العنب، القمح، الحمص، الزيتون. المزايا: ترشد استعمال المبيدات وتحسن توقيتها وتخفض التكلفة. القيود: تتطلب بيانات مناخية موثوقة ونماذج مناسبة للمنطقة. مستوى الفعالية: عالية، والتكلفة: منخفضة إلى متوسطة.',
    'implementation_steps': '1) متابعة محطة أرصاد قريبة أو نشرات الإرشاد. 2) تطبيق نماذج مثل فترات الأوراق المبللة لجرب التفاح أو نماذج اللفحة المتأخرة. 3) الرش الوقائي عند توافر الظروف المناسبة للمرض لا بحسب جدول ثابت.',
    'recommended_timing': 'طوال الموسم، خصوصاً في الربيع.',
    'frequency': 'يومياً خلال الموسم وفترات الإزهار والرطوبة، بحسب النشرات والنماذج.',
    'precautions': 'النماذج تختلف بين المناطق، فاختر نموذجاً مجرباً محلياً. ملاحظة: تُسهل خدمات الإنذار المبكر عبر الهاتف في بعض الدول.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr17',
    'name_ar': 'الحجر الزراعي والتفتيش',
    'name_en': 'Plant Quarantine and Inspection',
    'prevention_type': 'تشريعية (حجر زراعي)',
    'description': 'منع إدخال وانتشار الآفات والأمراض الخطرة عبر الحدود والمناطق بإجراءات فحص وحجر وشهادات صحية نباتية. يُستخدم ضد: اخضرار الحمضيات (HLB)، مرض البيوض، ذبول بنما TR4، البقع السوداء، فيروس القمة الحزمية، شاركا، اللفحة النارية، صدأ الساق (Ug99). المحاصيل المناسبة: الحمضيات، النخيل، الموز، الفاكهة الحجرية، الكمثرى، القمح. المزايا: يحمي القطاع الزراعي الوطني من أوبئة لا يمكن السيطرة عليها لاحقاً. القيود: يتطلب منظومة رقابة وتعاوناً دولياً، وقد تمر شحنات دون كشف. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) فحص الشحنات النباتية والتقاوي والشتلات عند الدخول. 2) استخراج شهادات صحة نباتية. 3) حجز المواد المشتبه فيها ومعالجتها أو إتلافها. 4) التبليغ الفوري للجهة الزراعية عند الاشتباه بآفة حجرية.',
    'recommended_timing': 'قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
    'frequency': 'عند كل استيراد أو نقل لمواد نباتية، ومراجعة الإجراءات سنوياً.',
    'precautions': 'لا تُدخل نباتاً أو تقاوي من الخارج دون ترخيص رسمي. ملاحظة: الوقاية بالحجر أرخص كثيراً من الإبادة بعد الانتشار.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr18',
    'name_ar': 'المعالجة بالماء الساخن للبذور',
    'name_en': 'Hot Water Seed Treatment',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'غمر البذور في ماء ساخن بدرجة وزمن محددين للقضاء على الممرضات الداخلية في البذور دون الإضرار بالإنبات. يُستخدم ضد: التفحم السائب في القمح والشعير، الفوزاريوم، بعض أمراض الخضروات المنقولة بالبذور مثل التبقع البكتيري. المحاصيل المناسبة: القمح، الشعير، الطماطم، الفلفل، الباذنجان. المزايا: بديل غير كيميائي ومناسب للزراعة العضوية. القيود: دقة الحرارة والوقت حرجة، وقد تقلل الإنبات إن ارتفعت الحرارة أو طال الزمن. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) نقع بذور القمح أو الشعير في ماء بارد 4–6 ساعات. 2) غمرها في ماء ساخن عند 52°م لمدة 10 دقائق بدقة مع ضبط الحرارة بمحرار. 3) تبريدها بسرعة وتجفيفها وزراعتها فوراً. 4) اختبار الإنبات قبل المعالجة الكاملة.',
    'recommended_timing': 'قبل الزراعة مباشرة.',
    'frequency': 'مرة واحدة قبل زراعة كل دفعة من البذور.',
    'precautions': 'لا تتجاوز الحرارة الموصى بها، وجرب كمية صغيرة أولاً. ملاحظة: درجات الحرارة والأوقات تختلف حسب النوع؛ التزم بتوصيات الإرشاد.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr19',
    'name_ar': 'معاملة البذور بالمطهرات الفطرية',
    'name_en': 'Seed Treatment with Fungicides',
    'prevention_type': 'كيميائية وقائية',
    'description': 'تغليف البذور بمبيد فطري مسموح لحمايتها من أمراض التربة والبذور خلال الإنبات. يُستخدم ضد: سقوط البادرات (Pythium وRhizoctonia وFusarium)، التفحم، عفن الجذور، لفحة الأسكوكيتا، الذبول الفيوزاريومي في الحمص. المحاصيل المناسبة: القمح، الشعير، الذرة، الحمص، الفول، العدس، القطن. المزايا: حماية مبكرة بكمية قليلة من المبيد وبدقة. القيود: قد تؤثر على الإنبات إن زادت الجرعة، ويضر بالبيئة إن تُرك الفائض. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) اختيار مبيد مسجل للمحصول والمرض المستهدف. 2) خلط البذور بالجرعة المحددة وبشكل متجانس. 3) تجفيف البذور قبل الزراعة. 4) وضع علامة على البذور المعاملة وحفظها بعيداً عن الغذاء والعلف.',
    'recommended_timing': 'قبل الزراعة مباشرة أو في مصنع التقاوي.',
    'frequency': 'مرة واحدة قبل زراعة كل دفعة من البذور.',
    'precautions': 'لا تستخدم البذور المعاملة غذاءً أو علفاً، وتخلص من الفائض بأمان. ملاحظة: التزم بملصق المبيد وقوانين بلدك.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr20',
    'name_ar': 'الشباك الواقية من الحشرات',
    'name_en': 'Insect-proof Nets',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'تغطية البيوت المحمية والمشاتل بشباك دقيقة الفتحات لمنع دخول الحشرات الناقلة للفيروسات. يُستخدم ضد: فيروس تجعد وإصفرار الطماطم (TYLCV)، فيروسات المن، TSWV، فيروس القمة الحزمية، الذبابة البيضاء، التربس، التوتا أبسلوتا. المحاصيل المناسبة: الطماطم، الفلفل، الخيار، الباذنجان، القرعيات، الفراولة. المزايا: تقلل المبيدات الحشرية وتنقص الفيروسات بشكل كبير. القيود: تحد من التهوية وترفع الحرارة، وتكلفة التركيب. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) استخدام شباك بعدد فتحات 50 فتحة/بوصة لمنع الذبابة البيضاء و80 فتحة/بوصة للتربس. 2) إغلاق جميع الفتحات والأبواب وتركيب باب مزدوج. 3) فحص الشباك وإصلاح التمزقات دورياً. 4) إبعاد النباتات المصابة قبل التغطية.',
    'recommended_timing': 'قبل الزراعة وطوال الموسم، خصوصاً في المشاتل.',
    'frequency': 'تركيب مرة واحدة، وفحص الشباك أسبوعياً وإصلاح التمزقات.',
    'precautions': 'تأكد من تهوية جيدة وتصميم مناسب لتجنب ارتفاع الرطوبة. ملاحظة: الأفضل استخدامها مع باب مزدوج وتبديل الملابس والأحذية عند الدخول.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr21',
    'name_ar': 'المصائد اللاصقة والفرمونية',
    'name_en': 'Sticky and Pheromone Traps',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'استخدام مصائد صفراء وزرقاء ولاصقة ومصائد فرمونية لرصد الحشرات وتقليل أعدادها. يُستخدم ضد: الذبابة البيضاء (ناقلة TYLCV)، المن، التربس، التوتا أبسلوتا، دودة الثمار، ذبابة الفاكهة. المحاصيل المناسبة: الطماطم، الفلفل، الخيار، الأشجار المثمرة، الحمضيات. المزايا: رخيصة وتعطي إنذاراً مبكراً ويمكن أن تخفض الأعداد. القيود: لا تكفي وحدها للمكافحة عند الإصابات الكبيرة. مستوى الفعالية: متوسطة، والتكلفة: منخفضة.',
    'implementation_steps': '1) تعليق المصائد الصفراء للذبابة البيضاء والمن والزرقاء للتربس بكثافة 1 لكل 100 م² كحد أدنى للرصد. 2) تعليق مصائد الفرمون للتوتا أبسلوتا ودودة الثمار. 3) فحص المصائد أسبوعياً واستبدالها. 4) استخدام النتائج لتحديد وقت المكافحة.',
    'recommended_timing': 'من بداية الموسم أو قبل الزراعة.',
    'frequency': 'فحص المصائد أسبوعياً واستبدالها كل 2–4 أسابيع.',
    'precautions': 'يجب الحذر من المواد اللاصقة على اليدين، وتبديل الفرمونات حسب توصية المصنع. ملاحظة: تُستخدم في الرصد أكثر منها في المكافحة المباشرة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr22',
    'name_ar': 'ضبط الرطوبة والتهوية في البيوت المحمية',
    'name_en': 'Greenhouse Humidity and Ventilation Control',
    'prevention_type': 'زراعية',
    'description': 'التحكم بالتهوية والتدفئة والري داخل البيوت المحمية لخفض الرطوبة النسبية ومنع تكاثف الماء على الأوراق. يُستخدم ضد: العفن الرمادي، العفن الورقي في الطماطم، البياض الدقيقي والزغبي، العفن الأبيض، التبقع البكتيري، اللفحة المبكرة. المحاصيل المناسبة: الطماطم، الخيار، الفلفل، الباذنجان، الفراولة. المزايا: وسيلة فعالة وبسيطة تقلل الأمراض الفطرية في الزراعة المحمية. القيود: تحتاج مراقبة مستمرة، وقد تزيد تكاليف الطاقة. مستوى الفعالية: عالية، والتكلفة: منخفضة إلى متوسطة.',
    'implementation_steps': '1) فتح النوافذ صباحاً وتشغيل مراوح التهوية. 2) تجنب الري المتأخر مساءً. 3) تدفئة طفيفة ليلاً لمنع التكاثف عند الحاجة. 4) إزالة الأوراق السفلى والثمار الزائدة. 5) تقليل الكثافة.',
    'recommended_timing': 'يومياً وبخاصة في الشتاء.',
    'frequency': 'يومياً، وبخاصة في الشتاء صباحاً ومساءً.',
    'precautions': 'التهوية الزائدة في الطقس البارد قد تضر النبات. ملاحظة: ثبّت مقياس رطوبة داخل البيت لمتابعة التحسن.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr23',
    'name_ar': 'طلاء الجذوع بالجير',
    'name_en': 'Trunk Whitewashing',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'طلاء جذوع وفروع الأشجار المثمرة بمحلول جيري أو معجون بوردو لعكس أشعة الشمس وحماية القلف من اللسع والآفات. يُستخدم ضد: لفحة الشمس، حفارات الجذع، التقرحات والصمغ، تشقق القلف بعد الصقيع. المحاصيل المناسبة: الحمضيات، التفاح، الخوخ، المشمش، الزيتون، العنب، النخيل. المزايا: رخيصة وفعالة وتحمي الأشجار الصغيرة بشكل خاص. القيود: قد تزول مع الأمطار، ولا تمنع الأمراض الشديدة. مستوى الفعالية: متوسطة، والتكلفة: منخفضة.',
    'implementation_steps': '1) تنظيف الجذع من القلف المتقشر. 2) تحضير جير مطفأ مع الماء وقد يُضاف إليه كبريتات النحاس (معجون بوردو). 3) طلاء الجذع حتى ارتفاع نحو متر. 4) تجديد الطلاء سنوياً قبل الصيف.',
    'recommended_timing': 'قبل الصيف أو بعد الحصاد.',
    'frequency': 'مرة سنوياً قبل الصيف، وتجديد الطلاء عند زواله.',
    'precautions': 'تجنب ملامسة الأوراق بالمحلول المركز، وارتد قفازات ونظارات. ملاحظة: تستعمل بكثرة في بساتين الحمضيات والخوخ.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr24',
    'name_ar': 'الحماية من الصقيع',
    'name_en': 'Frost Protection',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'إجراءات لحماية الأزهار والبراعم والأشجار من ضرر انخفاض الحرارة تحت الصفر. يُستخدم ضد: ضرر الصقيع، التقرح البكتيري في الفاكهة الحجرية، درن الزيتون، الأزهار المتجمدة في اللوز والمشمش والخوخ. المحاصيل المناسبة: اللوز، المشمش، الخوخ، الكرز، الحمضيات، الأفوكادو، الفراولة، الخضروات. المزايا: تحفظ المحصول من خسارة كاملة في ليلة واحدة. القيود: تتكلف معدات وطاقة، وفعالية جزئية في الصقيع الشديد. مستوى الفعالية: متوسطة إلى عالية، والتكلفة: متوسطة إلى عالية.',
    'implementation_steps': '1) اختيار موقع مرتفع بعيد عن أحواض الهواء البارد. 2) الري قبل الصقيع لرفع حرارة التربة. 3) استخدام مراوح تحريك الهواء أو الرش المستمر أثناء الصقيع أو الأغطية. 4) تأخير التقليم الجائر في الشتاء. 5) زراعة أصناف متأخرة التزهير.',
    'recommended_timing': 'قبل وأثناء موجات البرد الليلية.',
    'frequency': 'عند توقع الصقيع، ليلاً وطوال فترة الخطر بحسب النشرات.',
    'precautions': 'الرش المستمر يجب أن يبدأ قبل نزول الحرارة إلى الصفر ولا يتوقف قبل الذوبان. ملاحظة: تابع توقعات الطقس خلال فترة الإزهار.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr25',
    'name_ar': 'مصدات الرياح',
    'name_en': 'Windbreaks',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'زراعة صفوف أشجار أو إقامة حواجز حول البساتين لتقليل سرعة الرياح وانتشار الأبواغ والرذاذ. يُستخدم ضد: تقرح الحمضيات، لفحة الجوز، التبقع البكتيري، التمزق الميكانيكي للأوراق، انتشار أبواغ الصدأ. المحاصيل المناسبة: الحمضيات، الموز، الجوز، التفاح، النخيل، الأفوكادو. المزايا: تقلل أضرار الرياح والجروح التي تدخل منها البكتيريا. القيود: تستغرق سنوات للنمو، وقد تظلل المحصول وتنافسه على الماء. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) زراعة أشجار عالية مناسبة (كالكازورينا والسرو) على الجهة المواجهة للرياح السائدة. 2) ترك مسافة كافية بين المصد والأشجار. 3) صيانة المصد بالتقليم والري.',
    'recommended_timing': 'قبل إنشاء البستان أو في الشتاء.',
    'frequency': 'إنشاء مرة واحدة قبل الزراعة، وصيانة سنوية.',
    'precautions': 'اختر أنواعاً لا تكون عائلاً لآفات المحصول. ملاحظة: مفيدة جداً لمزارع الموز والحمضيات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr26',
    'name_ar': 'التغطية بالمهاد (الملش)',
    'name_en': 'Mulching',
    'prevention_type': 'زراعية',
    'description': 'تغطية سطح التربة بالبلاستيك أو القش أو المخلفات العضوية للحد من الحشائش والرذاذ المحمل بالممرضات. يُستخدم ضد: اللفحة المبكرة، التبقع السبتوري، تعفن الثمار الملامسة للتربة، الحشائش، الهالوك (جزئياً). المحاصيل المناسبة: الطماطم، الفراولة، الفلفل، الخيار، البطيخ، الشمام. المزايا: تحفظ الرطوبة وتحسن جودة الثمار وتقلل الحشائش والتلوث بالتربة. القيود: تكلفة وإزالة المخلفات البلاستيكية، وقد ترفع حرارة التربة. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) تسوية المصاطب وتمديد خراطيم التنقيط. 2) فرد الغطاء البلاستيكي أو وضع طبقة عضوية بسمك 5–10 سم. 3) فتح ثقوب الزراعة. 4) إزالة الغطاء بعد الموسم أو تحليله.',
    'recommended_timing': 'عند الزراعة.',
    'frequency': 'مرة عند الزراعة، وتجديد الغطاء العضوي كل موسم.',
    'precautions': 'يفضل الأغطية القابلة للتحلل لتقليل التلوث البلاستيكي. ملاحظة: الغطاء الفضي يعكس الضوء ويبعد بعض الحشرات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr27',
    'name_ar': 'الزراعة البينية والمحاصيل المصيدة',
    'name_en': 'Intercropping and Trap Crops',
    'prevention_type': 'زراعية',
    'description': 'زراعة أنواع نباتية مختلفة معاً أو شرائط جاذبة لتشتيت الآفات أو جذبها بعيداً عن المحصول الرئيسي. يُستخدم ضد: الذبابة البيضاء، المن، التربس، حفارات الثمار، بعض النيماتودا (باستخدام نبات القطيفة). المحاصيل المناسبة: الخضروات عموماً، القطن، الذرة. المزايا: تدعم التنوع الحيوي وتقلل المبيدات. القيود: فاعليتها متغيرة وتحتاج تصميماً دقيقاً، وقد تنافس المحصول. مستوى الفعالية: منخفضة إلى متوسطة، والتكلفة: منخفضة.',
    'implementation_steps': '1) اختيار نبات مصيدة جاذب للآفة المستهدفة. 2) زراعته على حواف الحقل أو شرائط داخل الحقل. 3) مراقبته ومعالجته أو إزالته عند تكاثر الآفة. 4) تنسيق مواعيد الزراعة.',
    'recommended_timing': 'قبل أو مع زراعة المحصول الرئيسي.',
    'frequency': 'في كل موسم زراعي بحسب خطة الزراعة.',
    'precautions': 'لا تزرع نباتاً مصيدة هو عائل لأمراض المحصول الرئيسي. ملاحظة: مثلاً زراعة القطيفة (Tagetes) كدورة لمدة 2–3 أشهر قد تقلل نيماتودا تعقد الجذور.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr28',
    'name_ar': 'الأسمدة العضوية الناضجة والكمبوست',
    'name_en': 'Mature Compost and Organic Matter',
    'prevention_type': 'إدارة التربة والتغذية',
    'description': 'إضافة كمبوست كامل التخمر لتحسين بنية التربة وتنشيط الأحياء الدقيقة المنافسة للممرضات. يُستخدم ضد: سقوط البادرات (Pythium وRhizoctonia)، عفن الجذور، بعض نيماتودا الجذور، الجرب العادي. المحاصيل المناسبة: الخضروات، البطاطس، الأشجار المثمرة، الفراولة. المزايا: يحسن الخصوبة وبنية التربة وقدرتها على الاحتفاظ بالماء. القيود: تأثيره الوقائي يختلف بين مصادر الكمبوست، وقد يحمل بذور حشائش أو ملوحة. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) استخدام كمبوست ناضج لا رائحة له. 2) إضافة 10–30 طن/هكتار قبل الزراعة أو حسب التوصية. 3) مزجه في الطبقة السطحية. 4) عدم استعمال سماد حيواني طازج.',
    'recommended_timing': 'قبل الزراعة بأسابيع.',
    'frequency': 'مرة سنوياً قبل الزراعة أو بحسب نتائج تحليل التربة.',
    'precautions': 'تأكد من تخمر الكمبوست بحرارة كافية لقتل الممرضات. ملاحظة: الكمبوست الناضج هو المقصود وليس السماد الطازج.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr29',
    'name_ar': 'التسميد الحيوي بالفطر الجذري (الميكوريزا)',
    'name_en': 'Mycorrhizal Inoculation',
    'prevention_type': 'حيوية',
    'description': 'إضافة فطريات الجذور المفيدة لتحسين امتصاص الفوسفور والماء وتقوية النبات ضد الإجهاد وبعض أمراض الجذور. يُستخدم ضد: تحسين مقاومة الذبول وبعض أمراض الجذور، تقليل تأثير الإجهاد المائي والملوحة. المحاصيل المناسبة: الطماطم، الفلفل، الحمضيات، الزيتون، الأفوكادو، البطاطس، الحبوب. المزايا: تحسن امتصاص الغذاء وتعزز النمو بطريقة طبيعية. القيود: نتائجها تتفاوت وتحتاج ظروفاً مناسبة، وقد لا تفيد في التربة الغنية بالفوسفور. مستوى الفعالية: منخفضة إلى متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) استخدام لقاح تجاري معتمد. 2) وضعه قرب الجذور عند الشتل أو تغليف البذور. 3) تجنب الإفراط في الفوسفور الذي يثبط الميكوريزا. 4) تقليل الحرث المفرط ومبيدات الفطريات الجهازية.',
    'recommended_timing': 'عند الشتل أو زراعة البذور.',
    'frequency': 'مرة عند الزراعة أو الشتل، وتُعاد عند تجديد التربة.',
    'precautions': 'لا تستخدم مع مبيدات فطرية جهازية تقتل الفطر النافع. ملاحظة: فائدتها وقائية داعمة وليست علاجاً لمرض قائم.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr30',
    'name_ar': 'المكافحة الحيوية باستخدام التريكودرما والباسيلس',
    'name_en': 'Biocontrol with Trichoderma and Bacillus',
    'prevention_type': 'حيوية',
    'description': 'إضافة فطر Trichoderma وبكتيريا Bacillus النافعة للتربة أو البذور أو الأوراق لمنافسة الممرضات وتحفيز مقاومة النبات. يُستخدم ضد: الذبول الفيوزاريومي، سقوط البادرات، عفن الجذور، العفن الأبيض، العفن الرمادي، البياض الدقيقي. المحاصيل المناسبة: الخضروات، الفراولة، الحبوب، الأشجار المثمرة. المزايا: آمنة نسبياً ومناسبة للزراعة العضوية. القيود: فعاليتها أقل في الإصابات الشديدة، وتتأثر بالحرارة والرطوبة والتخزين. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) معاملة البذور أو غمر الشتلات بمستحضر مسجل. 2) إضافته للتربة أو السقي بالتنقيط في بداية الموسم. 3) رش Bacillus subtilis على الأوراق وقائياً. 4) عدم خلطه مع المبيدات الفطرية الجهازية وإعادة التطبيق كل 2–4 أسابيع.',
    'recommended_timing': 'وقائياً مع الزراعة وفي بداية الموسم.',
    'frequency': 'كل 2–4 أسابيع كمعاملة وقائية في بداية الموسم.',
    'precautions': 'احفظ المستحضرات في مكان بارد واستعملها قبل انتهاء الصلاحية. ملاحظة: اجمع بين المكافحة الحيوية ووسائل وقائية أخرى للحصول على أفضل نتيجة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr31',
    'name_ar': 'الأعداء الحيوية والمفترسات والطفيليات',
    'name_en': 'Natural Enemies (Predators and Parasitoids)',
    'prevention_type': 'حيوية',
    'description': 'إطلاق أو حماية الأعداء الطبيعية للآفات مثل المفترسات والطفيليات للتحكم في أعدادها. يُستخدم ضد: الذبابة البيضاء، العنكبوت الأحمر، المن، التربس، ثاقبة الذرة، دودة الثمار، التوتا أبسلوتا. المحاصيل المناسبة: الخضروات المحمية، الذرة، القطن، الفراولة، الحمضيات. المزايا: آمنة بيئياً وتقلل الاعتماد على المبيدات. القيود: تحتاج خبرة ومراقبة، وتكلفة الأعداء الحيوية، وتتأثر بالمبيدات. مستوى الفعالية: متوسطة، والتكلفة: متوسطة إلى عالية.',
    'implementation_steps': '1) إطلاق Encarsia formosa ضد الذبابة البيضاء وPhytoseiulus persimilis ضد العنكبوت الأحمر. 2) إطلاق Trichogramma ضد بيض الفراشات. 3) تجنب المبيدات الواسعة الطيف التي تقتل الأعداء. 4) توفير مأوى نباتي حول الحقل.',
    'recommended_timing': 'عند ظهور أولى الأعداد القليلة للآفات.',
    'frequency': 'بحسب جدول المورد (إطلاق أسبوعي أو كل أسبوعين) عند ظهور الآفة.',
    'precautions': 'أطلقها حسب جداول المورد، واحمها من المبيدات. ملاحظة: تستخدم على نطاق واسع في الزراعة المحمية.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr32',
    'name_ar': 'الفطريات الممرضة للحشرات (بيوفيريا)',
    'name_en': 'Entomopathogenic Fungi (Beauveria)',
    'prevention_type': 'حيوية',
    'description': 'استخدام فطريات مثل Beauveria bassiana وMetarhizium التي تصيب الحشرات وتقتلها. يُستخدم ضد: الذبابة البيضاء، التربس، المن، سوسة النخيل (حسب التوصيات)، يرقات بعض الحشرات. المحاصيل المناسبة: الخضروات، الحمضيات، النخيل، الفراولة. المزايا: آمنة نسبياً للنحل والثدييات ومناسبة للزراعة العضوية. القيود: بطيئة المفعول، وتتأثر بالأشعة فوق البنفسجية وقلة الرطوبة. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) رش المستحضر المسجل بجرعة الملصق وقت الغروب. 2) تجنب الخلط مع المبيدات الفطرية. 3) تكرار الرش كل 5–7 أيام عند الحاجة. 4) المحافظة على رطوبة مناسبة.',
    'recommended_timing': 'مساءً وفي رطوبة عالية نسبياً.',
    'frequency': 'كل 5–7 أيام عند الحاجة، مساءً.',
    'precautions': 'تجنب الرش في الحر الشديد والشمس. ملاحظة: تصلح كجزء من برنامج مكافحة متكاملة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr33',
    'name_ar': 'الرش الشتوي بالنحاس',
    'name_en': 'Dormant Copper Spray',
    'prevention_type': 'كيميائية وقائية',
    'description': 'رش مركبات النحاس أثناء سكون الأشجار لتقليل مخزون الأبواغ والبكتيريا على البراعم والأغصان. يُستخدم ضد: تجعد أوراق الخوخ، اللفحة النارية، التقرح البكتيري، عين الطاووس، لفحة الجوز، العفن البني. المحاصيل المناسبة: الخوخ، اللوز، المشمش، الكرز، الزيتون، التفاح، الكمثرى، الجوز. المزايا: من أرخص وأكثر الوسائل فعالية قبل الإزهار. القيود: النحاس يتراكم في التربة مع التكرار، وقد يحرق الأنسجة الغضة. مستوى الفعالية: عالية، والتكلفة: منخفضة إلى متوسطة.',
    'implementation_steps': '1) الرش بعد سقوط الأوراق وقبل تفتح البراعم. 2) تغطية الأغصان والبراعم بالكامل. 3) تكرار الرش في الخريف بعد الحصاد للزيتون. 4) اتباع الجرعة والملصق وتجنب الرش في طقس متجمد.',
    'recommended_timing': 'الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
    'frequency': 'مرة سنوياً أثناء السكون، وتكرار الرش بعد الحصاد في الزيتون.',
    'precautions': 'لا يُرش النحاس على أنسجة غضة أو في حرارة عالية. ملاحظة: تحقق من التسجيل المحلي والحدود المسموح بها للنحاس.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr34',
    'name_ar': 'الرش الوقائي بالمبيدات في الوقت المناسب',
    'name_en': 'Timely Protective Fungicide Sprays',
    'prevention_type': 'كيميائية وقائية',
    'description': 'رش المبيدات الفطرية الوقائية قبل حدوث العدوى وفي مراحل النمو الحساسة، وليس بعد استفحال المرض. يُستخدم ضد: اللفحة المتأخرة، البياض الزغبي، جرب التفاح، الصدأ، عين الطاووس، الأنثراكنوز، العفن الرمادي. المحاصيل المناسبة: البطاطس، الطماطم، العنب، التفاح، القمح، الزيتون، المانجو. المزايا: تمنع الإصابة بشكل مبكر وتقلل الحاجة لمبيدات علاجية. القيود: تكلفة المبيدات، وخطر المقاومة والأثر البيئي عند الإفراط. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) تحديد المراحل الحساسة (الإزهار، بداية التدرن، امتلاء الحبوب). 2) الرش قبل الأمطار أو عند توفر ظروف المرض. 3) تغطية الأوراق جيداً وتجديد الرش عند غسل المطر. 4) التقيد بالجرعة وفترة الأمان.',
    'recommended_timing': 'قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
    'frequency': 'كل 7–14 يوماً في فترات الخطر والمراحل الحساسة، وبعد غسل المطر.',
    'precautions': 'التزم بالملصق وفترات ما قبل الحصاد وارتد معدات الوقاية. ملاحظة: يُنصح بالجمع مع وسائل زراعية وحيوية.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr35',
    'name_ar': 'إدارة مقاومة المبيدات بالتناوب',
    'name_en': 'Resistance Management (FRAC/IRAC Rotation)',
    'prevention_type': 'كيميائية وقائية',
    'description': 'تناوب المبيدات ذات آليات العمل المختلفة لمنع ظهور سلالات مقاومة للآفات والأمراض. يُستخدم ضد: المقاومة لدى الذبابة البيضاء، البياض الدقيقي، العفن الرمادي، اللفحة المتأخرة، العنكبوت الأحمر، المن. المحاصيل المناسبة: جميع المحاصيل المعالجة بالمبيدات. المزايا: تحافظ على فعالية المبيدات على المدى الطويل. القيود: تتطلب معرفة وتخطيطاً ووجود بدائل مسجلة. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) معرفة مجموعة المبيد (FRAC للفطريات وIRAC للحشرات). 2) عدم استعمال المجموعة نفسها أكثر من مرتين متتاليتين. 3) خلط مبيد جهازي مع مبيد وقائي متعدد المواقع. 4) الالتزام بالجرعة الكاملة وعدد الرشات المسموح.',
    'recommended_timing': 'طوال الموسم في برنامج الرش.',
    'frequency': 'في كل برنامج رش طوال الموسم، بالتناوب بين مجموعتين مختلفتين على الأقل.',
    'precautions': 'لا تخفض الجرعة عن المقرر لأن ذلك يسرع المقاومة. ملاحظة: من ركائز الإدارة المتكاملة للآفات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr36',
    'name_ar': 'مكافحة الحشرات الناقلة للفيروسات',
    'name_en': 'Control of Virus Vectors',
    'prevention_type': 'كيميائية وقائية',
    'description': 'الحد من أعداد المن والذبابة البيضاء والتربس والبق الدقيقي التي تنقل الفيروسات في وقت مبكر من الموسم. يُستخدم ضد: TYLCV، CMV، PVY، PLRV، BYDV، WMV، TSWV، BBTV، فيروس التفاف أوراق العنب. المحاصيل المناسبة: الطماطم، الفلفل، الخيار، البطاطس، الشعير، القمح، الموز، العنب. المزايا: تحمي من أمراض لا علاج لها بعد الإصابة. القيود: فعالية جزئية لأن بعض الفيروسات تنتقل بسرعة قبل موت الحشرة. مستوى الفعالية: متوسطة إلى عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) استخدام شباك ومصائد لاصقة. 2) إزالة الحشائش العائلة. 3) رش مبيد انتقائي أو حيوي عند بداية ظهور الأعداد. 4) تناوب المبيدات وتجنب المبيدات التي تضر بالأعداء الحيوية.',
    'recommended_timing': 'من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
    'frequency': 'عند الشتل، ثم أسبوعياً أو كل أسبوعين بحسب أعداد الحشرات.',
    'precautions': 'لا ترش أثناء الإزهار حفاظاً على النحل. ملاحظة: الوقاية المبكرة أهم من المكافحة بعد انتشار الفيروس.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr37',
    'name_ar': 'نظافة ماء الري',
    'name_en': 'Clean Irrigation Water',
    'prevention_type': 'صحية ونظافة',
    'description': 'ضمان نظافة ماء الري وعدم تلوثه بالممرضات القادمة من حقول مصابة أو مياه راكدة. يُستخدم ضد: الذبول البكتيري، العفن الطري، سقوط البادرات، Phytophthora، النيماتودا. المحاصيل المناسبة: الطماطم، البطاطس، الفلفل، الخضروات، المشاتل. المزايا: تمنع نقل الممرضات بين الحقول. القيود: تتطلب بنية تحتية للمياه ومعالجتها. مستوى الفعالية: متوسطة إلى عالية، والتكلفة: منخفضة إلى متوسطة.',
    'implementation_steps': '1) استخدام مياه آبار أو مياه معالجة بدل قنوات ملوثة. 2) ترشيح الماء ومعالجته بالكلور عند الحاجة. 3) عدم السقي بمياه صرف حقول مصابة. 4) تجنب ركود المياه في الخزانات.',
    'recommended_timing': 'قبل الموسم وطوال فترة الري.',
    'frequency': 'طوال الموسم، وفحص جودة المياه شهرياً.',
    'precautions': 'احرص على ألا يتخطى الكلور الحدود الآمنة للنبات. ملاحظة: مياه الري من أهم مصادر نقل أمراض التربة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr38',
    'name_ar': 'نظافة المداخل: مغاطس الأقدام وغسل المركبات',
    'name_en': 'Footbaths and Vehicle Washing',
    'prevention_type': 'صحية ونظافة',
    'description': 'تطهير الأحذية والمركبات والمعدات عند دخول المزارع والبيوت المحمية لمنع نقل الممرضات الموجودة في التربة. يُستخدم ضد: ذبول بنما TR4، الذبول الفيوزاريومي، الذبول البكتيري، العفن الأبيض، TMV وToMV، نيماتودا الجذور. المحاصيل المناسبة: الموز، الطماطم، الفلفل، الخيار، الفراولة، البصل. المزايا: رخيصة وسهلة وتمنع إدخال أخطر الأمراض. القيود: تتطلب انضباطاً مستمراً من العاملين والزوار. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) وضع حوض تطهير عند مدخل البيت المحمي أو المزرعة. 2) استخدام محلول مطهر مناسب وتجديده يومياً. 3) غسل إطارات المركبات وأدواتها بالماء قبل الدخول. 4) تخصيص ملابس وأحذية لكل بيت.',
    'recommended_timing': 'عند كل دخول، وخصوصاً بين المزارع.',
    'frequency': 'عند كل دخول، وتجديد المطهر يومياً.',
    'precautions': 'احرص على تجديد المطهر لأنه يفقد فعاليته مع الاتساخ. ملاحظة: أساسية في مزارع الموز والبيوت المحمية.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr39',
    'name_ar': 'استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)',
    'name_en': 'Virus-free Plants (Tissue Culture)',
    'prevention_type': 'وراثية (أصناف وأصول)',
    'description': 'استخدام شتلات منتجة بزراعة الأنسجة من أمهات فُحصت وثبت خلوها من الفيروسات. يُستخدم ضد: فيروس القمة الحزمية في الموز، الفيروسات في البطاطس والفراولة والعنب (GLRaV)، فيروس شاركا، فيروسات الحمضيات. المحاصيل المناسبة: الموز، الفراولة، البطاطس، العنب، الكمثرى، الخوخ، الحمضيات. المزايا: تمنع نقل الفيروسات عبر النباتات الأمهات وتضمن بداية نظيفة. القيود: لا تحمي من الإصابة اللاحقة بالحشرات الناقلة. مستوى الفعالية: عالية، والتكلفة: متوسطة إلى عالية.',
    'implementation_steps': '1) شراء الشتلات من مشاتل معتمدة تنتج بزراعة الأنسجة. 2) فحص الشتلات عند الاستلام. 3) عدم خلط شتلات جديدة مع قديمة مصابة. 4) إدارة الحشرات الناقلة بعد الزراعة.',
    'recommended_timing': 'عند إنشاء المزرعة أو التجديد.',
    'frequency': 'مرة واحدة عند إنشاء المزرعة أو إعادة الزراعة.',
    'precautions': 'احصل على شتلات من مصادر مرخصة فقط. ملاحظة: أساسية لإنشاء بساتين الموز والفراولة الجديدة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr40',
    'name_ar': 'غسيل الأملاح وإدارة الملوحة',
    'name_en': 'Salt Leaching and Salinity Management',
    'prevention_type': 'إدارة التربة والتغذية',
    'description': 'إضافة كمية ماء إضافية لغسل الأملاح من منطقة الجذور واستخدام أصول وأصناف متحملة للملوحة. يُستخدم ضد: ضرر الملوحة، تأخر النمو، احتراق حواف الأوراق، ضعف الإنبات. المحاصيل المناسبة: الحمضيات، الأفوكادو، الفراولة، الفاصوليا، الطماطم، النخيل. المزايا: تحمي الإنتاج في المناطق الجافة المالحة. القيود: تستهلك ماء أكثر، وتحتاج صرفاً جيداً وإلا ارتفع مستوى الماء الأرضي. مستوى الفعالية: متوسطة، والتكلفة: متوسطة.',
    'implementation_steps': '1) قياس ملوحة التربة وماء الري. 2) إضافة نحو 10–20% ماء زائداً (حسب احتياج الغسيل) مع صرف جيد. 3) تحسين الصرف وإضافة الجبس للتربة الصودية. 4) اختيار أصناف وأصول متحملة. 5) تجنب الري بمياه عالية الملوحة قدر الإمكان.',
    'recommended_timing': 'قبل الزراعة ودورياً في الموسم.',
    'frequency': 'كل 1–3 أشهر أو بحسب قياسات الملوحة، وقبل الزراعة.',
    'precautions': 'لا تغسل الأملاح دون نظام صرف. ملاحظة: النخيل والزيتون والتين أكثر تحملاً للملوحة من الحمضيات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr41',
    'name_ar': 'تحليل التربة والأوراق وتصحيح نقص العناصر',
    'name_en': 'Soil and Leaf Analysis for Nutrient Correction',
    'prevention_type': 'إدارة التربة والتغذية',
    'description': 'إجراء تحاليل دورية للتربة والأوراق لاكتشاف نقص العناصر الدقيقة وتصحيحه قبل ظهور الأعراض. يُستخدم ضد: الاصفرار الحديدي، نقص الزنك، عفن طرف الثمرة، ضعف الإزهار والعقد. المحاصيل المناسبة: الحمضيات، الخوخ، العنب، الطماطم، الفلفل، الذرة، الأفوكادو. المزايا: تعتمد على بيانات فعلية وتقلل الإفراط في التسميد. القيود: تتطلب مختبراً وتكلفة، ونتائجها تتأثر بجودة أخذ العينات. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) أخذ عينات تربة وأوراق ممثلة. 2) إرسالها لمختبر معتمد. 3) تصحيح النقص بالأسمدة المناسبة (حديد مخلبي، زنك، كالسيوم). 4) ضبط pH التربة لتحسين الامتصاص.',
    'recommended_timing': 'قبل الموسم أو في منتصفه حسب المحصول.',
    'frequency': 'مرة سنوياً للتربة والأوراق، ومرتين في المحاصيل المكثفة.',
    'precautions': 'لا تضف كميات عشوائية من الأسمدة الدقيقة دون تحليل. ملاحظة: تصحيح pH التربة قد يحل مشاكل نقص العناصر دون إضافة أسمدة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr42',
    'name_ar': 'انتظام الري لمنع تشقق الثمار وعفن الطرف',
    'name_en': 'Regular Irrigation Scheduling',
    'prevention_type': 'إدارة التربة والتغذية',
    'description': 'ري منتظم وثابت يمنع تذبذب رطوبة التربة الذي يسبب تشقق الثمار وعفن طرف الثمرة الزهري. يُستخدم ضد: تشقق الثمار، عفن طرف الثمرة الزهري، لفحة الشمس (جزئياً)، ذبول الإجهاد. المحاصيل المناسبة: الطماطم، الفلفل، البطيخ، الكرز، الرمان، العنب، الحمضيات. المزايا: تحسن الجودة وتقلل الفاقد. القيود: تتطلب متابعة وأجهزة قياس في المساحات الكبيرة. مستوى الفعالية: عالية، والتكلفة: منخفضة إلى متوسطة.',
    'implementation_steps': '1) وضع جدول ري ثابت اعتماداً على المناخ والمرحلة. 2) استخدام التنقيط وحساسات رطوبة التربة. 3) تجنب الجفاف الطويل ثم الري الغزير. 4) تغطية التربة لتثبيت الرطوبة.',
    'recommended_timing': 'طوال الموسم، وبخاصة عند تكوين الثمار.',
    'frequency': 'يومياً أو كل بضعة أيام بحسب المحصول والتربة.',
    'precautions': 'لا تزد الري عند ظهور تشقق لأن ذلك يزيده سوءاً. ملاحظة: يرتبط تشقق الثمار بتذبذب الرطوبة أكثر منه بكمية الماء الكلية.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr43',
    'name_ar': 'التظليل وحماية الثمار من لفحة الشمس',
    'name_en': 'Shading and Fruit Protection from Sunscald',
    'prevention_type': 'فيزيائية وميكانيكية',
    'description': 'حماية الثمار والأغصان من الشمس الحارقة بالتظليل أو إبقاء غطاء ورقي كافٍ. يُستخدم ضد: لفحة الشمس، تشقق القلف، تلون الثمار غير المنتظم. المحاصيل المناسبة: الرمان، التفاح، الطماطم، الفلفل، العنب، الحمضيات، الأفوكادو. المزايا: تحسن جودة الثمار وتخفض الفاقد. القيود: تكلفة الشباك، وقد تقلل التلون في بعض الفاكهة. مستوى الفعالية: متوسطة، والتكلفة: منخفضة إلى متوسطة.',
    'implementation_steps': '1) تجنب التقليم الجائر في الصيف. 2) استخدام شباك تظليل 20–30% في المناطق الشديدة الحرارة. 3) طلاء الجذوع بالجير. 4) تغطية الثمار المعرضة بأغطية ورقية خفيفة عند الحاجة.',
    'recommended_timing': 'قبل الصيف وأثناء موجات الحر.',
    'frequency': 'مرة قبل الصيف وأثناء موجات الحر.',
    'precautions': 'تجنب التظليل الزائد الذي يخفض السكر ويزيد الأمراض. ملاحظة: الأشجار الفتية والمقلمة تعاني أكثر من اللفحة.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr44',
    'name_ar': 'إزالة النباتات المصابة (التنقية)',
    'name_en': 'Roguing Infected Plants',
    'prevention_type': 'صحية ونظافة',
    'description': 'اقتلاع النباتات المصابة بالفيروسات أو الذبول أو الأمراض البكتيرية وإتلافها فور اكتشافها لمنع انتقال العدوى. يُستخدم ضد: فيروسات الطماطم والبطاطس والموز، الذبول البكتيري، ذبول بنما، العفن الأبيض، الحامول، الهالوك، درن الزيتون، شاركا. المحاصيل المناسبة: الطماطم، البطاطس، الموز، الفلفل، الخيار، الأشجار المثمرة. المزايا: تحافظ على الحقل من انتشار واسع وبتكلفة قليلة. القيود: تتطلب مراقبة مستمرة وعمالة، وتقل فعاليتها إذا كانت الإصابة منتشرة. مستوى الفعالية: عالية في المراحل المبكرة، والتكلفة: منخفضة.',
    'implementation_steps': '1) فحص الحقل أسبوعياً وتعليم النباتات المصابة. 2) اقتلاعها بجذورها ووضعها في أكياس مغلقة. 3) حرقها أو دفنها بعيداً عن الحقل. 4) تعقيم الأدوات واليدين بعد اللمس.',
    'recommended_timing': 'فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
    'frequency': 'فور ظهور الأعراض، مع فحص أسبوعي للحقل.',
    'precautions': 'لا تضع النباتات المصابة في أكوام سماد غير ناضجة. ملاحظة: تنفيذها مبكراً يمنع انتشار المرض بعد ذلك.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr45',
    'name_ar': 'المعاملة بعد الحصاد: التجفيف والتبريد والتخزين الجيد',
    'name_en': 'Postharvest Curing, Cooling and Storage',
    'prevention_type': 'ما بعد الحصاد',
    'description': 'إجراءات بعد الحصاد لتقليل التعفن: تجفيف الأبصال والدرنات (تعليج)، والتبريد السريع، وتخزين بظروف مناسبة. يُستخدم ضد: العفن الطري البكتيري، العفن الأخضر والأزرق، العفن الرمادي، الجرب الفضي، العفن الأسود، العفن البني، أنثراكنوز المانجو. المحاصيل المناسبة: البصل، الثوم، البطاطس، الحمضيات، التفاح، العنب، المانجو، الفراولة. المزايا: تقلل الفاقد التسويقي وتحافظ على الجودة. القيود: تتطلب معدات تبريد وتخزين، وطاقة. مستوى الفعالية: عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) حصاد في طقس جاف وبرفق لتجنب الجروح. 2) تعليج البصل 2–3 أسابيع بتهوية جيدة، وتعليج البطاطس 10–15 يوماً عند 10–15°م ورطوبة عالية. 3) تبريد الفاكهة بسرعة وتخزينها عند الحرارة المناسبة لكل نوع (البطاطس 4–10°م والفاكهة عادة 0–5°م حسب النوع). 4) تنظيف الصناديق والمخازن.',
    'recommended_timing': 'مباشرة بعد الحصاد.',
    'frequency': 'في كل دفعة حصاد.',
    'precautions': 'لا تخزن ثماراً مجروحة أو مصابة مع السليمة. ملاحظة: درجة الحرارة المثلى تختلف حسب النوع؛ حدد حسب التوصيات.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr46',
    'name_ar': 'الغمر بالماء الساخن للثمار بعد الحصاد',
    'name_en': 'Postharvest Hot Water Dip',
    'prevention_type': 'ما بعد الحصاد',
    'description': 'غمر الثمار في ماء ساخن لفترة قصيرة بعد الحصاد لتقليل الأمراض الكامنة مثل الأنثراكنوز. يُستخدم ضد: أنثراكنوز المانجو، العفن الذي يظهر عند النضج، العفن في الحمضيات (بدرجات أقل). المحاصيل المناسبة: المانجو، الحمضيات، البابايا. المزايا: بديل عن المبيدات بعد الحصاد ومناسب للتصدير. القيود: يحتاج ضبطاً دقيقاً للحرارة والزمن وإلا تلفت الثمار. مستوى الفعالية: متوسطة إلى عالية، والتكلفة: متوسطة.',
    'implementation_steps': '1) غمر ثمار المانجو في ماء عند نحو 52–55°م لمدة 5–10 دقائق حسب التوصيات. 2) تبريدها بسرعة بعد الغمر. 3) تجفيفها وتعبئتها وتخزينها بارداً. 4) ضبط الحرارة بدقة.',
    'recommended_timing': 'بعد الحصاد مباشرة وقبل التخزين.',
    'frequency': 'في كل دفعة حصاد قبل التخزين.',
    'precautions': 'لا تتجاوز الحرارة والزمن الموصى بهما لأنها تحرق الثمار. ملاحظة: تُستخدم أيضاً لمتطلبات الحجر الزراعي ضد ذبابة الفاكهة في بعض الدول.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr47',
    'name_ar': 'تجنب جروح الحصاد والتداول',
    'name_en': 'Avoiding Harvest Wounds',
    'prevention_type': 'ما بعد الحصاد',
    'description': 'تقليل الجروح والكدمات أثناء الحصاد والنقل والتعبئة لأن الجروح مدخل للفطريات والبكتيريا. يُستخدم ضد: العفن الأخضر والأزرق، العفن الطري، العفن الرمادي، العفن البني، الأنثراكنوز. المحاصيل المناسبة: الحمضيات، التفاح، الخوخ، البطاطس، الطماطم، العنب، الفراولة. المزايا: بسيطة ومنخفضة التكلفة وتقلل الفاقد بشكل كبير. القيود: تتطلب تدريب العمال ومراقبة. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) الحصاد بالأيدي المقلمة وبأدوات نظيفة. 2) تجنب إسقاط الثمار أو تكديسها. 3) استخدام صناديق ناعمة نظيفة. 4) فرز الثمار المجروحة وفصلها فوراً. 5) تقليل زمن الانتظار قبل التبريد.',
    'recommended_timing': 'أثناء الحصاد والفرز والتعبئة.',
    'frequency': 'في كل عملية حصاد وفرز وتعبئة.',
    'precautions': 'نظف الصناديق والأدوات بين الدفعات. ملاحظة: معظم أمراض ما بعد الحصاد تدخل عبر الجروح.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr48',
    'name_ar': 'تنظيف البذور من الحامول والهالوك',
    'name_en': 'Cleaning Seeds from Dodder and Broomrape',
    'prevention_type': 'زراعية',
    'description': 'فحص وتنقية بذور البرسيم والعدس والفول والخضروات من بذور الحامول ونباتات الهالوك الطفيلية قبل الزراعة. يُستخدم ضد: الحامول، الهالوك، بذور الحشائش الطفيلية. المحاصيل المناسبة: البرسيم، الفول، العدس، الطماطم، الباذنجان، الفلفل. المزايا: تمنع إدخال طفيليات يصعب علاجها لاحقاً. القيود: تتطلب غرابيل ومعدات تنظيف، ولا تكفي لقتل البذور الموجودة بالتربة. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) استخدام بذور معتمدة خالية من الحامول. 2) تمرير البذور على غرابيل خاصة. 3) تنظيف الآلات الزراعية قبل الانتقال بين الحقول. 4) إزالة بؤر الحامول يدوياً قبل إنتاجها للبذور.',
    'recommended_timing': 'قبل الزراعة.',
    'frequency': 'عند شراء كل دفعة بذور وقبل الزراعة.',
    'precautions': 'أتلف البؤر المصابة قبل أن تنتج بذوراً. ملاحظة: الوقاية بالتنظيف أسهل من مكافحة الطفيل بعد انتشاره.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
  {
    'id': 'pr49',
    'name_ar': 'قص الدبق وإزالة النباتات الطفيلية من الأشجار',
    'name_en': 'Pruning of Mistletoe',
    'prevention_type': 'زراعية',
    'description': 'إزالة الدبق من الأغصان بقصها أسفل نقطة الاتصال لتقليل استنزافه للماء والغذاء من الشجرة. يُستخدم ضد: الدبق (Viscum album). المحاصيل المناسبة: التفاح، الكمثرى، الجوز، الخوخ، الزيتون. المزايا: يخلص الشجرة من الطفيل ويحسن الإنتاج. القيود: تتطلب عمالة وصبراً لأن الدبق يعاود النمو إن بقي جزء منه. مستوى الفعالية: عالية، والتكلفة: منخفضة.',
    'implementation_steps': '1) تحديد الأغصان المصابة. 2) قص الغصن المصاب بطول 30–60 سم أسفل نقطة التعلق. 3) حرق المخلفات. 4) مراجعة الشجرة سنوياً وإبعاد الطيور الناشرة للبذور قدر الإمكان.',
    'recommended_timing': 'في الشتاء عند سكون الأشجار.',
    'frequency': 'مرة سنوياً في الشتاء، مع مراجعة سنوية.',
    'precautions': 'استخدم أدوات مطهرة وتجنب جروح التقليم المفتوحة. ملاحظة: إزالة الدبق من الغصن فقط دون قطعه قد لا تنجح.',
    'image_path': '---',
    'source': 'Amr',
    'created_at': '2026-12-06T00:00:00',
    'updated_at': '2026-12-06T00:00:00',
  },
];

// ==========================================
// ===== 5. Relationships (جداول الربط) =====
// ==========================================

// الربط بين النبات والمرض (أي مرض يصيب أي نبات)
const List<Map<String, Object?>> plantDiseasesSeedData = [
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القمح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، أغماد الأوراق، السنابل. الظروف المناسبة للمرض: حرارة 10–15°م، ورطوبة عالية وندى كثيف، وأمطار خفيفة، وزراعة أصناف حساسة بكثافة عالية.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الشعير بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، أغماد الأوراق، السنابل. الظروف المناسبة للمرض: حرارة 10–15°م، ورطوبة عالية وندى كثيف، وأمطار خفيفة، وزراعة أصناف حساسة بكثافة عالية.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب القمح بمستوى خطورة شديدة. الأجزاء المصابة: السيقان، أغماد الأوراق، الأوراق، السنابل. الظروف المناسبة للمرض: حرارة 20–30°م، ورطوبة عالية، وندى لساعات طويلة، وأصناف حساسة.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الشعير بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، أغماد الأوراق، الأوراق، السنابل. الظروف المناسبة للمرض: حرارة 20–30°م، ورطوبة عالية، وندى لساعات طويلة، وأصناف حساسة.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القمح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق وأغماد الأوراق. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وندى ليلي وأصناف حساسة.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشعير بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الأغماد، السنابل. الظروف المناسبة للمرض: حرارة 15–22°م ورطوبة جوية عالية (دون بلل الأوراق) وكثافة نباتية عالية وظل.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب القمح بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الأغماد، السنابل. الظروف المناسبة للمرض: حرارة 15–22°م ورطوبة جوية عالية (دون بلل الأوراق) وكثافة نباتية عالية وظل.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd5',  // اللفحة المتأخرة
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، السيقان، الثمار، الدرنات. الظروف المناسبة للمرض: حرارة 10–24°م، ورطوبة نسبية أكثر من 90%، وأمطار أو ندى كثيف لأكثر من 10 ساعات.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd5',  // اللفحة المتأخرة
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، السيقان، الثمار، الدرنات. الظروف المناسبة للمرض: حرارة 10–24°م، ورطوبة نسبية أكثر من 90%، وأمطار أو ندى كثيف لأكثر من 10 ساعات.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd5',  // اللفحة المتأخرة
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان، الثمار، الدرنات. الظروف المناسبة للمرض: حرارة 10–24°م، ورطوبة نسبية أكثر من 90%، وأمطار أو ندى كثيف لأكثر من 10 ساعات.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd6',  // اللفحة المبكرة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، الثمار. الظروف المناسبة للمرض: حرارة 24–29°م، وتبادل الجفاف والرطوبة، وإجهاد النبات وسوء التغذية.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd6',  // اللفحة المبكرة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، الثمار. الظروف المناسبة للمرض: حرارة 24–29°م، وتبادل الجفاف والرطوبة، وإجهاد النبات وسوء التغذية.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd6',  // اللفحة المبكرة
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان، الثمار. الظروف المناسبة للمرض: حرارة 24–29°م، وتبادل الجفاف والرطوبة، وإجهاد النبات وسوء التغذية.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، أحياناً الثمار. الظروف المناسبة للمرض: حرارة 20–28°م، ورطوبة جوية عالية مع جفاف أوراق، والزراعة المحمية.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، أحياناً الثمار. الظروف المناسبة للمرض: حرارة 20–28°م، ورطوبة جوية عالية مع جفاف أوراق، والزراعة المحمية.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان، أحياناً الثمار. الظروف المناسبة للمرض: حرارة 20–28°م، ورطوبة جوية عالية مع جفاف أوراق، والزراعة المحمية.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الأغصان الغضة، العناقيد. الظروف المناسبة للمرض: حرارة 20–25°م وأمطار أو ندى وليل رطب.',
  },
  {
    'plant_id': 'p131',  // العنب بلا بذور (تومبسون)
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بلا بذور (تومبسون) بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الأغصان الغضة، العناقيد. الظروف المناسبة للمرض: حرارة 20–25°م وأمطار أو ندى وليل رطب.',
  },
  {
    'plant_id': 'p78',  // العنب الأمريكي
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب الأمريكي بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الأغصان الغضة، العناقيد. الظروف المناسبة للمرض: حرارة 20–25°م وأمطار أو ندى وليل رطب.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، العناقيد، الأغصان الغضة. الظروف المناسبة للمرض: حرارة 20–27°م مع رطوبة معتدلة وظل وتكاثف نباتي.',
  },
  {
    'plant_id': 'p131',  // العنب بلا بذور (تومبسون)
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بلا بذور (تومبسون) بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، العناقيد، الأغصان الغضة. الظروف المناسبة للمرض: حرارة 20–27°م مع رطوبة معتدلة وظل وتكاثف نباتي.',
  },
  {
    'plant_id': 'p78',  // العنب الأمريكي
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب الأمريكي بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، العناقيد، الأغصان الغضة. الظروف المناسبة للمرض: حرارة 20–27°م مع رطوبة معتدلة وظل وتكاثف نباتي.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة شديدة. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p64',  // التوت الأزرق (بلوبيري)
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التوت الأزرق (بلوبيري) بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p65',  // العليق الأحمر (راسبيري)
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العليق الأحمر (راسبيري) بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p66',  // العليق الأسود (بلاك بيري)
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العليق الأسود (بلاك بيري) بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الخيار بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd10',  // العفن الرمادي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأزهار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وتكاثف الماء وسوء التهوية.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الحمص بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p19',  // العدس
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العدس بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p16',  // القطن
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القطن بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الخيار بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفول بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الأوراق. الظروف المناسبة للمرض: حرارة التربة 24–30°م، وتربة رملية حمضية، ونيماتودا الجذور.',
  },
  {
    'plant_id': 'p12',  // الزيتون
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الزيتون بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p16',  // القطن
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القطن بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب المشمش بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م، وتربة رطبة، وتناوب زراعي ضعيف.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة عالية. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p16',  // القطن
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القطن بمستوى خطورة عالية. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة عالية. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p3',  // الذرة الصفراء
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الذرة الصفراء بمستوى خطورة متوسطة. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p7',  // البصل
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البصل بمستوى خطورة متوسطة. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفول بمستوى خطورة متوسطة. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd13',  // سقوط البادرات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الحمص بمستوى خطورة متوسطة. الأجزاء المصابة: البذور، الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة باردة ورطبة، وغدق، وكثافة بذار، وسوء التهوية.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd14',  // جرب التفاح
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان الصغيرة. الظروف المناسبة للمرض: حرارة 10–25°م، وبلل الأوراق 9–10 ساعات فأكثر في الربيع.',
  },
  {
    'plant_id': 'p75',  // التفاح البري
    'disease_id': 'd14',  // جرب التفاح
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح البري بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان الصغيرة. الظروف المناسبة للمرض: حرارة 10–25°م، وبلل الأوراق 9–10 ساعات فأكثر في الربيع.',
  },
  {
    'plant_id': 'p12',  // الزيتون
    'disease_id': 'd15',  // عين الطاووس في الزيتون
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الزيتون بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأعناق. الظروف المناسبة للمرض: حرارة 15–20°م ورطوبة عالية وأمطار الخريف والربيع.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الحمص بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، السيقان، القرون، البذور. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p4',  // الأرز
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الأرز بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، العقد، العنق السنبلي، السنابل. الظروف المناسبة للمرض: حرارة 24–28°م ورطوبة أكثر من 90% وندى طويل وتسميد نيتروجيني عالٍ.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd18',  // التفحم السائب في القمح
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب القمح بمستوى خطورة متوسطة. الأجزاء المصابة: السنابل. الظروف المناسبة للمرض: حرارة 16–22°م ورطوبة عالية في وقت الإزهار.',
  },
  {
    'plant_id': 'p7',  // البصل
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البصل بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأبصال، قاعدة الساق. الظروف المناسبة للمرض: حرارة التربة 10–20°م ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p8',  // الثوم
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الثوم بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأبصال، قاعدة الساق. الظروف المناسبة للمرض: حرارة التربة 10–20°م ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، البراعم، الثمار الصغيرة. الظروف المناسبة للمرض: ربيع بارد رطب (حرارة 10–16°م) أثناء تفتح البراعم.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اللوز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، البراعم، الثمار الصغيرة. الظروف المناسبة للمرض: ربيع بارد رطب (حرارة 10–16°م) أثناء تفتح البراعم.',
  },
  {
    'plant_id': 'p58',  // النكتارين
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب النكتارين بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، البراعم، الثمار الصغيرة. الظروف المناسبة للمرض: ربيع بارد رطب (حرارة 10–16°م) أثناء تفتح البراعم.',
  },
  {
    'plant_id': 'p144',  // الدراق المسطح
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الدراق المسطح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، البراعم، الثمار الصغيرة. الظروف المناسبة للمرض: ربيع بارد رطب (حرارة 10–16°م) أثناء تفتح البراعم.',
  },
  {
    'plant_id': 'p30',  // المانجو
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'risk_level': 'عالية',
    'disease_notes': 'يصيب المانجو بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأوراق الغضة، الأغصان. الظروف المناسبة للمرض: حرارة 25–30°م ورطوبة عالية وأمطار أثناء الإزهار.',
  },
  {
    'plant_id': 'p32',  // الأفوكادو
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأفوكادو بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأوراق الغضة، الأغصان. الظروف المناسبة للمرض: حرارة 25–30°م ورطوبة عالية وأمطار أثناء الإزهار.',
  },
  {
    'plant_id': 'p45',  // البابايا
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البابايا بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأوراق الغضة، الأغصان. الظروف المناسبة للمرض: حرارة 25–30°م ورطوبة عالية وأمطار أثناء الإزهار.',
  },
  {
    'plant_id': 'p31',  // الجوافة
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الجوافة بمستوى خطورة متوسطة. الأجزاء المصابة: الأزهار، الثمار، الأوراق الغضة، الأغصان. الظروف المناسبة للمرض: حرارة 25–30°م ورطوبة عالية وأمطار أثناء الإزهار.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب التفاح بمستوى خطورة شديدة. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p22',  // الكمثرى
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الكمثرى بمستوى خطورة شديدة. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p61',  // الكمثرى الآسيوية (ناشي)
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الكمثرى الآسيوية (ناشي) بمستوى خطورة شديدة. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p43',  // السفرجل
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب السفرجل بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p56',  // الزعرور
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الزعرور بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p95',  // الأسكدنيا (المشمش الياباني الصيني)
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأسكدنيا (المشمش الياباني الصيني) بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p75',  // التفاح البري
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح البري بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p133',  // السفرجل الياباني
    'disease_id': 'd22',  // اللفحة النارية
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب السفرجل الياباني بمستوى خطورة متوسطة. الأجزاء المصابة: الأزهار، الأغصان الغضة، الأوراق، الثمار، الجذع. الظروف المناسبة للمرض: حرارة 18–29°م ورطوبة عالية وأمطار أثناء الإزهار وجروح الأنسجة.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p47',  // الليمون الأضاليا
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الليمون الأضاليا بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p48',  // البوملي
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البوملي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p135',  // الليمون الحلو (ليمون بلدي حلو)
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون الحلو (ليمون بلدي حلو) بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p128',  // البرتقال الدموي
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال الدموي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p46',  // النارنج
    'disease_id': 'd23',  // تقرح الحمضيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب النارنج بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار غزيرة ورياح وضرر حفار أوراق الحمضيات.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اللوز بمستوى خطورة عالية. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز بمستوى خطورة عالية. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p65',  // العليق الأحمر (راسبيري)
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العليق الأحمر (راسبيري) بمستوى خطورة عالية. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p66',  // العليق الأسود (بلاك بيري)
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العليق الأسود (بلاك بيري) بمستوى خطورة عالية. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب التفاح بمستوى خطورة متوسطة. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب المشمش بمستوى خطورة متوسطة. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p38',  // الجوز
    'disease_id': 'd24',  // التدرن التاجي
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الجوز بمستوى خطورة متوسطة. الأجزاء المصابة: عنق الجذر، الجذور، الجذع. الظروف المناسبة للمرض: تربة دافئة رطبة، وجروح الجذور أثناء النقل والزراعة.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة شديدة. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p7',  // البصل
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البصل بمستوى خطورة عالية. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الخيار بمستوى خطورة متوسطة. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p8',  // الثوم
    'disease_id': 'd25',  // العفن الطري البكتيري
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الثوم بمستوى خطورة متوسطة. الأجزاء المصابة: الدرنات، الأبصال، الثمار، السيقان. الظروف المناسبة للمرض: حرارة 25–30°م، وبلل الأنسجة وسوء التهوية وجروح الحصاد.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، الثمار. الظروف المناسبة للمرض: حرارة 24–30°م ورطوبة عالية وأمطار ورذاذ.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، الثمار. الظروف المناسبة للمرض: حرارة 24–30°م ورطوبة عالية وأمطار ورذاذ.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd27',  // الذبول البكتيري
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الدرنات. الظروف المناسبة للمرض: حرارة 28–35°م وتربة رطبة وإصابات الجذور بالنيماتودا.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd27',  // الذبول البكتيري
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الدرنات. الظروف المناسبة للمرض: حرارة 28–35°م وتربة رطبة وإصابات الجذور بالنيماتودا.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd27',  // الذبول البكتيري
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الدرنات. الظروف المناسبة للمرض: حرارة 28–35°م وتربة رطبة وإصابات الجذور بالنيماتودا.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd27',  // الذبول البكتيري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الجذور، الأوعية الناقلة، الساق، الدرنات. الظروف المناسبة للمرض: حرارة 28–35°م وتربة رطبة وإصابات الجذور بالنيماتودا.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الأزهار، النمو القمي. الظروف المناسبة للمرض: حرارة مرتفعة وتزايد أعداد الذبابة البيضاء وبقاء عوائل بديلة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الأزهار، النمو القمي. الظروف المناسبة للمرض: حرارة مرتفعة وتزايد أعداد الذبابة البيضاء وبقاء عوائل بديلة.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p29',  // الموز
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الموز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفول بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود أعداد كبيرة من المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القمح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الساق، السنابل. الظروف المناسبة للمرض: هجرة المن في الخريف وزراعة مبكرة وأعشاب عائلة.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشعير بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الساق، السنابل. الظروف المناسبة للمرض: هجرة المن في الخريف وزراعة مبكرة وأعشاب عائلة.',
  },
  {
    'plant_id': 'p3',  // الذرة الصفراء
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الذرة الصفراء بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الساق، السنابل. الظروف المناسبة للمرض: هجرة المن في الخريف وزراعة مبكرة وأعشاب عائلة.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب المشمش بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p25',  // البرقوق
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البرقوق بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p60',  // البرقوق الياباني
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البرقوق الياباني بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p59',  // برقوق الكرز
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب برقوق الكرز بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p58',  // النكتارين
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب النكتارين بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p144',  // الدراق المسطح
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الدراق المسطح بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p57',  // الأوميه (المشمش الياباني)
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الأوميه (المشمش الياباني) بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'risk_level': 'منخفضة',
    'disease_notes': 'يصيب اللوز بمستوى خطورة منخفضة. الأجزاء المصابة: الأوراق، الثمار، الأزهار. الظروف المناسبة للمرض: وجود مصدر الفيروس وأشجار مصابة وحشرة المن.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة شديدة. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة شديدة. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p47',  // الليمون الأضاليا
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الليمون الأضاليا بمستوى خطورة شديدة. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p48',  // البوملي
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البوملي بمستوى خطورة عالية. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p53',  // الكلمنتين
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكلمنتين بمستوى خطورة عالية. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p52',  // اليوسفي ساتسوما
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي ساتسوما بمستوى خطورة عالية. الأجزاء المصابة: الأوعية الناقلة، الأوراق، الأغصان. الظروف المناسبة للمرض: وجود حشرة المن وأصل النارنج الحساس.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الخيار بمستوى خطورة شديدة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p45',  // البابايا
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البابايا بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p27',  // التين
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التين بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفول بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd33',  // تعقد الجذور
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة (حرارة 20–30°م) ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: تذبذب الري، وجفاف أو غدق، وحرارة مرتفعة، وملوحة التربة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: تذبذب الري، وجفاف أو غدق، وحرارة مرتفعة، وملوحة التربة.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: تذبذب الري، وجفاف أو غدق، وحرارة مرتفعة، وملوحة التربة.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: تذبذب الري، وجفاف أو غدق، وحرارة مرتفعة، وملوحة التربة.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p32',  // الأفوكادو
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأفوكادو بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p22',  // الكمثرى
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكمثرى بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p64',  // التوت الأزرق (بلوبيري)
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التوت الأزرق (بلوبيري) بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب التفاح بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق الحديثة. الظروف المناسبة للمرض: تربة كلسية ورطبة ومضغوطة، وزيادة البيكربونات في ماء الري.',
  },
  {
    'plant_id': 'p29',  // الموز
    'disease_id': 'd36',  // ذبول بنما في الموز
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الموز بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الجذع الكاذب، الأوعية. الظروف المناسبة للمرض: تربة حمضية ورطبة، وحرارة 25–30°م.',
  },
  {
    'plant_id': 'p138',  // الموز الأحمر
    'disease_id': 'd36',  // ذبول بنما في الموز
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الموز الأحمر بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الجذع الكاذب، الأوعية. الظروف المناسبة للمرض: تربة حمضية ورطبة، وحرارة 25–30°م.',
  },
  {
    'plant_id': 'p29',  // الموز
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الموز بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 25–28°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p138',  // الموز الأحمر
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الموز الأحمر بمستوى خطورة عالية. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 25–28°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p117',  // البن (القهوة العربية)
    'disease_id': 'd38',  // صدأ البن
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البن (القهوة العربية) بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 21–25°م ورطوبة عالية وبلل الأوراق.',
  },
  {
    'plant_id': 'p32',  // الأفوكادو
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الأفوكادو بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، قاعدة الجذع. الظروف المناسبة للمرض: تربة غدقة، وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الجذور، قاعدة الجذع. الظروف المناسبة للمرض: تربة غدقة، وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الجذور، قاعدة الجذع. الظروف المناسبة للمرض: تربة غدقة، وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الجذور، قاعدة الجذع. الظروف المناسبة للمرض: تربة غدقة، وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p96',  // الأناناس
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأناناس بمستوى خطورة عالية. الأجزاء المصابة: الجذور، قاعدة الجذع. الظروف المناسبة للمرض: تربة غدقة، وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور، قاعدة الجذع. الظروف المناسبة للمرض: تربة غدقة، وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p13',  // نخيل التمر
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب نخيل التمر بمستوى خطورة شديدة. الأجزاء المصابة: الجذور، الأوعية، السعف. الظروف المناسبة للمرض: تربة رملية دافئة ورطوبة عالية.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd41',  // الجرب العادي في البطاطس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة متوسطة. الأجزاء المصابة: الدرنات. الظروف المناسبة للمرض: تربة قلوية جافة (pH أعلى من 5.5) ودرجة 15–25°م.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd42',  // الرايزوكتونيا في البطاطس (القشرة السوداء)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الدرنات، السيقان، الجذور. الظروف المناسبة للمرض: تربة باردة ورطبة (12–18°م)، وزراعة عميقة، وإنبات بطيء.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب المشمش بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p25',  // البرقوق
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرقوق بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p55',  // الكرز الحامض
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز الحامض بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p58',  // النكتارين
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب النكتارين بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p144',  // الدراق المسطح
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الدراق المسطح بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب اللوز بمستوى خطورة متوسطة. الأجزاء المصابة: الأزهار، الثمار، الأغصان. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أثناء الإزهار والنضج.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd44',  // صدأ الفول
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفول بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، القرون. الظروف المناسبة للمرض: حرارة 15–24°م ورطوبة عالية وندى.',
  },
  {
    'plant_id': 'p19',  // العدس
    'disease_id': 'd44',  // صدأ الفول
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العدس بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان، القرون. الظروف المناسبة للمرض: حرارة 15–24°م ورطوبة عالية وندى.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الفول بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، السيقان، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–20°م ورطوبة عالية وسقوط أمطار.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الفول بمستوى خطورة شديدة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رطبة وباردة نسبياً، وزراعة متكررة لمحاصيل عائلة.',
  },
  {
    'plant_id': 'p19',  // العدس
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العدس بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رطبة وباردة نسبياً، وزراعة متكررة لمحاصيل عائلة.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الحمص بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رطبة وباردة نسبياً، وزراعة متكررة لمحاصيل عائلة.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القمح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، أغماد الأوراق. الظروف المناسبة للمرض: حرارة 15–25°م وأمطار متكررة وبلل أوراق مطول.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القمح بمستوى خطورة عالية. الأجزاء المصابة: الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة رطبة قلوية قليلة الخصوبة وزراعة متتالية للحبوب.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الشعير بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور، قاعدة الساق. الظروف المناسبة للمرض: تربة رطبة قلوية قليلة الخصوبة وزراعة متتالية للحبوب.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشعير بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، أغماد الأوراق. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd50',  // الأرجوت
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب القمح بمستوى خطورة متوسطة. الأجزاء المصابة: السنابل (الأزهار). الظروف المناسبة للمرض: طقس بارد رطب أثناء الإزهار، وإزهار مفتوح.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd50',  // الأرجوت
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الشعير بمستوى خطورة متوسطة. الأجزاء المصابة: السنابل (الأزهار). الظروف المناسبة للمرض: طقس بارد رطب أثناء الإزهار، وإزهار مفتوح.',
  },
  {
    'plant_id': 'p3',  // الذرة الصفراء
    'disease_id': 'd51',  // لفحة الأوراق الشمالية في الذرة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الذرة الصفراء بمستوى خطورة عالية. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 18–27°م ورطوبة عالية وندى طويل.',
  },
  {
    'plant_id': 'p3',  // الذرة الصفراء
    'disease_id': 'd52',  // تفحم الذرة الشائع
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الذرة الصفراء بمستوى خطورة متوسطة. الأجزاء المصابة: الكيزان، الحرير، الأوراق، الشيابة (النورة الذكرية). الظروف المناسبة للمرض: حرارة 26–34°م وتربة غنية بالنيتروجين وإجهاد مائي.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفول بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p19',  // العدس
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العدس بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الحمص بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الثمار، الأزهار، القرون. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وأوراق مبللة وظروف باردة رطبة.',
  },
  {
    'plant_id': 'p4',  // الأرز
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأرز بمستوى خطورة عالية. الأجزاء المصابة: أغماد الأوراق، الأوراق، الساق. الظروف المناسبة للمرض: حرارة 28–32°م ورطوبة عالية وكثافة شتل وتسميد نيتروجيني عالٍ.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان، الكؤوس. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وأمطار أو ري رشاش.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd56',  // العفن الورقي في الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، أحياناً الأزهار والثمار. الظروف المناسبة للمرض: حرارة 22–25°م ورطوبة فوق 85% وسوء تهوية.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 20–30°م، ورطوبة جوية معتدلة إلى عالية.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 20–30°م، ورطوبة جوية معتدلة إلى عالية.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 20–30°م، ورطوبة جوية معتدلة إلى عالية.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار ورطوبة عالية.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار ورطوبة عالية.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، السيقان. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار ورطوبة عالية.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وندى.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة عالية. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وندى.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الأوراق. الظروف المناسبة للمرض: حرارة 15–25°م ورطوبة عالية وندى.',
  },
  {
    'plant_id': 'p7',  // البصل
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البصل بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الشماريخ. الظروف المناسبة للمرض: حرارة 8–20°م ورطوبة عالية وندى كثيف.',
  },
  {
    'plant_id': 'p8',  // الثوم
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الثوم بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الشماريخ. الظروف المناسبة للمرض: حرارة 8–20°م ورطوبة عالية وندى كثيف.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd61',  // لفحة فومبسيس في الباذنجان
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، السيقان، الثمار. الظروف المناسبة للمرض: حرارة 25–30°م ورطوبة عالية.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
  },
  {
    'plant_id': 'p128',  // البرتقال الدموي
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال الدموي بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
  },
  {
    'plant_id': 'p135',  // الليمون الحلو (ليمون بلدي حلو)
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الليمون الحلو (ليمون بلدي حلو) بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م وأمطار صيفية وأوراق متساقطة مصابة.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p48',  // البوملي
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البوملي بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p52',  // اليوسفي ساتسوما
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي ساتسوما بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p53',  // الكلمنتين
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكلمنتين بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p47',  // الليمون الأضاليا
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون الأضاليا بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p128',  // البرتقال الدموي
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال الدموي بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: حرارة 20–25°م ورطوبة عالية وجروح القشرة.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الجذع، الجذور، الأغصان الكبيرة. الظروف المناسبة للمرض: تربة غدقة ورطبة، وحرارة 18–28°م، وجروح الجذع.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الجذع، الجذور، الأغصان الكبيرة. الظروف المناسبة للمرض: تربة غدقة ورطبة، وحرارة 18–28°م، وجروح الجذع.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الجذع، الجذور، الأغصان الكبيرة. الظروف المناسبة للمرض: تربة غدقة ورطبة، وحرارة 18–28°م، وجروح الجذع.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة عالية. الأجزاء المصابة: الجذع، الجذور، الأغصان الكبيرة. الظروف المناسبة للمرض: تربة غدقة ورطبة، وحرارة 18–28°م، وجروح الجذع.',
  },
  {
    'plant_id': 'p13',  // نخيل التمر
    'disease_id': 'd65',  // الخياس (عفن طلع النخيل)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب نخيل التمر بمستوى خطورة عالية. الأجزاء المصابة: النورات (الطلع)، قنابات الطلع. الظروف المناسبة للمرض: أمطار شتوية وربيعية ورطوبة عالية وبرودة.',
  },
  {
    'plant_id': 'p12',  // الزيتون
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الزيتون بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق، الأغصان. الظروف المناسبة للمرض: حرارة 15–25°م وأمطار الخريف والرطوبة العالية.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd67',  // تبقع أوراق الكرز
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الأعناق، الثمار. الظروف المناسبة للمرض: حرارة 15–25°م وأمطار الربيع.',
  },
  {
    'plant_id': 'p55',  // الكرز الحامض
    'disease_id': 'd67',  // تبقع أوراق الكرز
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز الحامض بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الأعناق، الثمار. الظروف المناسبة للمرض: حرارة 15–25°م وأمطار الربيع.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: حرارة 10–25°م ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p75',  // التفاح البري
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب التفاح البري بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: حرارة 10–25°م ورطوبة معتدلة.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd69',  // العفن الأسود في العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق، الأغصان. الظروف المناسبة للمرض: حرارة 20–27°م وأمطار متكررة وبلل أوراق.',
  },
  {
    'plant_id': 'p78',  // العنب الأمريكي
    'disease_id': 'd69',  // العفن الأسود في العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب الأمريكي بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق، الأغصان. الظروف المناسبة للمرض: حرارة 20–27°م وأمطار متكررة وبلل أوراق.',
  },
  {
    'plant_id': 'p131',  // العنب بلا بذور (تومبسون)
    'disease_id': 'd69',  // العفن الأسود في العنب
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب بلا بذور (تومبسون) بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الأغصان. الظروف المناسبة للمرض: حرارة 20–27°م وأمطار متكررة وبلل أوراق.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الخشب، الأغصان، الأذرع. الظروف المناسبة للمرض: أمطار شتوية وجروح تقليم مفتوحة.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب المشمش بمستوى خطورة عالية. الأجزاء المصابة: الخشب، الأغصان، الأذرع. الظروف المناسبة للمرض: أمطار شتوية وجروح تقليم مفتوحة.',
  },
  {
    'plant_id': 'p131',  // العنب بلا بذور (تومبسون)
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بلا بذور (تومبسون) بمستوى خطورة عالية. الأجزاء المصابة: الخشب، الأغصان، الأذرع. الظروف المناسبة للمرض: أمطار شتوية وجروح تقليم مفتوحة.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة عالية. الأجزاء المصابة: التاج، الجذور. الظروف المناسبة للمرض: تربة باردة رطبة وسوء الصرف.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd72',  // الجرب الفضي في البطاطس
    'risk_level': 'منخفضة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة منخفضة. الأجزاء المصابة: الدرنات. الظروف المناسبة للمرض: تخزين دافئ رطب وتربة مصابة.',
  },
  {
    'plant_id': 'p16',  // القطن
    'disease_id': 'd73',  // اللفحة الزاوية في القطن
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القطن بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، السيقان، اللوزات. الظروف المناسبة للمرض: حرارة 25–35°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd74',  // الساق السوداء في البطاطس
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الساق، الدرنات. الظروف المناسبة للمرض: تربة باردة رطبة (حرارة 15–20°م) وغدق.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: حرارة 24–28°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: حرارة 24–28°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الشمام بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: حرارة 24–28°م ورطوبة عالية وأمطار.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب المشمش بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p25',  // البرقوق
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرقوق بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p55',  // الكرز الحامض
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز الحامض بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p59',  // برقوق الكرز
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب برقوق الكرز بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p60',  // البرقوق الياباني
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرقوق الياباني بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب اللوز بمستوى خطورة متوسطة. الأجزاء المصابة: الأغصان، البراعم، الأزهار، الثمار. الظروف المناسبة للمرض: طقس بارد رطب (10–20°م) وصقيع وأمطار.',
  },
  {
    'plant_id': 'p4',  // الأرز
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الأرز بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، البادرات. الظروف المناسبة للمرض: حرارة 25–34°م ورطوبة عالية وأمطار ورياح.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p53',  // الكلمنتين
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الكلمنتين بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p48',  // البوملي
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البوملي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p52',  // اليوسفي ساتسوما
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي ساتسوما بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p47',  // الليمون الأضاليا
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون الأضاليا بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p129',  // الليم الكافير
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليم الكافير بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p46',  // النارنج
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب النارنج بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p128',  // البرتقال الدموي
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال الدموي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p135',  // الليمون الحلو (ليمون بلدي حلو)
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون الحلو (ليمون بلدي حلو) بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، الجذور، اللحاء. الظروف المناسبة للمرض: وجود الحشرة الناقلة وأشجار مصابة وشتلات.',
  },
  {
    'plant_id': 'p12',  // الزيتون
    'disease_id': 'd79',  // درن الزيتون
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الزيتون بمستوى خطورة عالية. الأجزاء المصابة: الأغصان، الفروع، الأوراق. الظروف المناسبة للمرض: طقس بارد رطب وجروح الصقيع والتقليم والجني.',
  },
  {
    'plant_id': 'p38',  // الجوز
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجوز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الأزهار الأنثوية، الثمار، الأغصان. الظروف المناسبة للمرض: ربيع رطب (حرارة 15–25°م) وأمطار أثناء الإزهار.',
  },
  {
    'plant_id': 'p86',  // الجوز الأسود
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الجوز الأسود بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الأزهار الأنثوية، الثمار، الأغصان. الظروف المناسبة للمرض: ربيع رطب (حرارة 15–25°م) وأمطار أثناء الإزهار.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: ملامسة النباتات المصابة والأدوات والأيدي.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: ملامسة النباتات المصابة والأدوات والأيدي.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود التربس والحشائش العائلة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود التربس والحشائش العائلة.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار، النمو القمي. الظروف المناسبة للمرض: وجود التربس والحشائش العائلة.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الدرنات. الظروف المناسبة للمرض: وجود المن وتقاوي مصابة.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd84',  // فيروس البطاطس Y
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الدرنات. الظروف المناسبة للمرض: أعداد كبيرة من المن وتقاوي مصابة.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd84',  // فيروس البطاطس Y
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الدرنات. الظروف المناسبة للمرض: أعداد كبيرة من المن وتقاوي مصابة.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd84',  // فيروس البطاطس Y
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الدرنات. الظروف المناسبة للمرض: أعداد كبيرة من المن وتقاوي مصابة.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd84',  // فيروس البطاطس Y
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الدرنات. الظروف المناسبة للمرض: أعداد كبيرة من المن وتقاوي مصابة.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: وجود المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: وجود المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الثمار. الظروف المناسبة للمرض: وجود المن وحشائش عائلة.',
  },
  {
    'plant_id': 'p29',  // الموز
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الموز بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الجذع الكاذب. الظروف المناسبة للمرض: وجود المن وفسائل مصابة.',
  },
  {
    'plant_id': 'p138',  // الموز الأحمر
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الموز الأحمر بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الجذع الكاذب. الظروف المناسبة للمرض: وجود المن وفسائل مصابة.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفول بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، النمو القمي. الظروف المناسبة للمرض: وجود المن وعوائل برية.',
  },
  {
    'plant_id': 'p19',  // العدس
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العدس بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، النمو القمي. الظروف المناسبة للمرض: وجود المن وعوائل برية.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الحمص بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، النمو القمي. الظروف المناسبة للمرض: وجود المن وعوائل برية.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، العناقيد. الظروف المناسبة للمرض: عقل مصابة وبق دقيق.',
  },
  {
    'plant_id': 'p131',  // العنب بلا بذور (تومبسون)
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العنب بلا بذور (تومبسون) بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، العناقيد. الظروف المناسبة للمرض: عقل مصابة وبق دقيق.',
  },
  {
    'plant_id': 'p78',  // العنب الأمريكي
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب الأمريكي بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، العناقيد. الظروف المناسبة للمرض: عقل مصابة وبق دقيق.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p3',  // الذرة الصفراء
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الذرة الصفراء بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب القمح بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الشعير بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p35',  // الجريب فروت
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجريب فروت بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p128',  // البرتقال الدموي
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال الدموي بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p135',  // الليمون الحلو (ليمون بلدي حلو)
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون الحلو (ليمون بلدي حلو) بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p46',  // النارنج
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب النارنج بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية دافئة ورطبة.',
  },
  {
    'plant_id': 'p1',  // القمح
    'disease_id': 'd91',  // نيماتودا الحويصلات في الحبوب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب القمح بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة طميية رملية وبرودة.',
  },
  {
    'plant_id': 'p2',  // الشعير
    'disease_id': 'd91',  // نيماتودا الحويصلات في الحبوب
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشعير بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة طميية رملية وبرودة.',
  },
  {
    'plant_id': 'p28',  // الرمان
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الرمان بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p32',  // الأفوكادو
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأفوكادو بمستوى خطورة عالية. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب التفاح بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الليمون بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd92',  // لفحة الشمس
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار، الأوراق، الجذع. الظروف المناسبة للمرض: حرارة فوق 35°م وجفاف وتعرض مباشر.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p28',  // الرمان
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الرمان بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p100',  // الليتشي
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليتشي بمستوى خطورة عالية. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب التفاح بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd93',  // تشقق الثمار
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة متوسطة. الأجزاء المصابة: الثمار. الظروف المناسبة للمرض: ري غير منتظم، وأمطار بعد جفاف، ونمو سريع.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب اللوز بمستوى خطورة شديدة. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p24',  // المشمش
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب المشمش بمستوى خطورة شديدة. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الليمون بمستوى خطورة شديدة. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرز بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p32',  // الأفوكادو
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأفوكادو بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p30',  // المانجو
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب المانجو بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p29',  // الموز
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الموز بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p31',  // الجوافة
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجوافة بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p107',  // الكرمبولا (فاكهة النجمة)
    'disease_id': 'd94',  // ضرر الصقيع
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكرمبولا (فاكهة النجمة) بمستوى خطورة عالية. الأجزاء المصابة: الأزهار، البراعم، الأوراق، الثمار. الظروف المناسبة للمرض: ليالٍ صافية وهادئة، وأزهار مبكرة.',
  },
  {
    'plant_id': 'p32',  // الأفوكادو
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الأفوكادو بمستوى خطورة شديدة. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p40',  // الفراولة
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفراولة بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اللوز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب التفاح بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd95',  // ضرر الملوحة
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق، الجذور. الظروف المناسبة للمرض: ري بماء مالح، وتصريف ضعيف، وجفاف.',
  },
  {
    'plant_id': 'p15',  // البرتقال
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البرتقال بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p33',  // الليمون
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الليمون بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p34',  // اليوسفي
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب اليوسفي بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p3',  // الذرة الصفراء
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الذرة الصفراء بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p4',  // الأرز
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الأرز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p38',  // الجوز
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجوز بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p81',  // البقان
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البقان بمستوى خطورة عالية. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p14',  // العنب
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب العنب بمستوى خطورة متوسطة. الأجزاء المصابة: الأوراق الحديثة، الأغصان. الظروف المناسبة للمرض: تربة قلوية، وزيادة الفوسفور، وتربة باردة.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd97',  // الحامول
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd97',  // الحامول
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p19',  // العدس
    'disease_id': 'd97',  // الحامول
    'risk_level': 'عالية',
    'disease_notes': 'يصيب العدس بمستوى خطورة عالية. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd97',  // الحامول
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd97',  // الحامول
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p18',  // الفول
    'disease_id': 'd97',  // الحامول
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفول بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p20',  // الحمص
    'disease_id': 'd97',  // الحامول
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الحمص بمستوى خطورة متوسطة. الأجزاء المصابة: السيقان، الأوراق. الظروف المناسبة للمرض: حرارة 20–30°م ورطوبة معتدلة، ووجود بذور في التقاوي.',
  },
  {
    'plant_id': 'p5',  // الطماطم
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'شديدة',
    'disease_notes': 'يصيب الطماطم بمستوى خطورة شديدة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p11',  // الباذنجان
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الباذنجان بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p9',  // الخيار
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الخيار بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p41',  // البطيخ
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب البطيخ بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p42',  // الشمام
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الشمام بمستوى خطورة عالية. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p10',  // الفلفل
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الفلفل بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p6',  // البطاطس
    'disease_id': 'd98',  // الهالوك على الطماطم
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البطاطس بمستوى خطورة متوسطة. الأجزاء المصابة: الجذور. الظروف المناسبة للمرض: تربة رملية جافة نسبياً وحرارة 20–30°م.',
  },
  {
    'plant_id': 'p21',  // التفاح
    'disease_id': 'd99',  // الدبق
    'risk_level': 'عالية',
    'disease_notes': 'يصيب التفاح بمستوى خطورة عالية. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p22',  // الكمثرى
    'disease_id': 'd99',  // الدبق
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الكمثرى بمستوى خطورة عالية. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p38',  // الجوز
    'disease_id': 'd99',  // الدبق
    'risk_level': 'عالية',
    'disease_notes': 'يصيب الجوز بمستوى خطورة عالية. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p23',  // الخوخ
    'disease_id': 'd99',  // الدبق
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الخوخ بمستوى خطورة متوسطة. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p12',  // الزيتون
    'disease_id': 'd99',  // الدبق
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الزيتون بمستوى خطورة متوسطة. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p36',  // اللوز
    'disease_id': 'd99',  // الدبق
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب اللوز بمستوى خطورة متوسطة. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p26',  // الكرز
    'disease_id': 'd99',  // الدبق
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب الكرز بمستوى خطورة متوسطة. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
  {
    'plant_id': 'p25',  // البرقوق
    'disease_id': 'd99',  // الدبق
    'risk_level': 'متوسطة',
    'disease_notes': 'يصيب البرقوق بمستوى خطورة متوسطة. الأجزاء المصابة: الأغصان. الظروف المناسبة للمرض: أشجار مسنة وطيور تنقل البذور.',
  },
];

// الربط بين المرض وطريقة الوقاية
const List<Map<String, Object?>> diseasePreventionSeedData = [
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 7,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd5',  // اللفحة المتأخرة
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd5',  // اللفحة المتأخرة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd5',  // اللفحة المتأخرة
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd5',  // اللفحة المتأخرة
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd5',  // اللفحة المتأخرة
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd5',  // اللفحة المتأخرة
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd6',  // اللفحة المبكرة
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd6',  // اللفحة المبكرة
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd6',  // اللفحة المبكرة
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd6',  // اللفحة المبكرة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd6',  // اللفحة المبكرة
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd6',  // اللفحة المبكرة
    'prevention_id': 'pr26',  // التغطية بالمهاد (الملش)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd10',  // العفن الرمادي
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd10',  // العفن الرمادي
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd10',  // العفن الرمادي
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: أثناء الحصاد والفرز والتعبئة.',
  },
  {
    'disease_id': 'd10',  // العفن الرمادي
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd10',  // العفن الرمادي
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd10',  // العفن الرمادي
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: وقائياً مع الزراعة وفي بداية الموسم.',
  },
  {
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd13',  // سقوط البادرات
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd13',  // سقوط البادرات
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd13',  // سقوط البادرات
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd13',  // سقوط البادرات
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: وقائياً مع الزراعة وفي بداية الموسم.',
  },
  {
    'disease_id': 'd13',  // سقوط البادرات
    'prevention_id': 'pr37',  // نظافة ماء الري
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم وطوال فترة الري.',
  },
  {
    'disease_id': 'd13',  // سقوط البادرات
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd14',  // جرب التفاح
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd14',  // جرب التفاح
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd14',  // جرب التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd14',  // جرب التفاح
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd14',  // جرب التفاح
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd15',  // عين الطاووس في الزيتون
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd15',  // عين الطاووس في الزيتون
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd15',  // عين الطاووس في الزيتون
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd15',  // عين الطاووس في الزيتون
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd16',  // لفحة الأسكوكيتا في الحمص
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd18',  // التفحم السائب في القمح
    'prevention_id': 'pr18',  // المعالجة بالماء الساخن للبذور
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd18',  // التفحم السائب في القمح
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd18',  // التفحم السائب في القمح
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd18',  // التفحم السائب في القمح
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'prevention_id': 'pr37',  // نظافة ماء الري
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم وطوال فترة الري.',
  },
  {
    'disease_id': 'd19',  // العفن الأبيض في البصل والثوم
    'prevention_id': 'pr38',  // نظافة المداخل: مغاطس الأقدام وغسل المركبات
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند كل دخول، وخصوصاً بين المزارع.',
  },
  {
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'prevention_id': 'pr46',  // الغمر بالماء الساخن للثمار بعد الحصاد
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد مباشرة وقبل التخزين.',
  },
  {
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: أثناء الحصاد والفرز والتعبئة.',
  },
  {
    'disease_id': 'd22',  // اللفحة النارية
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd22',  // اللفحة النارية
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd22',  // اللفحة النارية
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd22',  // اللفحة النارية
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd22',  // اللفحة النارية
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd22',  // اللفحة النارية
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd23',  // تقرح الحمضيات
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd23',  // تقرح الحمضيات
    'prevention_id': 'pr25',  // مصدات الرياح
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل إنشاء البستان أو في الشتاء.',
  },
  {
    'disease_id': 'd23',  // تقرح الحمضيات
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd23',  // تقرح الحمضيات
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd23',  // تقرح الحمضيات
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd23',  // تقرح الحمضيات
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd24',  // التدرن التاجي
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd24',  // التدرن التاجي
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd24',  // التدرن التاجي
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd24',  // التدرن التاجي
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd25',  // العفن الطري البكتيري
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: أثناء الحصاد والفرز والتعبئة.',
  },
  {
    'disease_id': 'd25',  // العفن الطري البكتيري
    'prevention_id': 'pr45',  // المعاملة بعد الحصاد: التجفيف والتبريد والتخزين الجيد
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: مباشرة بعد الحصاد.',
  },
  {
    'disease_id': 'd25',  // العفن الطري البكتيري
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd25',  // العفن الطري البكتيري
    'prevention_id': 'pr37',  // نظافة ماء الري
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم وطوال فترة الري.',
  },
  {
    'disease_id': 'd25',  // العفن الطري البكتيري
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'prevention_id': 'pr18',  // المعالجة بالماء الساخن للبذور
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr37',  // نظافة ماء الري
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم وطوال فترة الري.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr38',  // نظافة المداخل: مغاطس الأقدام وغسل المركبات
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند كل دخول، وخصوصاً بين المزارع.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd27',  // الذبول البكتيري
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 7,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr20',  // الشباك الواقية من الحشرات
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة وطوال الموسم، خصوصاً في المشاتل.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr21',  // المصائد اللاصقة والفرمونية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من بداية الموسم أو قبل الزراعة.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr39',  // استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند إنشاء المزرعة أو التجديد.',
  },
  {
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 7,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'prevention_id': 'pr20',  // الشباك الواقية من الحشرات
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وطوال الموسم، خصوصاً في المشاتل.',
  },
  {
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'prevention_id': 'pr39',  // استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند إنشاء المزرعة أو التجديد.',
  },
  {
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd31',  // مرض شاركا (جدري البرقوق)
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'prevention_id': 'pr39',  // استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند إنشاء المزرعة أو التجديد.',
  },
  {
    'disease_id': 'd33',  // تعقد الجذور
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd33',  // تعقد الجذور
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd33',  // تعقد الجذور
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd33',  // تعقد الجذور
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd33',  // تعقد الجذور
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd34',  // عفن طرف الثمرة الزهري
    'prevention_id': 'pr26',  // التغطية بالمهاد (الملش)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'prevention_id': 'pr40',  // غسيل الأملاح وإدارة الملوحة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة ودورياً في الموسم.',
  },
  {
    'disease_id': 'd36',  // ذبول بنما في الموز
    'prevention_id': 'pr38',  // نظافة المداخل: مغاطس الأقدام وغسل المركبات
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند كل دخول، وخصوصاً بين المزارع.',
  },
  {
    'disease_id': 'd36',  // ذبول بنما في الموز
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd36',  // ذبول بنما في الموز
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd36',  // ذبول بنما في الموز
    'prevention_id': 'pr39',  // استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند إنشاء المزرعة أو التجديد.',
  },
  {
    'disease_id': 'd36',  // ذبول بنما في الموز
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd36',  // ذبول بنما في الموز
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'prevention_id': 'pr35',  // إدارة مقاومة المبيدات بالتناوب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم في برنامج الرش.',
  },
  {
    'disease_id': 'd38',  // صدأ البن
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd38',  // صدأ البن
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd38',  // صدأ البن
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd38',  // صدأ البن
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd38',  // صدأ البن
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: وقائياً مع الزراعة وفي بداية الموسم.',
  },
  {
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'prevention_id': 'pr29',  // التسميد الحيوي بالفطر الجذري (الميكوريزا)
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند الشتل أو زراعة البذور.',
  },
  {
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'prevention_id': 'pr38',  // نظافة المداخل: مغاطس الأقدام وغسل المركبات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند كل دخول، وخصوصاً بين المزارع.',
  },
  {
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd40',  // مرض البيوض (ذبول النخيل)
    'prevention_id': 'pr37',  // نظافة ماء الري
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم وطوال فترة الري.',
  },
  {
    'disease_id': 'd41',  // الجرب العادي في البطاطس
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd41',  // الجرب العادي في البطاطس
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd41',  // الجرب العادي في البطاطس
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd41',  // الجرب العادي في البطاطس
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd41',  // الجرب العادي في البطاطس
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd42',  // الرايزوكتونيا في البطاطس (القشرة السوداء)
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd42',  // الرايزوكتونيا في البطاطس (القشرة السوداء)
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd42',  // الرايزوكتونيا في البطاطس (القشرة السوداء)
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd42',  // الرايزوكتونيا في البطاطس (القشرة السوداء)
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd42',  // الرايزوكتونيا في البطاطس (القشرة السوداء)
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: أثناء الحصاد والفرز والتعبئة.',
  },
  {
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'prevention_id': 'pr35',  // إدارة مقاومة المبيدات بالتناوب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم في برنامج الرش.',
  },
  {
    'disease_id': 'd44',  // صدأ الفول
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd44',  // صدأ الفول
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd44',  // صدأ الفول
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd44',  // صدأ الفول
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd44',  // صدأ الفول
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'prevention_id': 'pr48',  // تنظيف البذور من الحامول والهالوك
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة.',
  },
  {
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd46',  // الهالوك على الفول والعدس
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd48',  // عفن الجذور والتاج في الحبوب (القدم السوداء)
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd50',  // الأرجوت
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd50',  // الأرجوت
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd50',  // الأرجوت
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd50',  // الأرجوت
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd51',  // لفحة الأوراق الشمالية في الذرة
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd51',  // لفحة الأوراق الشمالية في الذرة
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd51',  // لفحة الأوراق الشمالية في الذرة
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd51',  // لفحة الأوراق الشمالية في الذرة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd52',  // تفحم الذرة الشائع
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd52',  // تفحم الذرة الشائع
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd52',  // تفحم الذرة الشائع
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd52',  // تفحم الذرة الشائع
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'prevention_id': 'pr26',  // التغطية بالمهاد (الملش)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd56',  // العفن الورقي في الطماطم
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd56',  // العفن الورقي في الطماطم
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd56',  // العفن الورقي في الطماطم
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd56',  // العفن الورقي في الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'prevention_id': 'pr45',  // المعاملة بعد الحصاد: التجفيف والتبريد والتخزين الجيد
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: مباشرة بعد الحصاد.',
  },
  {
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'prevention_id': 'pr22',  // ضبط الرطوبة والتهوية في البيوت المحمية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: يومياً وبخاصة في الشتاء.',
  },
  {
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd61',  // لفحة فومبسيس في الباذنجان
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd61',  // لفحة فومبسيس في الباذنجان
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd61',  // لفحة فومبسيس في الباذنجان
    'prevention_id': 'pr18',  // المعالجة بالماء الساخن للبذور
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd61',  // لفحة فومبسيس في الباذنجان
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd62',  // البقع السوداء في الحمضيات
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: أثناء الحصاد والفرز والتعبئة.',
  },
  {
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'prevention_id': 'pr45',  // المعاملة بعد الحصاد: التجفيف والتبريد والتخزين الجيد
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: مباشرة بعد الحصاد.',
  },
  {
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'prevention_id': 'pr23',  // طلاء الجذوع بالجير
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الصيف أو بعد الحصاد.',
  },
  {
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd65',  // الخياس (عفن طلع النخيل)
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd65',  // الخياس (عفن طلع النخيل)
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd65',  // الخياس (عفن طلع النخيل)
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd65',  // الخياس (عفن طلع النخيل)
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd67',  // تبقع أوراق الكرز
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd67',  // تبقع أوراق الكرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd67',  // تبقع أوراق الكرز
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd67',  // تبقع أوراق الكرز
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd69',  // العفن الأسود في العنب
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd69',  // العفن الأسود في العنب
    'prevention_id': 'pr12',  // المسافات الزراعية المناسبة وكثافة النباتات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd69',  // العفن الأسود في العنب
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd69',  // العفن الأسود في العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd69',  // العفن الأسود في العنب
    'prevention_id': 'pr16',  // التنبؤ بالأمراض وإنذارها المبكر بالطقس
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، خصوصاً في الربيع.',
  },
  {
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd70',  // موت الأفرع في العنب (يوتيبا)
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'prevention_id': 'pr26',  // التغطية بالمهاد (الملش)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: وقائياً مع الزراعة وفي بداية الموسم.',
  },
  {
    'disease_id': 'd72',  // الجرب الفضي في البطاطس
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd72',  // الجرب الفضي في البطاطس
    'prevention_id': 'pr45',  // المعاملة بعد الحصاد: التجفيف والتبريد والتخزين الجيد
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: مباشرة بعد الحصاد.',
  },
  {
    'disease_id': 'd72',  // الجرب الفضي في البطاطس
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd72',  // الجرب الفضي في البطاطس
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd72',  // الجرب الفضي في البطاطس
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: أثناء الحصاد والفرز والتعبئة.',
  },
  {
    'disease_id': 'd73',  // اللفحة الزاوية في القطن
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd73',  // اللفحة الزاوية في القطن
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd73',  // اللفحة الزاوية في القطن
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd73',  // اللفحة الزاوية في القطن
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd73',  // اللفحة الزاوية في القطن
    'prevention_id': 'pr8',  // إزالة بقايا المحصول المصابة والتخلص منها
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: بعد الحصاد وقبل بداية الموسم التالي.',
  },
  {
    'disease_id': 'd74',  // الساق السوداء في البطاطس
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd74',  // الساق السوداء في البطاطس
    'prevention_id': 'pr5',  // التصريف الجيد والمصاطب المرتفعة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند تجهيز الأرض قبل الزراعة.',
  },
  {
    'disease_id': 'd74',  // الساق السوداء في البطاطس
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd74',  // الساق السوداء في البطاطس
    'prevention_id': 'pr45',  // المعاملة بعد الحصاد: التجفيف والتبريد والتخزين الجيد
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: مباشرة بعد الحصاد.',
  },
  {
    'disease_id': 'd74',  // الساق السوداء في البطاطس
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd75',  // البقع الزاويّة البكتيرية في القرعيات
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل ظهور الأعراض أو عند ظروف المرض المناسبة.',
  },
  {
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'prevention_id': 'pr24',  // الحماية من الصقيع
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل وأثناء موجات البرد الليلية.',
  },
  {
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'prevention_id': 'pr25',  // مصدات الرياح
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل إنشاء البستان أو في الشتاء.',
  },
  {
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
  {
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'prevention_id': 'pr31',  // الأعداء الحيوية والمفترسات والطفيليات
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند ظهور أولى الأعداد القليلة للآفات.',
  },
  {
    'disease_id': 'd79',  // درن الزيتون
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd79',  // درن الزيتون
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd79',  // درن الزيتون
    'prevention_id': 'pr24',  // الحماية من الصقيع
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل وأثناء موجات البرد الليلية.',
  },
  {
    'disease_id': 'd79',  // درن الزيتون
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: الخريف بعد سقوط الأوراق أو أواخر الشتاء قبل تفتح البراعم.',
  },
  {
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'prevention_id': 'pr25',  // مصدات الرياح
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل إنشاء البستان أو في الشتاء.',
  },
  {
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'prevention_id': 'pr14',  // تطهير الأدوات والمعدات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل التقليم وبين كل نبات أو حقل.',
  },
  {
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'prevention_id': 'pr38',  // نظافة المداخل: مغاطس الأقدام وغسل المركبات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند كل دخول، وخصوصاً بين المزارع.',
  },
  {
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة أو في مصنع التقاوي.',
  },
  {
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd81',  // فيروس موزاييك الطماطم
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'prevention_id': 'pr20',  // الشباك الواقية من الحشرات
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة وطوال الموسم، خصوصاً في المشاتل.',
  },
  {
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd84',  // فيروس البطاطس Y
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd84',  // فيروس البطاطس Y
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd84',  // فيروس البطاطس Y
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd84',  // فيروس البطاطس Y
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd84',  // فيروس البطاطس Y
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd84',  // فيروس البطاطس Y
    'prevention_id': 'pr27',  // الزراعة البينية والمحاصيل المصيدة
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل أو مع زراعة المحصول الرئيسي.',
  },
  {
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'prevention_id': 'pr20',  // الشباك الواقية من الحشرات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وطوال الموسم، خصوصاً في المشاتل.',
  },
  {
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'prevention_id': 'pr39',  // استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند إنشاء المزرعة أو التجديد.',
  },
  {
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'prevention_id': 'pr38',  // نظافة المداخل: مغاطس الأقدام وغسل المركبات
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: عند كل دخول، وخصوصاً بين المزارع.',
  },
  {
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'prevention_id': 'pr39',  // استعمال النباتات الخالية من الفيروسات (زراعة الأنسجة)
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: عند إنشاء المزرعة أو التجديد.',
  },
  {
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: من الشتل وحتى النضج، وبخاصة في الأسابيع الأولى.',
  },
  {
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'prevention_id': 'pr17',  // الحجر الزراعي والتفتيش
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل إدخال أي مواد نباتية وفي أثناء الاستيراد.',
  },
  {
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd89',  // نيماتودا تقرح الجذور
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd90',  // نيماتودا الحمضيات
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd91',  // نيماتودا الحويصلات في الحبوب
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd91',  // نيماتودا الحويصلات في الحبوب
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd91',  // نيماتودا الحويصلات في الحبوب
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd91',  // نيماتودا الحويصلات في الحبوب
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd92',  // لفحة الشمس
    'prevention_id': 'pr43',  // التظليل وحماية الثمار من لفحة الشمس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الصيف وأثناء موجات الحر.',
  },
  {
    'disease_id': 'd92',  // لفحة الشمس
    'prevention_id': 'pr23',  // طلاء الجذوع بالجير
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الصيف أو بعد الحصاد.',
  },
  {
    'disease_id': 'd92',  // لفحة الشمس
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd92',  // لفحة الشمس
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd93',  // تشقق الثمار
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd93',  // تشقق الثمار
    'prevention_id': 'pr26',  // التغطية بالمهاد (الملش)
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: عند الزراعة.',
  },
  {
    'disease_id': 'd93',  // تشقق الثمار
    'prevention_id': 'pr2',  // الأصناف المقاومة والمتحملة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: عند التخطيط للزراعة واختيار التقاوي.',
  },
  {
    'disease_id': 'd93',  // تشقق الثمار
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd94',  // ضرر الصقيع
    'prevention_id': 'pr24',  // الحماية من الصقيع
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل وأثناء موجات البرد الليلية.',
  },
  {
    'disease_id': 'd94',  // ضرر الصقيع
    'prevention_id': 'pr11',  // مواعيد الزراعة المناسبة
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الموسم بحسب نشرات الإرشاد المحلية.',
  },
  {
    'disease_id': 'd94',  // ضرر الصقيع
    'prevention_id': 'pr25',  // مصدات الرياح
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل إنشاء البستان أو في الشتاء.',
  },
  {
    'disease_id': 'd94',  // ضرر الصقيع
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd95',  // ضرر الملوحة
    'prevention_id': 'pr40',  // غسيل الأملاح وإدارة الملوحة
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة ودورياً في الموسم.',
  },
  {
    'disease_id': 'd95',  // ضرر الملوحة
    'prevention_id': 'pr42',  // انتظام الري لمنع تشقق الثمار وعفن الطرف
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبخاصة عند تكوين الثمار.',
  },
  {
    'disease_id': 'd95',  // ضرر الملوحة
    'prevention_id': 'pr13',  // الزراعة على أصول مقاومة (التطعيم)
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: في المشتل قبل الزراعة.',
  },
  {
    'disease_id': 'd95',  // ضرر الملوحة
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الموسم أو في منتصفه حسب المحصول.',
  },
  {
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'prevention_id': 'pr7',  // التسميد المتوازن وتجنب الإفراط في النيتروجين
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال مراحل النمو الرئيسية.',
  },
  {
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'prevention_id': 'pr28',  // الأسمدة العضوية الناضجة والكمبوست
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة بأسابيع.',
  },
  {
    'disease_id': 'd97',  // الحامول
    'prevention_id': 'pr48',  // تنظيف البذور من الحامول والهالوك
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: قبل الزراعة.',
  },
  {
    'disease_id': 'd97',  // الحامول
    'prevention_id': 'pr3',  // التقاوي والشتلات المعتمدة الخالية من الأمراض
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة مباشرة.',
  },
  {
    'disease_id': 'd97',  // الحامول
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd97',  // الحامول
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd97',  // الحامول
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd97',  // الحامول
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd98',  // الهالوك على الطماطم
    'prevention_id': 'pr4',  // تعقيم التربة بالتشميس
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: أشهر الصيف الأكثر حرارة وسطوعاً.',
  },
  {
    'disease_id': 'd98',  // الهالوك على الطماطم
    'prevention_id': 'pr1',  // الدورة الزراعية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: قبل كل موسم زراعي في خطة طويلة المدى.',
  },
  {
    'disease_id': 'd98',  // الهالوك على الطماطم
    'prevention_id': 'pr6',  // الري بالتنقيط وتجنب الري بالرش
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، ويُركَّب قبل الزراعة.',
  },
  {
    'disease_id': 'd98',  // الهالوك على الطماطم
    'prevention_id': 'pr44',  // إزالة النباتات المصابة (التنقية)
    'priority': 4,
    'additional_notes': 'وقت التطبيق المناسب: فور ظهور الأعراض وفي مراحل الموسم المبكرة.',
  },
  {
    'disease_id': 'd98',  // الهالوك على الطماطم
    'prevention_id': 'pr48',  // تنظيف البذور من الحامول والهالوك
    'priority': 5,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة.',
  },
  {
    'disease_id': 'd98',  // الهالوك على الطماطم
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'priority': 6,
    'additional_notes': 'وقت التطبيق المناسب: قبل الزراعة وخلال الموسم.',
  },
  {
    'disease_id': 'd99',  // الدبق
    'prevention_id': 'pr49',  // قص الدبق وإزالة النباتات الطفيلية من الأشجار
    'priority': 1,
    'additional_notes': 'الإجراء الأهم: وقت التطبيق المناسب: في الشتاء عند سكون الأشجار.',
  },
  {
    'disease_id': 'd99',  // الدبق
    'prevention_id': 'pr9',  // التقليم الصحي والتهوية
    'priority': 2,
    'additional_notes': 'وقت التطبيق المناسب: في الشتاء أو أثناء السكون في طقس جاف، وصيفاً لإزالة الأفرع المصابة بالفحة النارية.',
  },
  {
    'disease_id': 'd99',  // الدبق
    'prevention_id': 'pr15',  // المراقبة والكشف المبكر للآفات والأمراض
    'priority': 3,
    'additional_notes': 'وقت التطبيق المناسب: طوال الموسم، وبكثافة أعلى في فترات الخطر.',
  },
];

// الربط بين الدواء والمرض/النبات (كيفية استخدام الدواء)
const List<Map<String, Object?>> medicineUsesSeedData = [
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الزغبي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المتأخرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المتأخرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd23',  // تقرح الحمضيات
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على البرتقال ضد تقرح الحمضيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd23',  // تقرح الحمضيات
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الليمون ضد تقرح الحمضيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd15',  // عين الطاووس في الزيتون
    'plant_id': 'p12',  // الزيتون
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الزيتون ضد عين الطاووس في الزيتون: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'plant_id': 'p23',  // الخوخ
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الخوخ ضد تجعد أوراق الخوخ: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd20',  // تجعد أوراق الخوخ
    'plant_id': 'p36',  // اللوز
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على اللوز ضد تجعد أوراق الخوخ: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd22',  // اللفحة النارية
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد اللفحة النارية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd22',  // اللفحة النارية
    'plant_id': 'p22',  // الكمثرى
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الكمثرى ضد اللفحة النارية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'plant_id': 'p38',  // الجوز
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الجوز ضد لفحة الجوز البكتيرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm1',  // أوكسي كلوريد النحاس
    'disease_id': 'd79',  // درن الزيتون
    'plant_id': 'p12',  // الزيتون
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي بمحلول مائي وقائي بحجم رش كافٍ لتغطية الأوراق (400–1000 لتر/هكتار).',
    'dosage': '2.5–3.5 جم لكل لتر ماء، أو 2–4 كجم/هكتار؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً حسب الضغط المرضي والأمطار، وبحد أقصى عدد الرشات في الموسم المحدد على الملصق.',
    'instructions': 'يُستخدم وقائياً على الزيتون ضد درن الزيتون: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُسبب تهيجاً للعين والجلد وضرراً للكائنات المائية والأسماك؛ ولا يُرش على أوراق صغيرة جداً أو في حرارة تزيد على 30°م لتجنب الحرق، ويتراكم النحاس في التربة عند التكرار.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd23',  // تقرح الحمضيات
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على البرتقال ضد تقرح الحمضيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd23',  // تقرح الحمضيات
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الليمون ضد تقرح الحمضيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd23',  // تقرح الحمضيات
    'plant_id': 'p35',  // الجريب فروت
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الجريب فروت ضد تقرح الحمضيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'plant_id': 'p38',  // الجوز
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الجوز ضد لفحة الجوز البكتيرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd79',  // درن الزيتون
    'plant_id': 'p12',  // الزيتون
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الزيتون ضد درن الزيتون: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'plant_id': 'p23',  // الخوخ
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الخوخ ضد التقرح البكتيري في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'plant_id': 'p24',  // المشمش
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على المشمش ضد التقرح البكتيري في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd76',  // التقرح البكتيري في الفاكهة الحجرية
    'plant_id': 'p26',  // الكرز
    'prevention_id': 'pr33',  // الرش الشتوي بالنحاس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على الكرز ضد التقرح البكتيري في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm2',  // هيدروكسيد النحاس
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي بحجم رش كافٍ.',
    'dosage': '1.5–3 كجم/هكتار (حسب المحصول وحجم الشجرة)؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً أثناء فترات الأمطار والرطوبة.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الزغبي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد، ويُتجنب الخلط مع المواد شديدة الحموضة.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المتأخرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المتأخرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الزغبي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd14',  // جرب التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد جرب التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على القمح ضد صدأ الأوراق (البني) في القمح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd44',  // صدأ الفول
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على الفول ضد صدأ الفول: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد التبقع السبتوري في الطماطم: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm3',  // مانكوزيب
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'plant_id': 'p7',  // البصل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ولا يعالج الأنسجة المصابة سابقاً.',
    'dosage': '2–2.5 كجم/هكتار (200–250 جم/100 لتر)؛ بعض المحاصيل 1.5–3 كجم/هكتار حسب الملصق.',
    'application_interval': 'كل 7–10 أيام في الظروف الرطبة، وبحد أقصى عدد الرشات على الملصق.',
    'instructions': 'يُستخدم وقائياً على البصل ضد البياض الزغبي في البصل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً جلدياً وتهيجاً، ويُشتبه بتأثيره على الغدة الدرقية عند التعرض المزمن، ويُمنع أو يُقيّد استخدامه في بعض الدول (مثل الاتحاد الأوروبي منذ 2021)؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المتأخرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المتأخرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd55',  // التبقع السبتوري في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد التبقع السبتوري في الطماطم: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'plant_id': 'p29',  // الموز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الموز ضد السيجاتوكا السوداء في الموز: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm4',  // كلوروثالونيل
    'disease_id': 'd45',  // تبقع الشوكولاتة في الفول
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي، ويراعى أن لا يُستخدم في بيوت محمية دون ملصق.',
    'dosage': '1.5–3 لتر/هكتار (SC 720)؛ راجع الملصق حسب المحصول.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الفول ضد تبقع الشوكولاتة في الفول: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يهيّج العين والجلد والجهاز التنفسي بشدة، وسام جداً للأسماك والكائنات المائية، ويُحظر في بعض الدول (مثل الاتحاد الأوروبي منذ 2020).',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الطماطم ضد اللفحة المتأخرة: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البطاطس ضد اللفحة المتأخرة: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على العنب ضد البياض الزغبي في العنب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الخيار ضد البياض الزغبي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p41',  // البطيخ
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البطيخ ضد البياض الزغبي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p42',  // الشمام
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الشمام ضد البياض الزغبي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'plant_id': 'p7',  // البصل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البصل ضد البياض الزغبي في البصل: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p5',  // الطماطم
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد سقوط البادرات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm5',  // ميتالاكسيل-م + مانكوزيب
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p9',  // الخيار
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة حسب الملصق.',
    'dosage': '2–2.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد المرات (غالباً 2–3 في الموسم) لتجنب ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد سقوط البادرات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج الجلد والعين، وتتطور مقاومة ميتالاكسيل بسهولة عند الإفراط في الاستخدام.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الزغبي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'plant_id': 'p32',  // الأفوكادو
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الأفوكادو ضد عفن الجذور الفيتوفثوري: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd39',  // عفن الجذور الفيتوفثوري
    'plant_id': 'p15',  // البرتقال
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البرتقال ضد عفن الجذور الفيتوفثوري: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البرتقال ضد صمغ الحمضيات (الصمغ): يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd64',  // صمغ الحمضيات (الصمغ)
    'plant_id': 'p33',  // الليمون
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الليمون ضد صمغ الحمضيات (الصمغ): يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد البياض الزغبي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm6',  // فوسيتيل-ألومنيوم
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'plant_id': 'p40',  // الفراولة
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو حقن الجذع أو سقي التربة.',
    'dosage': '2–3 كجم/هكتار رشاً؛ أو 250 جم/100 لتر؛ للأشجار حقناً بتركيز حسب الملصق.',
    'application_interval': 'كل 10–14 يوماً حسب الظروف.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد عفن التاج والجذور في الفراولة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، لكن يجب تجنب الخلط مع محاليل حمضية أو قلوية قوية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على العنب ضد البياض الزغبي في العنب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الخيار ضد البياض الزغبي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p41',  // البطيخ
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البطيخ ضد البياض الزغبي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd59',  // البياض الزغبي في القرعيات
    'plant_id': 'p42',  // الشمام
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الشمام ضد البياض الزغبي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الطماطم ضد اللفحة المتأخرة: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd5',  // اللفحة المتأخرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على البطاطس ضد اللفحة المتأخرة: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm7',  // ديميثومورف
    'disease_id': 'd60',  // البياض الزغبي في البصل
    'plant_id': 'p7',  // البصل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.4–0.6 كجم/هكتار (50%)؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُخلط عادة مع مبيد وقائي لتأخير المقاومة.',
    'instructions': 'يُستخدم وقائياً على البصل ضد البياض الزغبي في البصل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالكائنات المائية، ويهيّج العين، ويُنصح بعدم تجاوز الرشات المسموحة (غالباً 3–4 في الموسم).',
  },
  {
    'medicine_id': 'm8',  // بروباموكارب
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p5',  // الطماطم
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة أو غمر جذور الشتلات أو رش ورقي.',
    'dosage': '2–3 مل/لتر ماء للسقي أو غمر الشتلات؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً عند الحاجة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد سقوط البادرات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، ويهيّج العين، وينبغي تجنب الإفراط الذي قد يؤثر على نمو الشتلات.',
  },
  {
    'medicine_id': 'm8',  // بروباموكارب
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p9',  // الخيار
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة أو غمر جذور الشتلات أو رش ورقي.',
    'dosage': '2–3 مل/لتر ماء للسقي أو غمر الشتلات؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً عند الحاجة.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد سقوط البادرات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، ويهيّج العين، وينبغي تجنب الإفراط الذي قد يؤثر على نمو الشتلات.',
  },
  {
    'medicine_id': 'm8',  // بروباموكارب
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p10',  // الفلفل
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة أو غمر جذور الشتلات أو رش ورقي.',
    'dosage': '2–3 مل/لتر ماء للسقي أو غمر الشتلات؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً عند الحاجة.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد سقوط البادرات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، ويهيّج العين، وينبغي تجنب الإفراط الذي قد يؤثر على نمو الشتلات.',
  },
  {
    'medicine_id': 'm8',  // بروباموكارب
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'plant_id': 'p40',  // الفراولة
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة أو غمر جذور الشتلات أو رش ورقي.',
    'dosage': '2–3 مل/لتر ماء للسقي أو غمر الشتلات؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً عند الحاجة.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد عفن التاج والجذور في الفراولة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'منخفض السمية نسبياً، ويهيّج العين، وينبغي تجنب الإفراط الذي قد يؤثر على نمو الشتلات.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد الصدأ الأصفر في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الأوراق (البني) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الساق (الأسود) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد البياض الدقيقي في الحبوب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الشعير ضد البياض الدقيقي في الحبوب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'plant_id': 'p4',  // الأرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على الأرز ضد لفحة الأرز (البلاست): يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p42',  // الشمام
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على الشمام ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd8',  // البياض الزغبي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الزغبي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd58',  // أنثراكنوز الفلفل
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد أنثراكنوز الفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd54',  // اللفحة الغمدية في الأرز
    'plant_id': 'p4',  // الأرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الأرز ضد اللفحة الغمدية في الأرز: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd37',  // السيجاتوكا السوداء في الموز
    'plant_id': 'p29',  // الموز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على الموز ضد السيجاتوكا السوداء في الموز: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm9',  // أزوكسيستروبين
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'plant_id': 'p30',  // المانجو
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي وعلاجي مبكر.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً، ويُقيَّد عدد الرشات (غالباً 2–3 في الموسم) لمنع المقاومة.',
    'instructions': 'يُستخدم وقائياً على المانجو ضد أنثراكنوز المانجو: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويُحظر رشه بالقرب من المياه، وهناك مقاومة موثقة لدى فطريات كثيرة.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد الصدأ الأصفر في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الأوراق (البني) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd14',  // جرب التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد جرب التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'plant_id': 'p12',  // الزيتون
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً على الزيتون ضد أنثراكنوز الزيتون: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd51',  // لفحة الأوراق الشمالية في الذرة
    'plant_id': 'p3',  // الذرة الصفراء
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الذرة الصفراء ضد لفحة الأوراق الشمالية في الذرة: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm10',  // بيراكلوستروبين
    'disease_id': 'd69',  // العفن الأسود في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.6–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً مع التقيد بحد أقصى للرشات.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الأسود في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للكائنات المائية، ويهيّج الجلد والعين، ولا يُكرر استعماله بدون تناوب مع مجموعات أخرى.',
  },
  {
    'medicine_id': 'm11',  // تريفلوكسيستروبين
    'disease_id': 'd14',  // جرب التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد جرب التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك والكائنات المائية، وقد يهيّج الجلد.',
  },
  {
    'medicine_id': 'm11',  // تريفلوكسيستروبين
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد البياض الدقيقي في التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك والكائنات المائية، وقد يهيّج الجلد.',
  },
  {
    'medicine_id': 'm11',  // تريفلوكسيستروبين
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك والكائنات المائية، وقد يهيّج الجلد.',
  },
  {
    'medicine_id': 'm11',  // تريفلوكسيستروبين
    'disease_id': 'd69',  // العفن الأسود في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الأسود في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك والكائنات المائية، وقد يهيّج الجلد.',
  },
  {
    'medicine_id': 'm11',  // تريفلوكسيستروبين
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي وقائي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ويُحدّد عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على القمح ضد البياض الدقيقي في الحبوب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك والكائنات المائية، وقد يهيّج الجلد.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد الصدأ الأصفر في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الساق (الأسود) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الأوراق (البني) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد البياض الدقيقي في الحبوب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الشعير ضد البياض الدقيقي في الحبوب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد تبقع أوراق القمح السبتوري: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd49',  // التبقع الشبكي في الشعير
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الشعير ضد التبقع الشبكي في الشعير: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm12',  // تيبوكونازول
    'disease_id': 'd18',  // التفحم السائب في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr19',  // معاملة البذور بالمطهرات الفطرية
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.5–1 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، ويُراعى عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على القمح ضد التفحم السائب في القمح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يؤثر على الغدد الصماء والجنين (يُمنع على الحوامل التعامل معه)، ويضر بالأسماك والكائنات المائية، وتظهر مقاومة تدريجية.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الخيار ضد البياض الدقيقي في القرعيات: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd14',  // جرب التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد جرب التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd21',  // أنثراكنوز المانجو
    'plant_id': 'p30',  // المانجو
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً على المانجو ضد أنثراكنوز المانجو: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الدقيقي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الطماطم ضد البياض الدقيقي في الطماطم: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm13',  // ديفينوكونازول
    'disease_id': 'd66',  // أنثراكنوز الزيتون
    'plant_id': 'p12',  // الزيتون
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار أو 0.3–0.5 مل/لتر؛ راجع الملصق.',
    'application_interval': 'كل 10–21 يوماً.',
    'instructions': 'يُستخدم وقائياً على الزيتون ضد أنثراكنوز الزيتون: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج العين، ولا يُستخدم دون ارتداء الحماية؛ تجنب الرش وقت الإزهار حفاظاً على النحل.',
  },
  {
    'medicine_id': 'm14',  // بروبيكونازول
    'disease_id': 'd1',  // الصدأ الأصفر في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد الصدأ الأصفر في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
  },
  {
    'medicine_id': 'm14',  // بروبيكونازول
    'disease_id': 'd2',  // صدأ الساق (الأسود) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الساق (الأسود) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
  },
  {
    'medicine_id': 'm14',  // بروبيكونازول
    'disease_id': 'd3',  // صدأ الأوراق (البني) في القمح
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد صدأ الأوراق (البني) في القمح: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
  },
  {
    'medicine_id': 'm14',  // بروبيكونازول
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد البياض الدقيقي في الحبوب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
  },
  {
    'medicine_id': 'm14',  // بروبيكونازول
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الشعير ضد البياض الدقيقي في الحبوب: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
  },
  {
    'medicine_id': 'm14',  // بروبيكونازول
    'disease_id': 'd47',  // تبقع أوراق القمح السبتوري
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5 لتر/هكتار (الحبوب)؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على القمح ضد تبقع أوراق القمح السبتوري: يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ويحتاج إلى تقيد بالمسافات والحدود.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd9',  // البياض الدقيقي في العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على العنب ضد البياض الدقيقي في العنب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p41',  // البطيخ
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على البطيخ ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p42',  // الشمام
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الشمام ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد البياض الدقيقي في الطماطم: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد البياض الدقيقي في الطماطم: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'plant_id': 'p11',  // الباذنجان
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الباذنجان ضد البياض الدقيقي في الطماطم: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على القمح ضد البياض الدقيقي في الحبوب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd4',  // البياض الدقيقي في الحبوب
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على الشعير ضد البياض الدقيقي في الحبوب: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm15',  // الكبريت
    'disease_id': 'd68',  // البياض الدقيقي في التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو تعفير.',
    'dosage': '2.5–5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد البياض الدقيقي في التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب حروقاً للأوراق عند حرارة تزيد على 30°م أو على القرعيات الحساسة، ويهيّج العين، ويُتجنب خلطه مع الزيوت المعدنية.',
  },
  {
    'medicine_id': 'm16',  // ثيوفانات-ميثيل
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.7–1.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يُكرر بشكل مستمر بسبب سرعة ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً، ويُشتبه بكونه مسرطناً محتملاً عند التعرض الطويل، ويضر بالكائنات المائية.',
  },
  {
    'medicine_id': 'm16',  // ثيوفانات-ميثيل
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.7–1.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يُكرر بشكل مستمر بسبب سرعة ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً، ويُشتبه بكونه مسرطناً محتملاً عند التعرض الطويل، ويضر بالكائنات المائية.',
  },
  {
    'medicine_id': 'm16',  // ثيوفانات-ميثيل
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'plant_id': 'p5',  // الطماطم
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.7–1.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يُكرر بشكل مستمر بسبب سرعة ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد الذبول الفيوزاريومي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً، ويُشتبه بكونه مسرطناً محتملاً عند التعرض الطويل، ويضر بالكائنات المائية.',
  },
  {
    'medicine_id': 'm16',  // ثيوفانات-ميثيل
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p5',  // الطماطم
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.7–1.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يُكرر بشكل مستمر بسبب سرعة ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد سقوط البادرات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً، ويُشتبه بكونه مسرطناً محتملاً عند التعرض الطويل، ويضر بالكائنات المائية.',
  },
  {
    'medicine_id': 'm16',  // ثيوفانات-ميثيل
    'disease_id': 'd14',  // جرب التفاح
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.7–1.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يُكرر بشكل مستمر بسبب سرعة ظهور المقاومة.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد جرب التفاح: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'قد يسبب تحسساً، ويُشتبه بكونه مسرطناً محتملاً عند التعرض الطويل، ويضر بالكائنات المائية.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الخيار ضد العفن الأبيض (سكليروتينيا): يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الفول ضد العفن الأبيض (سكليروتينيا): يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الطماطم ضد العفن الأبيض (سكليروتينيا): يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'plant_id': 'p23',  // الخوخ
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على الخوخ ضد العفن البني في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm17',  // إيبروديون
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'plant_id': 'p24',  // المشمش
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو غمر ثمار.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وعدد محدود في الموسم.',
    'instructions': 'يُستخدم وقائياً على المشمش ضد العفن البني في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، وقد حُظر في بعض الدول (الاتحاد الأوروبي منذ 2022)، وهناك مقاومة موثقة في بوتريتس.',
  },
  {
    'medicine_id': 'm18',  // سيبروديونيل + فلوديوكسونيل
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
  },
  {
    'medicine_id': 'm18',  // سيبروديونيل + فلوديوكسونيل
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
  },
  {
    'medicine_id': 'm18',  // سيبروديونيل + فلوديوكسونيل
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
  },
  {
    'medicine_id': 'm18',  // سيبروديونيل + فلوديوكسونيل
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'plant_id': 'p23',  // الخوخ
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على الخوخ ضد العفن البني في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
  },
  {
    'medicine_id': 'm18',  // سيبروديونيل + فلوديوكسونيل
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'plant_id': 'p24',  // المشمش
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على المشمش ضد العفن البني في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
  },
  {
    'medicine_id': 'm18',  // سيبروديونيل + فلوديوكسونيل
    'disease_id': 'd43',  // العفن البني في الفاكهة الحجرية
    'plant_id': 'p26',  // الكرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.8–1 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، ولا يتجاوز عدد الرشات المسموح.',
    'instructions': 'يُستخدم وقائياً على الكرز ضد العفن البني في الفاكهة الحجرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، وقد تظهر مقاومة بوتريتس عند الاستخدام المتكرر.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد العفن الأبيض (سكليروتينيا): يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على الفول ضد العفن الأبيض (سكليروتينيا): يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على البطاطس ضد اللفحة المبكرة: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm19',  // بوسكاليد
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–1.5 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً، وبحد أقصى عدد الرشات.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'سام جداً للأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm20',  // تريسيكلازول
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'plant_id': 'p4',  // الأرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'رش ورقي أو معاملة شتلات.',
    'dosage': '0.3–0.6 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً أثناء الظروف المناسبة للمرض.',
    'instructions': 'يُستخدم وقائياً وعلاجياً على الأرز ضد لفحة الأرز (البلاست): يُبدأ بالرش عند توفر ظروف المرض أو أول ظهور للأعراض، ويُناوب مع مجموعة مبيدات مختلفة لتأخير المقاومة.',
    'warnings': 'سام للأسماك، ويهيّج العين، وتجنب التصريف في المياه المفتوحة.',
  },
  {
    'medicine_id': 'm21',  // إيمازاليل
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'usage_type': 'وقائي',
    'application_method': 'غمر الثمار أو رش في خط التعبئة أو تغليف شمع.',
    'dosage': '0.5–1 مل/لتر ماء (500–1000 جزء في المليون)؛ راجع الملصق.',
    'application_interval': 'معاملة مرة واحدة بعد الحصاد.',
    'instructions': 'يُستخدم بعد الحصاد لمعاملة ثمار البرتقال بالغمر أو الرش في خط التعبئة للحد من العفن الأخضر والأزرق في الحمضيات، مع التخلص من مياه الغمر بشكل آمن.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، ويجب التخلص من مياه الغمر بشكل آمن، ويُتجنب تعريض الأسماك والمياه له.',
  },
  {
    'medicine_id': 'm21',  // إيمازاليل
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'usage_type': 'وقائي',
    'application_method': 'غمر الثمار أو رش في خط التعبئة أو تغليف شمع.',
    'dosage': '0.5–1 مل/لتر ماء (500–1000 جزء في المليون)؛ راجع الملصق.',
    'application_interval': 'معاملة مرة واحدة بعد الحصاد.',
    'instructions': 'يُستخدم بعد الحصاد لمعاملة ثمار الليمون بالغمر أو الرش في خط التعبئة للحد من العفن الأخضر والأزرق في الحمضيات، مع التخلص من مياه الغمر بشكل آمن.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، ويجب التخلص من مياه الغمر بشكل آمن، ويُتجنب تعريض الأسماك والمياه له.',
  },
  {
    'medicine_id': 'm21',  // إيمازاليل
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'plant_id': 'p34',  // اليوسفي
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'usage_type': 'وقائي',
    'application_method': 'غمر الثمار أو رش في خط التعبئة أو تغليف شمع.',
    'dosage': '0.5–1 مل/لتر ماء (500–1000 جزء في المليون)؛ راجع الملصق.',
    'application_interval': 'معاملة مرة واحدة بعد الحصاد.',
    'instructions': 'يُستخدم بعد الحصاد لمعاملة ثمار اليوسفي بالغمر أو الرش في خط التعبئة للحد من العفن الأخضر والأزرق في الحمضيات، مع التخلص من مياه الغمر بشكل آمن.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، ويجب التخلص من مياه الغمر بشكل آمن، ويُتجنب تعريض الأسماك والمياه له.',
  },
  {
    'medicine_id': 'm21',  // إيمازاليل
    'disease_id': 'd63',  // العفن الأخضر والأزرق في الحمضيات
    'plant_id': 'p128',  // البرتقال الدموي
    'prevention_id': 'pr47',  // تجنب جروح الحصاد والتداول
    'usage_type': 'وقائي',
    'application_method': 'غمر الثمار أو رش في خط التعبئة أو تغليف شمع.',
    'dosage': '0.5–1 مل/لتر ماء (500–1000 جزء في المليون)؛ راجع الملصق.',
    'application_interval': 'معاملة مرة واحدة بعد الحصاد.',
    'instructions': 'يُستخدم بعد الحصاد لمعاملة ثمار البرتقال الدموي بالغمر أو الرش في خط التعبئة للحد من العفن الأخضر والأزرق في الحمضيات، مع التخلص من مياه الغمر بشكل آمن.',
    'warnings': 'يُشتبه بتأثيره على الغدد الصماء، ويجب التخلص من مياه الغمر بشكل آمن، ويُتجنب تعريض الأسماك والمياه له.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd77',  // اللفحة البكتيرية في الأرز
    'plant_id': 'p4',  // الأرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على الأرز ضد اللفحة البكتيرية في الأرز: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd17',  // لفحة الأرز (البلاست)
    'plant_id': 'p4',  // الأرز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على الأرز ضد لفحة الأرز (البلاست): يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd22',  // اللفحة النارية
    'plant_id': 'p21',  // التفاح
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد اللفحة النارية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd22',  // اللفحة النارية
    'plant_id': 'p22',  // الكمثرى
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على الكمثرى ضد اللفحة النارية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'plant_id': 'p38',  // الجوز
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على الجوز ضد لفحة الجوز البكتيرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm22',  // كاسوغاميسين
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '1–2 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام عند الحاجة، ويقتصر على أعداد محدودة بسبب المقاومة.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُمنع في بعض الدول لخطر مقاومة المضادات الحيوية، ويُراعى عدم تلويث المياه.',
  },
  {
    'medicine_id': 'm23',  // ستربتومايسين
    'disease_id': 'd22',  // اللفحة النارية
    'plant_id': 'p21',  // التفاح
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أثناء الإزهار.',
    'dosage': '100–200 جزء في المليون (نحو 0.6–1.2 جم/لتر لمنتج 17%)؛ راجع الملصق.',
    'application_interval': 'كل 3–5 أيام أثناء الإزهار الرطب، وبحد أقصى 3–4 مرات.',
    'instructions': 'يُستخدم وقائياً على التفاح ضد اللفحة النارية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُحظر أو يُقيّد في كثير من الدول لخطر مقاومة المضادات الحيوية؛ ويسبب تحسساً، ويُمنع على من لديه حساسية من الأمينوغليكوزيدات.',
  },
  {
    'medicine_id': 'm23',  // ستربتومايسين
    'disease_id': 'd22',  // اللفحة النارية
    'plant_id': 'p22',  // الكمثرى
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أثناء الإزهار.',
    'dosage': '100–200 جزء في المليون (نحو 0.6–1.2 جم/لتر لمنتج 17%)؛ راجع الملصق.',
    'application_interval': 'كل 3–5 أيام أثناء الإزهار الرطب، وبحد أقصى 3–4 مرات.',
    'instructions': 'يُستخدم وقائياً على الكمثرى ضد اللفحة النارية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُحظر أو يُقيّد في كثير من الدول لخطر مقاومة المضادات الحيوية؛ ويسبب تحسساً، ويُمنع على من لديه حساسية من الأمينوغليكوزيدات.',
  },
  {
    'medicine_id': 'm23',  // ستربتومايسين
    'disease_id': 'd80',  // لفحة الجوز البكتيرية
    'plant_id': 'p38',  // الجوز
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أثناء الإزهار.',
    'dosage': '100–200 جزء في المليون (نحو 0.6–1.2 جم/لتر لمنتج 17%)؛ راجع الملصق.',
    'application_interval': 'كل 3–5 أيام أثناء الإزهار الرطب، وبحد أقصى 3–4 مرات.',
    'instructions': 'يُستخدم وقائياً على الجوز ضد لفحة الجوز البكتيرية: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُحظر أو يُقيّد في كثير من الدول لخطر مقاومة المضادات الحيوية؛ ويسبب تحسساً، ويُمنع على من لديه حساسية من الأمينوغليكوزيدات.',
  },
  {
    'medicine_id': 'm23',  // ستربتومايسين
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p5',  // الطماطم
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أثناء الإزهار.',
    'dosage': '100–200 جزء في المليون (نحو 0.6–1.2 جم/لتر لمنتج 17%)؛ راجع الملصق.',
    'application_interval': 'كل 3–5 أيام أثناء الإزهار الرطب، وبحد أقصى 3–4 مرات.',
    'instructions': 'يُستخدم وقائياً على الطماطم ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُحظر أو يُقيّد في كثير من الدول لخطر مقاومة المضادات الحيوية؛ ويسبب تحسساً، ويُمنع على من لديه حساسية من الأمينوغليكوزيدات.',
  },
  {
    'medicine_id': 'm23',  // ستربتومايسين
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p10',  // الفلفل
    'prevention_id': null,
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أثناء الإزهار.',
    'dosage': '100–200 جزء في المليون (نحو 0.6–1.2 جم/لتر لمنتج 17%)؛ راجع الملصق.',
    'application_interval': 'كل 3–5 أيام أثناء الإزهار الرطب، وبحد أقصى 3–4 مرات.',
    'instructions': 'يُستخدم وقائياً على الفلفل ضد التبقع البكتيري في الطماطم والفلفل: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'يُحظر أو يُقيّد في كثير من الدول لخطر مقاومة المضادات الحيوية؛ ويسبب تحسساً، ويُمنع على من لديه حساسية من الأمينوغليكوزيدات.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد الذبول الفيوزاريومي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'plant_id': 'p41',  // البطيخ
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على البطيخ ضد الذبول الفيوزاريومي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd11',  // الذبول الفيوزاريومي
    'plant_id': 'p42',  // الشمام
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الشمام ضد الذبول الفيوزاريومي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد سقوط البادرات، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الخيار ضد سقوط البادرات، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd13',  // سقوط البادرات
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الفلفل ضد سقوط البادرات، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd53',  // العفن الأبيض (سكليروتينيا)
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الفول ضد العفن الأبيض (سكليروتينيا)، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'plant_id': 'p11',  // الباذنجان
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الباذنجان ضد الذبول الفيرتسيليومي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd12',  // الذبول الفيرتسيليومي
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد الذبول الفيرتسيليومي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm24',  // ترايكوديرما هارزيانوم
    'disease_id': 'd71',  // عفن التاج والجذور في الفراولة
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'معاملة تربة، غمر شتلات، معاملة بذور، سقي بالتنقيط.',
    'dosage': '2–5 كجم/هكتار؛ أو 1–5 جم/لتر للغمر أو السقي؛ راجع الملصق.',
    'application_interval': 'كل 2–4 أسابيع كمعاملة وقائية.',
    'instructions': 'يُستخدم حيوياً على الفراولة ضد عفن التاج والجذور في الفراولة، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن نسبياً، لكن قد يسبب تحسساً تنفسياً من الغبار، ولا يُخلط مع المبيدات الفطرية الجهازية التي تقتله.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على الفراولة ضد العفن الرمادي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على العنب ضد العفن الرمادي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد العفن الرمادي، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على الخيار ضد البياض الدقيقي في القرعيات، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd57',  // البياض الدقيقي في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد البياض الدقيقي في الطماطم، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd26',  // التبقع البكتيري في الطماطم والفلفل
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد التبقع البكتيري في الطماطم والفلفل، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm25',  // باسيلس سبتلس
    'disease_id': 'd6',  // اللفحة المبكرة
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr30',  // المكافحة الحيوية باستخدام التريكودرما والباسيلس
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–10 أيام وقائياً.',
    'instructions': 'يُستخدم حيوياً على الطماطم ضد اللفحة المبكرة، ويُضاف للتربة أو يُرش قبل الإصابة، ولا يُخلط مع المبيدات الفطرية الجهازية التي تضعف أثره.',
    'warnings': 'آمن للنحل والبيئة نسبياً، لكن قد يسبب تحسساً تنفسياً، ويُحفظ بعيداً عن الشمس والحرارة.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس تجعد واصفرار أوراق الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الخيار منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الفلفل منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق البطاطس على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd84',  // فيروس البطاطس Y
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس البطاطس Y على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على البرتقال منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على الليمون منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p34',  // اليوسفي
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على اليوسفي منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm26',  // إيميداكلوبريد
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'plant_id': 'p29',  // الموز
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.25–0.5 لتر/هكتار رشاً؛ أو 0.5–1 مل/لتر للسقي؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً، وبحد أقصى رشتان في الموسم.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس القمة الحزمية في الموز على الموز منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُحظر رشه أثناء الإزهار، وسام للأسماك والطيور؛ قُيّد استخدامه في الاتحاد الأوروبي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس تجعد واصفرار أوراق الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الخيار منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الفلفل منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق البطاطس على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على البرتقال منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p34',  // اليوسفي
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على اليوسفي منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm27',  // ثياميثوكسام
    'disease_id': 'd86',  // فيروس القمة الحزمية في الموز
    'plant_id': 'p29',  // الموز
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو سقي تربة أو معاملة بذور.',
    'dosage': '0.1–0.2 كجم/هكتار رشاً؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس القمة الحزمية في الموز على الموز منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والملقحات، ويُمنع الرش أثناء الإزهار، وسام للكائنات المائية؛ محظور في بعض الدول لاستخدامه الخارجي.',
  },
  {
    'medicine_id': 'm28',  // أسيتامبريد
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.25 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس تجعد واصفرار أوراق الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'أقل سمية للنحل من بعض النيونيكوتينويدات لكنه ما زال ضاراً، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm28',  // أسيتامبريد
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.25 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الخيار منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'أقل سمية للنحل من بعض النيونيكوتينويدات لكنه ما زال ضاراً، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm28',  // أسيتامبريد
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'plant_id': 'p41',  // البطيخ
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.25 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك البطيخ على البطيخ منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'أقل سمية للنحل من بعض النيونيكوتينويدات لكنه ما زال ضاراً، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm28',  // أسيتامبريد
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'plant_id': 'p42',  // الشمام
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.25 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك البطيخ على الشمام منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'أقل سمية للنحل من بعض النيونيكوتينويدات لكنه ما زال ضاراً، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm28',  // أسيتامبريد
    'disease_id': 'd84',  // فيروس البطاطس Y
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.25 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس البطاطس Y على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'أقل سمية للنحل من بعض النيونيكوتينويدات لكنه ما زال ضاراً، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm29',  // فلونيكاميد
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الخيار منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للنحل والمفترسات، ويهيّج العين قليلاً.',
  },
  {
    'medicine_id': 'm29',  // فلونيكاميد
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الفلفل منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للنحل والمفترسات، ويهيّج العين قليلاً.',
  },
  {
    'medicine_id': 'm29',  // فلونيكاميد
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق البطاطس على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للنحل والمفترسات، ويهيّج العين قليلاً.',
  },
  {
    'medicine_id': 'm29',  // فلونيكاميد
    'disease_id': 'd84',  // فيروس البطاطس Y
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس البطاطس Y على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للنحل والمفترسات، ويهيّج العين قليلاً.',
  },
  {
    'medicine_id': 'm29',  // فلونيكاميد
    'disease_id': 'd85',  // فيروس موزاييك البطيخ
    'plant_id': 'p41',  // البطيخ
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.2 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك البطيخ على البطيخ منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للنحل والمفترسات، ويهيّج العين قليلاً.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق البطاطس على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd84',  // فيروس البطاطس Y
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس البطاطس Y على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التقزم الأصفر للشعير على الشعير منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التقزم الأصفر للشعير على القمح منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس اصفرار الفول النخري على الفول منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'plant_id': 'p19',  // العدس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس اصفرار الفول النخري على العدس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'plant_id': 'p20',  // الحمص
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس اصفرار الفول النخري على الحمص منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm30',  // بيريميكارب
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.25–0.4 كجم/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الخيار منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'قد يؤثر على الجهاز العصبي، ولا يُرش على أزهار مفتوحة بوجود النحل.',
  },
  {
    'medicine_id': 'm31',  // سبينوساد
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو طعوم.',
    'dosage': '0.2–0.4 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام، ويُنوّع مع مجموعات أخرى.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس الذبول المبقع في الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل عند الرش المبلل، ولا يُرش أثناء الإزهار؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm31',  // سبينوساد
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي أو طعوم.',
    'dosage': '0.2–0.4 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–10 أيام، ويُنوّع مع مجموعات أخرى.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس الذبول المبقع في الطماطم على الفلفل منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل عند الرش المبلل، ولا يُرش أثناء الإزهار؛ ضار بالأسماك.',
  },
  {
    'medicine_id': 'm32',  // أبامكتين
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5–1 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 10–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس الذبول المبقع في الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للأسماك والنحل، وسام عصبي للإنسان بجرعات عالية.',
  },
  {
    'medicine_id': 'm36',  // دلتامثرين
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.3–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التقزم الأصفر للشعير على الشعير منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد (وخز)، ويقتل المفترسات.',
  },
  {
    'medicine_id': 'm36',  // دلتامثرين
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.3–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التقزم الأصفر للشعير على القمح منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد (وخز)، ويقتل المفترسات.',
  },
  {
    'medicine_id': 'm36',  // دلتامثرين
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.3–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس اصفرار الفول النخري على الفول منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد (وخز)، ويقتل المفترسات.',
  },
  {
    'medicine_id': 'm37',  // لامبدا سيهالوثرين
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التقزم الأصفر للشعير على القمح منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد والعين.',
  },
  {
    'medicine_id': 'm37',  // لامبدا سيهالوثرين
    'disease_id': 'd30',  // فيروس التقزم الأصفر للشعير
    'plant_id': 'p2',  // الشعير
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التقزم الأصفر للشعير على الشعير منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد والعين.',
  },
  {
    'medicine_id': 'm37',  // لامبدا سيهالوثرين
    'disease_id': 'd87',  // فيروس اصفرار الفول النخري
    'plant_id': 'p18',  // الفول
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس اصفرار الفول النخري على الفول منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد والعين.',
  },
  {
    'medicine_id': 'm37',  // لامبدا سيهالوثرين
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.1–0.3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 7–14 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق البطاطس على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام جداً للنحل والأسماك، ويهيّج الجلد والعين.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على البرتقال منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على الليمون منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p34',  // اليوسفي
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على اليوسفي منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـمرض التدهور السريع في الحمضيات على البرتقال منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd32',  // مرض التدهور السريع في الحمضيات
    'plant_id': 'p35',  // الجريب فروت
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـمرض التدهور السريع في الحمضيات على الجريب فروت منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd88',  // فيروس التفاف أوراق العنب
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق العنب على العنب منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm38',  // سبيروتيترامات
    'disease_id': 'd83',  // فيروس التفاف أوراق البطاطس
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 3–4 أسابيع.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس التفاف أوراق البطاطس على البطاطس منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار نسبياً للنحل المباشر، ويُمنع الرش أثناء الإزهار.',
  },
  {
    'medicine_id': 'm39',  // بيريبروكسيفين
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس تجعد واصفرار أوراق الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام للأسماك والكائنات المائية، وآمن نسبياً للبالغين من الحشرات النافعة.',
  },
  {
    'medicine_id': 'm39',  // بيريبروكسيفين
    'disease_id': 'd78',  // اخضرار الحمضيات (هوانغلونغبينغ)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.5–0.75 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـاخضرار الحمضيات (هوانغلونغبينغ) على البرتقال منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'سام للأسماك والكائنات المائية، وآمن نسبياً للبالغين من الحشرات النافعة.',
  },
  {
    'medicine_id': 'm40',  // سبيروميسيفين
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '0.4–0.6 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 14–21 يوماً.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس تجعد واصفرار أوراق الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm41',  // فلوبيرام
    'disease_id': 'd33',  // تعقد الجذور
    'plant_id': 'p5',  // الطماطم
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'instructions': 'يُضاف مع ماء الري بالتنقيط حول جذور الطماطم عند الزراعة أو في بداية الإصابة لخفض نيماتودا تعقد الجذور.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm41',  // فلوبيرام
    'disease_id': 'd33',  // تعقد الجذور
    'plant_id': 'p9',  // الخيار
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'instructions': 'يُضاف مع ماء الري بالتنقيط حول جذور الخيار عند الزراعة أو في بداية الإصابة لخفض نيماتودا تعقد الجذور.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm41',  // فلوبيرام
    'disease_id': 'd33',  // تعقد الجذور
    'plant_id': 'p10',  // الفلفل
    'prevention_id': null,
    'usage_type': 'وقائي وعلاجي',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'instructions': 'يُضاف مع ماء الري بالتنقيط حول جذور الفلفل عند الزراعة أو في بداية الإصابة لخفض نيماتودا تعقد الجذور.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm41',  // فلوبيرام
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p40',  // الفراولة
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'instructions': 'يُستخدم وقائياً على الفراولة ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm41',  // فلوبيرام
    'disease_id': 'd10',  // العفن الرمادي
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'instructions': 'يُستخدم وقائياً على العنب ضد العفن الرمادي: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm41',  // فلوبيرام
    'disease_id': 'd7',  // البياض الدقيقي في القرعيات
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr34',  // الرش الوقائي بالمبيدات في الوقت المناسب
    'usage_type': 'وقائي',
    'application_method': 'سقي تربة بالتنقيط أو رش.',
    'dosage': '0.4–0.5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الملصق.',
    'instructions': 'يُستخدم وقائياً على الخيار ضد البياض الدقيقي في القرعيات: يُرش قبل ظهور الأعراض وقبل الفترات الرطبة والممطرة، مع تغطية الأوراق جيداً والتقيد بالجرعة وفترة التكرار.',
    'warnings': 'ضار بالأسماك والكائنات المائية، ويهيّج العين.',
  },
  {
    'medicine_id': 'm42',  // أزاديراختين
    'disease_id': 'd28',  // فيروس تجعد واصفرار أوراق الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–7 أيام.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس تجعد واصفرار أوراق الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للثدييات، لكنه يهيّج العين، وسام للأسماك بتركيزات عالية، ويتحلل بالضوء.',
  },
  {
    'medicine_id': 'm42',  // أزاديراختين
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p9',  // الخيار
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–7 أيام.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الخيار منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للثدييات، لكنه يهيّج العين، وسام للأسماك بتركيزات عالية، ويتحلل بالضوء.',
  },
  {
    'medicine_id': 'm42',  // أزاديراختين
    'disease_id': 'd29',  // فيروس موزاييك الخيار
    'plant_id': 'p10',  // الفلفل
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–7 أيام.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس موزاييك الخيار على الفلفل منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للثدييات، لكنه يهيّج العين، وسام للأسماك بتركيزات عالية، ويتحلل بالضوء.',
  },
  {
    'medicine_id': 'm42',  // أزاديراختين
    'disease_id': 'd82',  // فيروس الذبول المبقع في الطماطم
    'plant_id': 'p5',  // الطماطم
    'prevention_id': 'pr36',  // مكافحة الحشرات الناقلة للفيروسات
    'usage_type': 'وقائي',
    'application_method': 'رش ورقي.',
    'dosage': '2–3 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'كل 5–7 أيام.',
    'instructions': 'يُستخدم لخفض أعداد الحشرة الناقلة أو المسببة لـفيروس الذبول المبقع في الطماطم على الطماطم منذ المراحل الأولى للنمو، مع تجنب الرش أثناء الإزهار حفاظاً على النحل والتناوب بين مجموعات المبيدات.',
    'warnings': 'آمن نسبياً للثدييات، لكنه يهيّج العين، وسام للأسماك بتركيزات عالية، ويتحلل بالضوء.',
  },
  {
    'medicine_id': 'm43',  // جليفوسات
    'disease_id': null,
    'plant_id': null,
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'usage_type': 'وقائي',
    'application_method': 'رش على الأعشاب النامية مع تجنب النبات المزروع.',
    'dosage': '2–4 لتر/هكتار حسب نوع الحشائش؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم حسب الحاجة.',
    'instructions': 'يُستخدم لإزالة الحشائش والنباتات العائلة حول الحقل أو حول الأشجار قبل الزراعة، ويُوجَّه الرش بعيداً عن النبات المزروع لأنه غير انتقائي.',
    'warnings': 'يتلف أي نبات أخضر يتعرض له، ويُشتبه في تصنيفه كمادة مسرطنة محتملة، ويُقيّد في بعض الدول.',
  },
  {
    'medicine_id': 'm44',  // بنديميثالين
    'disease_id': null,
    'plant_id': 'p7',  // البصل
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'usage_type': 'وقائي',
    'application_method': 'رش على التربة بعد الزراعة وقبل الإنبات.',
    'dosage': '3–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة واحدة في الموسم.',
    'instructions': 'يُطبق على التربة قبل إنبات الحشائش وبعد زراعة البصل لتقليل الحشائش العائلة للأمراض والآفات، ويحتاج رطوبة تربة كافية.',
    'warnings': 'ضار بالأسماك، ويهيّج الجلد والعين، ولا يُستعمل على أراضٍ رملية جداً دون ملصق.',
  },
  {
    'medicine_id': 'm44',  // بنديميثالين
    'disease_id': null,
    'plant_id': 'p8',  // الثوم
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'usage_type': 'وقائي',
    'application_method': 'رش على التربة بعد الزراعة وقبل الإنبات.',
    'dosage': '3–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة واحدة في الموسم.',
    'instructions': 'يُطبق على التربة قبل إنبات الحشائش وبعد زراعة الثوم لتقليل الحشائش العائلة للأمراض والآفات، ويحتاج رطوبة تربة كافية.',
    'warnings': 'ضار بالأسماك، ويهيّج الجلد والعين، ولا يُستعمل على أراضٍ رملية جداً دون ملصق.',
  },
  {
    'medicine_id': 'm44',  // بنديميثالين
    'disease_id': null,
    'plant_id': 'p6',  // البطاطس
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'usage_type': 'وقائي',
    'application_method': 'رش على التربة بعد الزراعة وقبل الإنبات.',
    'dosage': '3–5 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة واحدة في الموسم.',
    'instructions': 'يُطبق على التربة قبل إنبات الحشائش وبعد زراعة البطاطس لتقليل الحشائش العائلة للأمراض والآفات، ويحتاج رطوبة تربة كافية.',
    'warnings': 'ضار بالأسماك، ويهيّج الجلد والعين، ولا يُستعمل على أراضٍ رملية جداً دون ملصق.',
  },
  {
    'medicine_id': 'm45',  // كلودينافوب-بروبارجيل
    'disease_id': null,
    'plant_id': 'p1',  // القمح
    'prevention_id': 'pr10',  // إدارة الحشائش وإزالة العوائل البديلة
    'usage_type': 'وقائي',
    'application_method': 'رش على الأعشاب النامية في مرحلة 2–4 أوراق.',
    'dosage': '0.25–0.4 لتر/هكتار؛ راجع الملصق.',
    'application_interval': 'مرة واحدة في الموسم.',
    'instructions': 'يُرش على الحشائش النجيلية في مرحلة 2–4 أوراق داخل حقل القمح، ولا يؤثر على الحشائش عريضة الأوراق.',
    'warnings': 'سام للأسماك، ويهيّج الجلد والعين، ولا يؤثر على الأعشاب عريضة الأوراق.',
  },
  {
    'medicine_id': 'm46',  // حديد مخلبي (EDDHA)
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'إضافة للتربة أو سقي بالتنقيط.',
    'dosage': '30–100 جم/شجرة حسب العمر؛ أو 20–40 كجم/هكتار للخضروات؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُضاف إلى تربة البرتقال أو مع ماء الري بالتنقيط لعلاج الاصفرار الحديدي، ويُفضل بعد تحليل التربة والأوراق.',
    'warnings': 'آمن نسبياً، لكن الإفراط يسبب حرق الجذور، ويتلف الأواني المعدنية.',
  },
  {
    'medicine_id': 'm46',  // حديد مخلبي (EDDHA)
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'إضافة للتربة أو سقي بالتنقيط.',
    'dosage': '30–100 جم/شجرة حسب العمر؛ أو 20–40 كجم/هكتار للخضروات؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُضاف إلى تربة الليمون أو مع ماء الري بالتنقيط لعلاج الاصفرار الحديدي، ويُفضل بعد تحليل التربة والأوراق.',
    'warnings': 'آمن نسبياً، لكن الإفراط يسبب حرق الجذور، ويتلف الأواني المعدنية.',
  },
  {
    'medicine_id': 'm46',  // حديد مخلبي (EDDHA)
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'plant_id': 'p23',  // الخوخ
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'إضافة للتربة أو سقي بالتنقيط.',
    'dosage': '30–100 جم/شجرة حسب العمر؛ أو 20–40 كجم/هكتار للخضروات؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُضاف إلى تربة الخوخ أو مع ماء الري بالتنقيط لعلاج الاصفرار الحديدي، ويُفضل بعد تحليل التربة والأوراق.',
    'warnings': 'آمن نسبياً، لكن الإفراط يسبب حرق الجذور، ويتلف الأواني المعدنية.',
  },
  {
    'medicine_id': 'm46',  // حديد مخلبي (EDDHA)
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'plant_id': 'p14',  // العنب
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'إضافة للتربة أو سقي بالتنقيط.',
    'dosage': '30–100 جم/شجرة حسب العمر؛ أو 20–40 كجم/هكتار للخضروات؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُضاف إلى تربة العنب أو مع ماء الري بالتنقيط لعلاج الاصفرار الحديدي، ويُفضل بعد تحليل التربة والأوراق.',
    'warnings': 'آمن نسبياً، لكن الإفراط يسبب حرق الجذور، ويتلف الأواني المعدنية.',
  },
  {
    'medicine_id': 'm46',  // حديد مخلبي (EDDHA)
    'disease_id': 'd35',  // الاصفرار الحديدي (الكلوروزس)
    'plant_id': 'p32',  // الأفوكادو
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'إضافة للتربة أو سقي بالتنقيط.',
    'dosage': '30–100 جم/شجرة حسب العمر؛ أو 20–40 كجم/هكتار للخضروات؛ راجع الملصق.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُضاف إلى تربة الأفوكادو أو مع ماء الري بالتنقيط لعلاج الاصفرار الحديدي، ويُفضل بعد تحليل التربة والأوراق.',
    'warnings': 'آمن نسبياً، لكن الإفراط يسبب حرق الجذور، ويتلف الأواني المعدنية.',
  },
  {
    'medicine_id': 'm47',  // كبريتات الزنك
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'plant_id': 'p15',  // البرتقال
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'رش ورقي أو إضافة للتربة.',
    'dosage': 'رشاً 2–4 جم/لتر؛ أو 20–40 كجم/هكتار للتربة؛ راجع المصدر.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُرش على أوراق البرتقال أو يُضاف للتربة لتصحيح نقص الزنك، مع تجنب التركيز الزائد لحرق الأوراق.',
    'warnings': 'قد يحرق الأوراق عند التركيز الزائد، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm47',  // كبريتات الزنك
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'plant_id': 'p33',  // الليمون
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'رش ورقي أو إضافة للتربة.',
    'dosage': 'رشاً 2–4 جم/لتر؛ أو 20–40 كجم/هكتار للتربة؛ راجع المصدر.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُرش على أوراق الليمون أو يُضاف للتربة لتصحيح نقص الزنك، مع تجنب التركيز الزائد لحرق الأوراق.',
    'warnings': 'قد يحرق الأوراق عند التركيز الزائد، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm47',  // كبريتات الزنك
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'plant_id': 'p23',  // الخوخ
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'رش ورقي أو إضافة للتربة.',
    'dosage': 'رشاً 2–4 جم/لتر؛ أو 20–40 كجم/هكتار للتربة؛ راجع المصدر.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُرش على أوراق الخوخ أو يُضاف للتربة لتصحيح نقص الزنك، مع تجنب التركيز الزائد لحرق الأوراق.',
    'warnings': 'قد يحرق الأوراق عند التركيز الزائد، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm47',  // كبريتات الزنك
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'plant_id': 'p21',  // التفاح
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'رش ورقي أو إضافة للتربة.',
    'dosage': 'رشاً 2–4 جم/لتر؛ أو 20–40 كجم/هكتار للتربة؛ راجع المصدر.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُرش على أوراق التفاح أو يُضاف للتربة لتصحيح نقص الزنك، مع تجنب التركيز الزائد لحرق الأوراق.',
    'warnings': 'قد يحرق الأوراق عند التركيز الزائد، ويهيّج العين والجلد.',
  },
  {
    'medicine_id': 'm47',  // كبريتات الزنك
    'disease_id': 'd96',  // نقص الزنك (التبرقش)
    'plant_id': 'p3',  // الذرة الصفراء
    'prevention_id': 'pr41',  // تحليل التربة والأوراق وتصحيح نقص العناصر
    'usage_type': 'علاجي',
    'application_method': 'رش ورقي أو إضافة للتربة.',
    'dosage': 'رشاً 2–4 جم/لتر؛ أو 20–40 كجم/هكتار للتربة؛ راجع المصدر.',
    'application_interval': 'مرة أو مرتين في الموسم.',
    'instructions': 'يُرش على أوراق الذرة الصفراء أو يُضاف للتربة لتصحيح نقص الزنك، مع تجنب التركيز الزائد لحرق الأوراق.',
    'warnings': 'قد يحرق الأوراق عند التركيز الزائد، ويهيّج العين والجلد.',
  },
];
