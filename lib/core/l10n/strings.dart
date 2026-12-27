/// Minimal Arabic / English string table.
class S {
  final String lang;
  const S(this.lang);

  bool get isArabic => lang == 'ar';

  String _t(String key) => (_all[lang] ?? _all['en']!)[key] ?? _all['en']![key] ?? key;

  String get appName => 'GAMEFORGE';
  String get tagline => _t('tagline');
  String get newProject => _t('newProject');
  String get newProjectSub => _t('newProjectSub');
  String get myProjects => _t('myProjects');
  String get myProjectsSub => _t('myProjectsSub');
  String get templates => _t('templates');
  String get templatesSub => _t('templatesSub');
  String get assets => _t('assets');
  String get assetsSub => _t('assetsSub');
  String get tutorials => _t('tutorials');
  String get tutorialsSub => _t('tutorialsSub');
  String get settings => _t('settings');
  String get settingsSub => _t('settingsSub');
  String comingIn(int phase) => _t('comingIn').replaceAll('{n}', '$phase');
  String get phaseLabel => _t('phaseLabel');
  String get projectName => _t('projectName');
  String get orientation => _t('orientation');
  String get landscape => _t('landscape');
  String get portrait => _t('portrait');
  String get create => _t('create');
  String get cancel => _t('cancel');
  String get save => _t('save');
  String get noProjects => _t('noProjects');
  String get noProjectsHint => _t('noProjectsHint');
  String get rename => _t('rename');
  String get duplicate => _t('duplicate');
  String get delete => _t('delete');
  String get deleteTitle => _t('deleteTitle');
  String deleteBody(String name) => _t('deleteBody').replaceAll('{name}', name);
  String get nameEmpty => _t('nameEmpty');
  String get nameTooLong => _t('nameTooLong');
  String get language => _t('language');
  String get arabic => 'العربية';
  String get english => 'English';
  String get projectCreated => _t('projectCreated');
  String get projectDeleted => _t('projectDeleted');
  String get projectDuplicated => _t('projectDuplicated');
  String get projectRenamed => _t('projectRenamed');
  String limitReached(int n) => _t('limitReached').replaceAll('{n}', '$n');
  String get storageError => _t('storageError');
  String get editorSoon => _t('editorSoon');
  String get about => _t('about');
  String get version => _t('version');
  String get plan => _t('plan');
  String get planFree => _t('planFree');
  String get updated => _t('updated');
  String get copySuffix => _t('copySuffix');
  String get untitled => _t('untitled');

  static const Map<String, Map<String, String>> _all = {
    'ar': {
      'tagline': 'استوديو ألعابك في جيبك',
      'newProject': 'مشروع جديد',
      'newProjectSub': 'ابدأ لعبة من الصفر',
      'myProjects': 'مشاريعي',
      'myProjectsSub': 'مشاريعك المحفوظة',
      'templates': 'القوالب',
      'templatesSub': 'ألعاب جاهزة للتعديل',
      'assets': 'مكتبة الأصول',
      'assetsSub': 'صور وأصوات',
      'tutorials': 'الدروس',
      'tutorialsSub': 'تعلّم خطوة بخطوة',
      'settings': 'الإعدادات',
      'settingsSub': 'اللغة والحساب',
      'comingIn': 'تتوفر في المرحلة {n}',
      'phaseLabel': 'المرحلة',
      'projectName': 'اسم المشروع',
      'orientation': 'اتجاه الشاشة',
      'landscape': 'أفقي',
      'portrait': 'عمودي',
      'create': 'إنشاء',
      'cancel': 'إلغاء',
      'save': 'حفظ',
      'noProjects': 'لا توجد مشاريع بعد',
      'noProjectsHint': 'اضغط على «مشروع جديد» لبدء أول لعبة لك.',
      'rename': 'إعادة تسمية',
      'duplicate': 'نسخ',
      'delete': 'حذف',
      'deleteTitle': 'حذف المشروع؟',
      'deleteBody': 'سيتم حذف «{name}» نهائياً ولا يمكن استرجاعه.',
      'nameEmpty': 'أدخل اسماً للمشروع',
      'nameTooLong': 'الاسم طويل جداً (40 حرفاً كحد أقصى)',
      'language': 'اللغة',
      'projectCreated': 'تم إنشاء المشروع',
      'projectDeleted': 'تم حذف المشروع',
      'projectDuplicated': 'تم نسخ المشروع',
      'projectRenamed': 'تمت إعادة التسمية',
      'limitReached': 'وصلت إلى حد النسخة المجانية ({n} مشاريع).',
      'storageError': 'تعذّر الوصول إلى التخزين. حاول مرة أخرى.',
      'editorSoon': 'المحرر يُبنى في المرحلة 2.',
      'about': 'حول التطبيق',
      'version': 'الإصدار',
      'plan': 'الخطة',
      'planFree': 'مجانية',
      'updated': 'آخر تعديل',
      'copySuffix': 'نسخة',
      'untitled': 'بدون اسم',
    },
    'en': {
      'tagline': 'Your game studio in your pocket',
      'newProject': 'New Project',
      'newProjectSub': 'Start a game from scratch',
      'myProjects': 'My Projects',
      'myProjectsSub': 'Your saved projects',
      'templates': 'Templates',
      'templatesSub': 'Ready-made games to edit',
      'assets': 'Asset Library',
      'assetsSub': 'Images and sounds',
      'tutorials': 'Tutorials',
      'tutorialsSub': 'Learn step by step',
      'settings': 'Settings',
      'settingsSub': 'Language and account',
      'comingIn': 'Available in phase {n}',
      'phaseLabel': 'Phase',
      'projectName': 'Project name',
      'orientation': 'Orientation',
      'landscape': 'Landscape',
      'portrait': 'Portrait',
      'create': 'Create',
      'cancel': 'Cancel',
      'save': 'Save',
      'noProjects': 'No projects yet',
      'noProjectsHint': 'Tap "New Project" to start your first game.',
      'rename': 'Rename',
      'duplicate': 'Duplicate',
      'delete': 'Delete',
      'deleteTitle': 'Delete project?',
      'deleteBody': '"{name}" will be permanently deleted.',
      'nameEmpty': 'Enter a project name',
      'nameTooLong': 'Name is too long (max 40 characters)',
      'language': 'Language',
      'projectCreated': 'Project created',
      'projectDeleted': 'Project deleted',
      'projectDuplicated': 'Project duplicated',
      'projectRenamed': 'Project renamed',
      'limitReached': 'You reached the free plan limit ({n} projects).',
      'storageError': 'Could not access storage. Please try again.',
      'editorSoon': 'The editor is built in phase 2.',
      'about': 'About',
      'version': 'Version',
      'plan': 'Plan',
      'planFree': 'Free',
      'updated': 'Updated',
      'copySuffix': 'copy',
      'untitled': 'Untitled',
    },
  };
}
