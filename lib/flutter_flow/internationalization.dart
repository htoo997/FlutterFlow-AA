import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _kLocaleStorageKey = '__locale_key__';

class FFLocalizations {
  FFLocalizations(this.locale);

  final Locale locale;

  static FFLocalizations of(BuildContext context) =>
      Localizations.of<FFLocalizations>(context, FFLocalizations)!;

  static List<String> languages() => ['en', 'th', 'nl', 'de'];

  static late SharedPreferences _prefs;
  static Future initialize() async =>
      _prefs = await SharedPreferences.getInstance();
  static Future storeLocale(String locale) =>
      _prefs.setString(_kLocaleStorageKey, locale);
  static Locale? getStoredLocale() {
    final locale = _prefs.getString(_kLocaleStorageKey);
    return locale != null && locale.isNotEmpty ? createLocale(locale) : null;
  }

  String get languageCode => locale.toString();
  String? get languageShortCode =>
      _languagesWithShortCode.contains(locale.toString())
          ? '${locale.toString()}_short'
          : null;
  int get languageIndex => languages().contains(languageCode)
      ? languages().indexOf(languageCode)
      : 0;

  String getText(String key) =>
      (kTranslationsMap[key] ?? {})[locale.toString()] ?? '';

  String getVariableText({
    String? enText = '',
    String? thText = '',
    String? nlText = '',
    String? deText = '',
  }) =>
      [enText, thText, nlText, deText][languageIndex] ?? '';

  static const Set<String> _languagesWithShortCode = {
    'ar',
    'az',
    'ca',
    'cs',
    'da',
    'de',
    'dv',
    'en',
    'es',
    'et',
    'fi',
    'fr',
    'gr',
    'he',
    'hi',
    'hu',
    'it',
    'km',
    'ku',
    'mn',
    'ms',
    'no',
    'pt',
    'ro',
    'ru',
    'rw',
    'sv',
    'th',
    'uk',
    'vi',
  };
}

/// Used if the locale is not supported by GlobalMaterialLocalizations.
class FallbackMaterialLocalizationDelegate
    extends LocalizationsDelegate<MaterialLocalizations> {
  const FallbackMaterialLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<MaterialLocalizations> load(Locale locale) async =>
      SynchronousFuture<MaterialLocalizations>(
        const DefaultMaterialLocalizations(),
      );

  @override
  bool shouldReload(FallbackMaterialLocalizationDelegate old) => false;
}

/// Used if the locale is not supported by GlobalCupertinoLocalizations.
class FallbackCupertinoLocalizationDelegate
    extends LocalizationsDelegate<CupertinoLocalizations> {
  const FallbackCupertinoLocalizationDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<CupertinoLocalizations> load(Locale locale) =>
      SynchronousFuture<CupertinoLocalizations>(
        const DefaultCupertinoLocalizations(),
      );

  @override
  bool shouldReload(FallbackCupertinoLocalizationDelegate old) => false;
}

class FFLocalizationsDelegate extends LocalizationsDelegate<FFLocalizations> {
  const FFLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => _isSupportedLocale(locale);

  @override
  Future<FFLocalizations> load(Locale locale) =>
      SynchronousFuture<FFLocalizations>(FFLocalizations(locale));

  @override
  bool shouldReload(FFLocalizationsDelegate old) => false;
}

Locale createLocale(String language) => language.contains('_')
    ? Locale.fromSubtags(
        languageCode: language.split('_').first,
        scriptCode: language.split('_').last,
      )
    : Locale(language);

bool _isSupportedLocale(Locale locale) {
  final language = locale.toString();
  return FFLocalizations.languages().contains(
    language.endsWith('_')
        ? language.substring(0, language.length - 1)
        : language,
  );
}

final kTranslationsMap = <Map<String, Map<String, String>>>[
  // Profile
  {
    'otqqeecu': {
      'en': 'My profile',
      'de': 'Mein Profil',
      'nl': 'Mijn Profiel',
      'th': 'โปรไฟล์ของฉัน',
    },
    '14frg3jj': {
      'en': 'Articles',
      'de': 'Artikel',
      'nl': 'Artikelen',
      'th': 'บทความ',
    },
    'kkckxdxg': {
      'en': 'About us',
      'de': 'Über uns',
      'nl': 'Over ons',
      'th': 'เกี่ยวกับเรา',
    },
    'w0lzl41b': {
      'en': 'Help',
      'de': 'Hilfe',
      'nl': 'Help',
      'th': 'ความช่วยเหลือ',
    },
    'vsrs0leq': {
      'en': 'Rate us ',
      'de': 'Bewerten Sie uns',
      'nl': 'Beoordeel ons',
      'th': 'ให้คะแนนเรา',
    },
    'rtqhtx9m': {
      'en': 'Log out',
      'de': 'Ausloggen',
      'nl': 'Uitloggen',
      'th': 'ออกจากระบบ',
    },
    'sgunfr2w': {
      'en': 'Request Account Deletion',
      'de': 'Konto löschen',
      'nl': 'Verzoek tot verwijdering van account',
      'th': 'ลบบัญชี',
    },
    'rb8f6rif': {
      'en': 'Account',
      'de': 'Konto',
      'nl': 'Account',
      'th': 'บัญชี',
    },
    'peftopii': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // MyPolicies
  {
    'w6jl65rc': {
      'en': 'Insurance Policies',
      'de': 'Versicherungen',
      'nl': '',
      'th': 'ประกันภัย',
    },
    'rlxkxbjm': {
      'en': 'Active Policies',
      'de': 'Aktiv',
      'nl': 'Actieve polissen',
      'th': 'กรมธรรม์ที่มีผลบังคับ',
    },
    'x0pwcl3w': {
      'en': 'Inactive Policies',
      'de': 'Inaktiv',
      'nl': 'Inactieve polissen',
      'th': 'กรมธรรม์ที่หมดอายุ ',
    },
    'wkf2a816': {
      'en': 'Policy Summary',
      'de': 'Übersicht ',
      'nl': 'Polisoverzicht',
      'th': 'รายละเอียดกรมธรรม์',
    },
    'p9vd4fv1': {
      'en': 'Total Policies',
      'de': 'Gesamt',
      'nl': 'Totaal aantal polissen',
      'th': 'กรมธรรม์ทั้งหมด',
    },
    '2ycp3d4o': {
      'en': 'Active Policies',
      'de': 'Aktiv',
      'nl': 'Actieve polissen',
      'th': 'กรมธรรม์ทีมีผลบังคับ',
    },
    'rhc40flf': {
      'en': 'Inactive Policies',
      'de': 'Inaktiv',
      'nl': 'Inactieve polissen',
      'th': 'กรมธรรม์หมดอายุ',
    },
    '1fk719nn': {
      'en': 'Product Type',
      'de': 'Produkt',
      'nl': 'Producttype',
      'th': 'ประเภทผลิตภัณฑ์',
    },
    'edxv5c57': {
      'en': 'Insurer Name',
      'de': 'Versicherer',
      'nl': 'Naam verzekeraar',
      'th': 'ชื่อบริษัทประกันภัย',
    },
    'zlo9qdnt': {
      'en': 'Renewal Date',
      'de': 'Verl.-Datum',
      'nl': 'Verlengingsdatum',
      'th': 'วันที่ต่ออายุ',
    },
    'ts5uxcwy': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // OTP
  {
    '6drfsaip': {
      'en': 'Please enter the code sent to ',
      'de': 'Bitte geben Sie den an Sie gesendeten Code ein',
      'nl': 'Voer de code in die is verzonden naar',
      'th': 'กรุณากรอกรหัสที่ส่งไปยัง',
    },
    'parezg83': {
      'en':
          'Enter your email for the verification process. we will send 4 digits code to your email.',
      'de':
          'Geben Sie Ihre E-Mail für die Verifizierung ein. Wir senden Ihnen einen 4-stelligen Code per E-Mail.',
      'nl':
          'Voer je e-mailadres in voor het verificatieproces. We sturen een code van 4 cijfers naar je e-mailadres',
      'th': 'กรุณากรอกอีเมลและรหัสผ่านเพื่อสมัครสมาชิก',
    },
    '2aiux539': {
      'en': 'Next',
      'de': 'Weiter',
      'nl': 'Volgende',
      'th': 'ถัดไป',
    },
    '2c3r5q8i': {
      'en': 'Didn’t get code? ',
      'de': 'Keinen Code erhalten? ',
      'nl': 'Geen code ontvangen?',
      'th': 'ไม่ได้รับรหัส?',
    },
    'jdnl0cr0': {
      'en': 'Resend OTP',
      'de': 'OTP erneut senden',
      'nl': 'Stuur eenmalige code opnieuw',
      'th': 'ส่งรหัสอีกครั้ง',
    },
    'w9okf2r3': {
      'en': 'OTP has sent to this email',
      'de': 'OTP wurde an diese E-Mail-Adresse gesendet',
      'nl': 'OTP is naar dit e-mailadres verzonden',
      'th': 'ส่งรหัส OTP ไปที่อีเมลนี้แล้ว',
    },
    '9s9x10w2': {
      'en': 'Resent OTP',
      'de': 'OTP erneut senden',
      'nl': 'OTP opnieuw verzenden',
      'th': 'ส่งรหัส OTP อีกครั้ง',
    },
    '93w82bkw': {
      'en': 'Enter valid OTP',
      'de': 'OTP eingeben',
      'nl': 'Voer een geldige eenmalige (OTP)code in',
      'th': 'กรุณากรอกรหัส OTP ให้ถูกต้อง',
    },
    '3v3ahb45': {
      'en': 'OTP Verification',
      'de': 'OTP-Verifizierung',
      'nl': 'Verificatie met eenmalige (OTP) code',
      'th': 'การยืนยัน OTP',
    },
    '978v8i7v': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // SignUp
  {
    'duqr55ly': {
      'en': 'Sign up',
      'de': 'Registrieren',
      'nl': 'Aanmelden',
      'th': 'สมัครสมาชิก',
    },
    'wbkt3vye': {
      'en': 'Please enter your email address and password details for sign up.',
      'de': 'Zum Registrieren E-Mail und Passwort eingeben.',
      'nl': 'Voer je e-mailadres en wachtwoordgegevens in om je aan te melden',
      'th': 'กรุณากรอกอีเมลและรหัสผ่านเพื่อสมัครสมาชิก',
    },
    'ujmvecro': {
      'en': 'First name',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    'sni2o7nh': {
      'en': 'Enter First Name',
      'de': 'Vorname eingeben',
      'nl': 'Voer voornaam in',
      'th': 'กรอกชื่อจริง',
    },
    '654uj1fb': {
      'en': 'Middle name (Optional)',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    'nx4vc4fj': {
      'en': 'Enter Middle Name  (Optional)',
      'de': 'Nachname eingeben',
      'nl': 'Voer achternaam in',
      'th': 'กรอกนามสกุล',
    },
    'xlpfi34m': {
      'en': 'Last name',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    'mmznqb28': {
      'en': 'Enter Last Name',
      'de': 'Nachname eingeben',
      'nl': 'Voer achternaam in',
      'th': 'กรอกนามสกุล',
    },
    'dkvgkfji': {
      'en': 'Email address',
      'de': 'E-Mail ',
      'nl': 'E-mailadres',
      'th': 'อีเมล',
    },
    'gj2bzqsl': {
      'en': 'Enter Email address',
      'de': 'E-Mail Adresse eingeben',
      'nl': 'oer e-mailadres in',
      'th': 'กรอกอีเมล',
    },
    'kufes1zo': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    'zcd70azt': {
      'en': 'Date of Birth',
      'de': 'Geburtsdatum',
      'nl': 'Geboortedatum',
      'th': 'วันเดือนปีเกิด',
    },
    '016j2sqb': {
      'en': 'Enter Password',
      'de': 'Passwort eingeben',
      'nl': 'Voer wachtwoord in',
      'th': 'กรอกรหัสผ่าน',
    },
    '345e3n0z': {
      'en': 'Enter Password',
      'de': 'Passwort eingeben',
      'nl': 'Voer wachtwoord in',
      'th': 'กรอกรหัสผ่าน',
    },
    '80c35bk3': {
      'en': 'Sign Up',
      'de': 'Registrieren',
      'nl': 'Aanmelden',
      'th': 'สมัครสมาชิก',
    },
    'zjrg339o': {
      'en': 'First Name is required',
      'de': 'Vorname ist erforderlich',
      'nl': 'Voornaam is vereist',
      'th': 'กรอกชื่อจริง',
    },
    'hu0vrgee': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Selecteer een optie uit de lijst, alsjeblieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '9wah07nf': {
      'en': 'Last Name is required',
      'de': 'Nachname ist erforderlich',
      'nl': 'Achternaam is vereist',
      'th': 'จำเป็นต้องกรอกนามสกุล',
    },
    'j40uhy8b': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Selecteer een optie uit de lijst, alsjeblieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'pks1igm5': {
      'en': 'Email is required',
      'de': 'E-Mail ist erforderlich',
      'nl': 'E-mailadres is vereist',
      'th': 'จำเป็นต้องกรอกอีเมล',
    },
    '5xlga0x9': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Selecteer een optie uit de lijst, alsjeblieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'e4gxpxw6': {
      'en': 'Date of Birth is required',
      'de': 'Geburtsdatum ist erforderlich',
      'nl': 'Geboortedatum is vereist',
      'th': 'จำเป็นต้องกรอกวันเดือนปีเกิด',
    },
    'umhz3fz8': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Selecteer een optie uit de lijst, alsjeblieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'qv8fbv5f': {
      'en': 'Password is required',
      'de': 'Passwort ist erforderlich',
      'nl': 'Wachtwoord is vereist',
      'th': 'จำเป็นต้องกรอกรหัสผ่าน',
    },
    'nq5wkrxn': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Selecteer een optie uit de lijst, alsjeblieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'ynjtphyw': {
      'en': 'Already have an account? ',
      'de': 'Sie haben bereits ein Konto? ',
      'nl': 'Heeft u al een account?',
      'th': 'มีบัญชีอยู่แล้ว?',
    },
    'tazx55o7': {
      'en': 'Log in',
      'de': 'Anmelden',
      'nl': 'Inloggen',
      'th': 'เข้าสู่ระบบ',
    },
    '6z1fzkj3': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // SignIn
  {
    'b4fcvemm': {
      'en': 'Log in',
      'de': 'Anmelden',
      'nl': 'Inloggen',
      'th': 'เข้าสู่ระบบ',
    },
    '0z4ti22k': {
      'en': 'Please enter your email address and password details to login.',
      'de': 'Zum Anmelden E-Mail und Passwort eingeben.',
      'nl': 'Voer je e-mailadres en wachtwoord in om in te loggen.',
      'th': 'กรุณากรอกอีเมลและรหัสผ่านเพื่อเข้าสู่ระบบ',
    },
    '4818kod3': {
      'en': 'Email address',
      'de': 'E-Mail Adresse',
      'nl': 'e-mailadres',
      'th': 'อีเมล',
    },
    '4nqnosn7': {
      'en': 'Email address',
      'de': 'E-Mail Adresse',
      'nl': 'e-mailadres',
      'th': 'อีเมล',
    },
    'fz72pxj0': {
      'en': 'Password',
      'de': 'Passwort',
      'nl': 'Wachtwoord',
      'th': 'รหัสผ่าน',
    },
    'xqn11mv9': {
      'en': 'Password',
      'de': 'Passwort',
      'nl': 'Wachtwoord',
      'th': 'รหัสผ่าน',
    },
    'pjrk3str': {
      'en': 'Forgot password?',
      'de': 'Passwort vergessen?',
      'nl': 'Wachtwoord vergeten?',
      'th': 'ลืมรหัสผ่าน?',
    },
    'faexi5gn': {
      'en': 'Log in',
      'de': 'Anmelden',
      'nl': 'Inloggen',
      'th': 'เข้าสู่ระบบ',
    },
    'eh5p22e7': {
      'en': 'Enter valid email',
      'de': 'Bitte geben Sie eine gültige E-Mail-Adresse ein.',
      'nl': 'Voer een geldig e-mailadres in',
      'th': 'กรุณากรอกอีเมลให้ถูกต้อง',
    },
    '0i7ofuxx': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'e5e9eqgp': {
      'en': 'Enter valid password',
      'de': 'Bitte geben Sie eine gültiges Passwort ein',
      'nl': 'Voer een geldig wachtwoord in',
      'th': 'กรุณากรอกรหัสผ่านให้ถูกต้อง',
    },
    'dna0pu6y': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'lfgljvou': {
      'en': 'Don’t have an account? ',
      'de': 'Haben Sie noch kein Konto?',
      'nl': 'Heb je nog geen account?',
      'th': 'ยังไม่มีบัญชี?',
    },
    'e1l0uwzr': {
      'en': 'Sign up',
      'de': 'Registrieren',
      'nl': 'Aanmelden',
      'th': 'สมัครสมาชิก',
    },
    'imy6y167': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // PolicyDetails
  {
    '47fhsvtx': {
      'en': 'Policy Details',
      'de': 'Versicherungsdetails',
      'nl': 'Polisgegevens',
      'th': 'รายละเอียดกรมธรรม์',
    },
    'cvrgyky3': {
      'en': 'Product Type',
      'de': 'Produkttyp',
      'nl': 'Producttype',
      'th': 'ประเภทผลิตภัณฑ์',
    },
    's10uxizu': {
      'en': 'Start Date',
      'de': 'Startdatum',
      'nl': 'Startdatum',
      'th': 'วันที่เริ่มต้น',
    },
    'mnlm58zo': {
      'en': 'End Date',
      'de': 'Enddatum',
      'nl': 'Enddatum',
      'th': 'วันที่สิ้นสุด',
    },
    'tzgn71h0': {
      'en': 'Insurance Company Name',
      'de': 'Versicherungsgesellschaft',
      'nl': 'Naam verzekeringsmaatschappij',
      'th': 'ชื่อบริษัทประกันภัย',
    },
    'y6es27xx': {
      'en': 'Policy Number',
      'de': 'Policennummer',
      'nl': 'Polisnummer',
      'th': 'เลขที่กรมธรรม์',
    },
    'hsb9hnpf': {
      'en': 'Insured On This Policy',
      'de': 'Versicherte Person ',
      'nl': 'Verzekerde op deze polis',
      'th': 'ผู้เอาประกันภัยในกรมธรรม์นี้',
    },
    'nk5xna4s': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // SplashScreen
  {
    'u8o5s8qx': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // Help
  {
    'tk8617ao': {
      'en': 'Help',
      'de': 'Hilfe',
      'nl': 'Hulp',
      'th': 'ความช่วยเหลือ',
    },
    'cqbpklsm': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // BlogList
  {
    'l1cp0whu': {
      'en': 'Articles',
      'de': 'Artikel',
      'nl': 'Artikelen',
      'th': 'บทความ',
    },
    'mn6616wy': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // ProfileDetails
  {
    '5ccc17a0': {
      'en': 'Name',
      'de': 'Name',
      'nl': 'Naam',
      'th': 'ชื่อ',
    },
    's2m5gsqv': {
      'en': 'Nickname',
      'de': 'Spitzname',
      'nl': 'Roepnaam',
      'th': 'ชื่อเล่น',
    },
    'j2l70kmv': {
      'en': 'Email address',
      'de': 'E-Mail Adresse',
      'nl': 'e-mailadres',
      'th': 'อีเมล',
    },
    'gtt4zd6y': {
      'en': 'Date of birth',
      'de': 'Geburtsdatum',
      'nl': 'Geboortedatum',
      'th': 'วันเดือนปีเกิด',
    },
    '5xkd0gy4': {
      'en': 'My Profile',
      'de': 'Mein Profil',
      'nl': 'Mijn Profiel',
      'th': 'โปรไฟล์ของฉัน',
    },
    'u2tmc6op': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // TravelForm
  {
    'k194khf7': {
      'en': 'Travel Insurance',
      'de': 'Reiseversicherung',
      'nl': 'Reisverzekering',
      'th': 'ประกันการเดินทาง',
    },
    'm0j2bbdz': {
      'en': 'Get Your Discounted Quote',
      'de': 'Fordern  Sie Ihr vergünstigtes Angebot an.',
      'nl': 'Ontvang uw offerte met korting',
      'th': 'รับใบเสนอราคาพิเศษของคุณ',
    },
    'ppgxy09o': {
      'en': 'Travel Insurance',
      'de': 'Reiseversicherung',
      'nl': 'Reisverzekering',
      'th': 'ประกันการเดินทาง',
    },
    'js7jg4t2': {
      'en': 'First Name',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    'jmup1uli': {
      'en': 'Last Name',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    'qps3iwdq': {
      'en': 'Email',
      'de': 'E-Mail',
      'nl': 'E-mail',
      'th': 'อีเมล',
    },
    '3x58j9ls': {
      'en': 'Phone Number',
      'de': 'Telefonnummer',
      'nl': 'Telefoonnummer',
      'th': 'เบอร์โทรศัพท์',
    },
    'pztdtp9n': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    'yk4uuj8r': {
      'en': 'What kind of travel insurance?',
      'de': 'Welche Art von Reiseversicherung?',
      'nl': 'Wat voor soort reisverzekering',
      'th': 'คุณต้องการประกันการเดินทางประเภทใด?',
    },
    'c2olvuyl': {
      'en': 'Search...',
      'de': 'Suche ...',
      'nl': 'Zoeken…',
      'th': 'ค้นหา...',
    },
    'o0ums52b': {
      'en': 'Single Trip',
      'de': 'Einmalreise',
      'nl': 'Kortlopende reisverzekering',
      'th': 'เดินทางครั้งเดียว',
    },
    '1bv9dvq9': {
      'en': 'Annual Coverage',
      'de': 'Jahresversicherung',
      'nl': 'Jaarlijkse dekking',
      'th': 'ความคุ้มครองรายปี',
    },
    'fvvdqq3x': {
      'en': 'Get Your Quote',
      'de': 'Erhalten Sie Ihr Angebot',
      'nl': 'Vraag uw offerte aan',
      'th': 'รับใบเสนอราคา',
    },
    'iidvnhui': {
      'en': 'FirstName is required',
      'de': 'Vorname ist erforderlich',
      'nl': 'Voornaam is verplicht',
      'th': 'จำเป็นต้องกรอกชื่อจริง',
    },
    'lnf5778p': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'pasun554': {
      'en': 'LastName is required',
      'de': 'Nachname ist erforderlich',
      'nl': 'Achternaam is verplicht',
      'th': 'จำเป็นต้องกรอกนามสกุล',
    },
    'zjcrqgbg': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'sgvpfys9': {
      'en': 'PrimaryEmail is required',
      'de': 'Primäre E-Mail ist erforderlich',
      'nl': 'Primair e-mailadres is verplicht',
      'th': 'กรอกอีเมลหลัก',
    },
    'ze7xa00m': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'k76xgb1d': {
      'en': 'Phone Number is required',
      'de': 'Telefonnummer ist erforderlich',
      'nl': 'Telefoonnummer is verplicht',
      'th': 'กรอกหมายเลขโทรศัพท์',
    },
    '3t0s64yo': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'gorx7ta9': {
      'en': 'Please Select Type of Travel Insurance',
      'de': 'Bitte wählen Sie die Art der Reiseversicherung.',
      'nl': 'Selecteer het type reisverzekering',
      'th': 'กรุณาเลือกประเภทของประกันการเดินทาง',
    },
    'oixj787u': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'fhvd54s2': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // LifeForm
  {
    '5ldm0jsp': {
      'en': 'Life Insurance',
      'de': 'Lebensversicherung',
      'nl': 'Levensverzekering',
      'th': 'ประกันชีวิต',
    },
    'b7sb93ka': {
      'en': 'Get Your Discounted Quote',
      'de': 'Fordern  Sie Ihr vergünstigtes Angebot an.',
      'nl': 'Ontvang uw offerte met korting',
      'th': 'รับใบเสนอราคาพิเศษของคุณ',
    },
    'ar00ah38': {
      'en': 'Life Insurance',
      'de': 'Lebensversicherung',
      'nl': 'Levensverzekering',
      'th': 'ประกันชีวิต',
    },
    't88bnx1h': {
      'en': 'First Name',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    'ng8x5q7u': {
      'en': 'Last Name',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    'lp5cpowl': {
      'en': 'Email',
      'de': 'E-Mail',
      'nl': 'E-mail',
      'th': 'อีเมล',
    },
    'm32hvzwn': {
      'en': 'Phone Number',
      'de': 'Telefonnummer',
      'nl': 'Telefoonnummer',
      'th': 'เบอร์โทรศัพท์',
    },
    'xrjcdsdl': {
      'en': 'Enter in USD,  how much Life Insurance you need',
      'de': 'Versicherungssumme in USD',
      'nl': 'Voer het gewenste bedrag aan levensverzekering in (in USD)',
      'th': 'ระบุจำนวนเงินเอาประกันชีวิตที่คุณต้องการ (เป็นดอลลาร์สหรัฐ)',
    },
    'c76oknan': {
      'en': 'Get Your Quote',
      'de': 'Angebot anfordern',
      'nl': 'Vraag uw offerte aan',
      'th': 'รับใบเสนอราคา',
    },
    'esn0pfo0': {
      'en': 'FirstName is required',
      'de': 'Vorname ist erforderlich',
      'nl': 'Voornaam is verplicht',
      'th': 'จำเป็นต้องกรอกชื่อจริง',
    },
    '4ikpy161': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'xevhemwn': {
      'en': 'LastName is required',
      'de': 'Nachname ist erforderlich',
      'nl': 'Achternaam is verplicht',
      'th': 'จำเป็นต้องกรอกนามสกุล',
    },
    'q15kxfoy': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '4o59w4yr': {
      'en': 'PrimaryEmail is required',
      'de': 'Primäre E-Mail ist erforderlich',
      'nl': 'Primair e-mailadres is verplicht',
      'th': 'กรอกอีเมลหลัก',
    },
    'aj4xj6f5': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'rf53c7by': {
      'en': 'Phone Number is required',
      'de': 'Telefonnummer ist erforderlich',
      'nl': 'Telefoonnummer is vereist',
      'th': 'กรอกเบอร์โทรศัพท์',
    },
    'w380k47t': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'k6kvnzid': {
      'en': 'Enter in USD,  how much Life Insurance you need is required',
      'de': 'Versicherungssumme in USD',
      'nl':
          'Voer het gewenste bedrag aan levensverzekering in (in USD) – dit is verplicht',
      'th':
          'จำเป็นต้องระบุจำนวนเงินเอาประกันชีวิตที่ต้องการ (เป็นดอลลาร์สหรัฐ)',
    },
    'a7aurlx5': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '38cjhmuy': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // EmployeeBenefitsForm
  {
    'jq6zv2se': {
      'en': 'Employee Benefits',
      'de': 'Mitarbeitervorteile ',
      'nl': 'Collectieve Zorgverzekering',
      'th': 'สวัสดิการพนักงาน',
    },
    'esqtjl2v': {
      'en': 'Get Your Discounted Quote',
      'de': 'Fordern  Sie Ihr vergünstigtes Angebot an.',
      'nl': 'Ontvang uw offerte met korting',
      'th': 'รับใบเสนอราคาพิเศษของคุณ',
    },
    'uait1kaj': {
      'en': 'Employee Benefits',
      'de': 'Mitarbeitervorteile ',
      'nl': 'Collectieve Zorgverzekering',
      'th': 'สวัสดิการพนักงาน',
    },
    'v40a5378': {
      'en': 'Company Name',
      'de': 'Firmenname',
      'nl': 'Bedrijfsnaam',
      'th': 'ชื่อบริษัท',
    },
    'xpeywzps': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    '948mi716': {
      'en': 'Number of Spouses / Partners',
      'de': 'Anzahl der Ehepartner / Partner',
      'nl': 'Aantal echtgenoten / partners',
      'th': 'จำนวนคู่สมรส / คู่ชีวิต',
    },
    'em4oh742': {
      'en': 'Search...',
      'de': 'Suche ...',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'jcg8ccw6': {
      'en': '0',
      'de': '0',
      'nl': '0',
      'th': '0',
    },
    'uilkqkjx': {
      'en': '1',
      'de': '1',
      'nl': '1',
      'th': '1',
    },
    '97lhboh7': {
      'en': '2-5',
      'de': '2-5',
      'nl': '2-5',
      'th': '2-5',
    },
    'tjgw5slv': {
      'en': '6-10',
      'de': '6-10',
      'nl': '6-10',
      'th': '6-10',
    },
    'e53n0090': {
      'en': '11-20',
      'de': '11-20',
      'nl': '11-20',
      'th': '11-20',
    },
    'gj25nr58': {
      'en': '20+',
      'de': '20+',
      'nl': '20+',
      'th': '20+',
    },
    '15d0d7y1': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    'aazw1rzj': {
      'en': 'Number of Children',
      'de': 'Anzahl der Kinder',
      'nl': 'Aantal kinderen',
      'th': 'จำนวนบุตร',
    },
    'uq0dbxl2': {
      'en': 'Search...',
      'de': 'Suche ...',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'al8ri0k2': {
      'en': '0',
      'de': '0',
      'nl': '0',
      'th': '0',
    },
    'qwl1zqga': {
      'en': '1',
      'de': '1',
      'nl': '1',
      'th': '1',
    },
    'vrdam2vv': {
      'en': '2-5',
      'de': '2-5',
      'nl': '2-5',
      'th': '2-5',
    },
    'lcktqpe6': {
      'en': '6-10',
      'de': '6-10',
      'nl': '6-10',
      'th': '6-10',
    },
    'xsbfuavf': {
      'en': '11-20',
      'de': '11-20',
      'nl': '11-20',
      'th': '11-20',
    },
    '51dxoa41': {
      'en': '20+',
      'de': '20+',
      'nl': '20+',
      'th': '20+',
    },
    '27ee8u3l': {
      'en': 'TextField',
      'de': 'TextField',
      'nl': 'TextField',
      'th': 'TextField',
    },
    've2wtem4': {
      'en': 'Number of Employees',
      'de': 'Anzahl der Mitarbeiter',
      'nl': 'Aantal werknemers',
      'th': 'จำนวนพนักงาน',
    },
    'vxs0ykj2': {
      'en': 'Search...',
      'de': 'Suche ...',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'frd3y5gu': {
      'en': '1',
      'de': '1',
      'nl': '1',
      'th': '1',
    },
    'gshyb7sx': {
      'en': '2-5',
      'de': '2-5',
      'nl': '2-5',
      'th': '2-5',
    },
    'q7wo2d1z': {
      'en': '6-10',
      'de': '6-10',
      'nl': '6-10',
      'th': '6-10',
    },
    '9s94tqkk': {
      'en': '11-20',
      'de': '11-20',
      'nl': '11-20',
      'th': '11-20',
    },
    'a0cuu2g3': {
      'en': '21-50',
      'de': '21-50',
      'nl': '21-50',
      'th': '21-50',
    },
    'ypxsu5j4': {
      'en': '51-100',
      'de': '51-100',
      'nl': '51-100',
      'th': '51-100',
    },
    'cvaawkz9': {
      'en': '101-250',
      'de': '101-250',
      'nl': '101-250',
      'th': '101-250',
    },
    'mozl3m6s': {
      'en': '251-500',
      'de': '251-500',
      'nl': '251-500',
      'th': '251-500',
    },
    'vfutz2wc': {
      'en': '500+',
      'de': '500+',
      'nl': '500+',
      'th': '500+',
    },
    '1rfmolhf': {
      'en': 'Company Name is required',
      'de': 'Der Firmenname ist erforderlich',
      'nl': 'Bedrijfsnaam is vereist',
      'th': 'กรอกชื่อบริษัท',
    },
    'ypf8mgyp': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'u7l59wr9': {
      'en': 'Please Select Number of Spouses',
      'de': 'Bitte wählen Sie die Anzahl der Ehepartner aus.',
      'nl': 'Selecteer het aantal echtgenoten',
      'th': 'กรุณาเลือกจำนวนคู่สมรส',
    },
    'i0yyik2f': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'nr080zmb': {
      'en': 'Please Select Number of Children',
      'de': 'Bitte wählen Sie die Anzahl der Kinder aus.',
      'nl': 'Selecteer het aantal kinderen',
      'th': 'กรุณาเลือกจำนวนบุตร',
    },
    '8pwzcyro': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'g8mm962q': {
      'en': 'Please Select Number of Employees',
      'de': 'Bitte wählen Sie die Anzahl der Mitarbeiter aus.',
      'nl': 'Selecteer het aantal werknemers',
      'th': 'กรุณาเลือกจำนวนพนักงาน',
    },
    's732f428': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'di7fonqg': {
      'en': 'Get Your Quote',
      'de': 'Angebot anfordern',
      'nl': 'Vraag uw offerte aan',
      'th': 'รับใบเสนอราคา',
    },
    'kdnrsrua': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // HealthInsuranceForm
  {
    '7r3ueafc': {
      'en': 'Health Insurance',
      'de': 'Krankenversicherung',
      'nl': 'Ziektekostenverzekering',
      'th': 'ประกันสุขภาพ',
    },
    'ysklulpb': {
      'en': 'Get Your Discounted Quote',
      'de': 'Fordern  Sie Ihr vergünstigtes Angebot an.',
      'nl': 'Ontvang uw offerte met korting',
      'th': 'รับใบเสนอราคาพิเศษของคุณ',
    },
    'grjib9rv': {
      'en': 'Health Insurance',
      'de': 'Krankenversicherung',
      'nl': 'Ziektekostenverzekering',
      'th': 'ประกันสุขภาพ',
    },
    'n3fxh02j': {
      'en': 'First Name',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    '2kuutygl': {
      'en': 'Last Name',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    'g6b5vd97': {
      'en': 'Email',
      'de': 'E-Mail',
      'nl': 'E-mail',
      'th': 'อีเมล',
    },
    '1c60o5a2': {
      'en': 'Phone Number',
      'de': 'Telefonnummer',
      'nl': 'Telefoonnummer',
      'th': 'เบอร์โทรศัพท์',
    },
    'y277ur3u': {
      'en': 'Spouse / Partner',
      'de': 'Ehepartner / Partner',
      'nl': '',
      'th': 'คู่สมรส / คู่ชีวิต',
    },
    '2d2skm31': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    'b9lo0lag': {
      'en': 'Spouse / Partner Date of Birth',
      'de': 'Geburtsdatum des Ehepartners / Partners',
      'nl': '',
      'th': 'วันเดือนปีเกิดของคู่สมรส / คู่ชีวิต',
    },
    'jkyfx83p': {
      'en': 'Spouse / Partner Nationality',
      'de': 'Staatsangehörigkeit des Ehepartners / Partners',
      'nl': '',
      'th': 'สัญชาติของคู่สมรส / คู่ชีวิต',
    },
    '14r86j2r': {
      'en': 'Search...',
      'de': 'Suche ...',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'jnq5ogtn': {
      'en': 'How Many Children?',
      'de': 'Wie viele Kinder?',
      'nl': '',
      'th': 'จำนวนบุตร',
    },
    'k3r15y4q': {
      'en': 'Get Your Quote',
      'de': 'Angebot anfordern',
      'nl': 'Vraag uw offerte aan',
      'th': 'รับใบเสนอราคา',
    },
    '08xy702n': {
      'en': 'FirstName is required',
      'de': 'Vorname ist erforderlich',
      'nl': 'Voornaam is verplicht',
      'th': 'จำเป็นต้องกรอกชื่อจริง',
    },
    'htrh9wmb': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'klgxrufl': {
      'en': 'LastName is required',
      'de': 'Nachname ist erforderlich',
      'nl': 'Achternaam is verplicht',
      'th': 'จำเป็นต้องกรอกนามสกุล',
    },
    'wp0c1kf6': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '37841ywg': {
      'en': 'PrimaryEmail is required',
      'de': 'Primäre E-Mail ist erforderlich',
      'nl': 'Primair e-mailadres is verplicht',
      'th': 'กรอกอีเมลหลัก',
    },
    '8jfhnujc': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'hrx72sbt': {
      'en': 'Phone Number is required',
      'de': 'Telefonnummer ist erforderlich',
      'nl': 'Telefoonnummer is vereist',
      'th': 'กรอกเบอร์โทรศัพท์',
    },
    'x7l4z35k': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '7tlr3lb5': {
      'en': 'TextField is required',
      'de': '',
      'nl': '',
      'th': '',
    },
    '8euun9k5': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'f3bvtqy6': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // AboutUs
  {
    'ev8scxnq': {
      'en': 'About us',
      'de': 'Über uns',
      'nl': 'Over ons',
      'th': 'เกี่ยวกับเรา',
    },
    'rxniy22z': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // TermsAndConditions
  {
    'ho7s816g': {
      'en': 'Terms and Conditions of Use – MyAA Mobile Application\n',
      'de': 'Allgemeine Geschäftsbedingungen',
      'nl': 'Algemene voorwaarden',
      'th': 'ข้อกำหนดและเงื่อนไข',
    },
    'wsilupk9': {
      'en':
          'Last updated: August 2025\n\n1. Introduction\nThese Terms and Conditions (\"Terms\") govern your use of the MyAA mobile application (the \"App\"). The App is provided and operated by an independent third-party technology vendor (the “App Provider”). \nAA Insurance Brokers Co., Ltd. (“AA Thailand”) and AA World Limited (“AA World”) (collectively, “we”, “us”, or “our”) do not own or operate the App and are not responsible for its technical delivery or third-party content.\nBy downloading, installing, or using the App, you agree to be bound by these Terms. If you do not agree, do not use the App.\n________________________________________\n2. Purpose of the App\nThe App is designed to enhance user access to information about insurance policies arranged through AA Thailand or AA World, including policy documents, renewal reminders, contact features, and customer support.\nThe App may also include third-party content such as articles, offers, advertisements, and promotions that are not controlled, endorsed, or curated by AA Thailand or AA World.\n________________________________________\n3. Third-Party Platform and Responsibility\nYou acknowledge and agree that:\n•\tThe App is provided by a third-party App Provider, not by AA Thailand or AA World.\n•\tAny technical support, performance, or functionality issues are the responsibility of the App Provider.\n•\tAA Thailand and AA World do not endorse or accept responsibility for any third-party advertisements, articles, offers, or products that may appear in the App.\n•\tYour use of the App is at your own risk and subject to the App Provider’s policies.\n________________________________________\n4. Eligibility and Access\nYou may use the App if you:\n•\tAre at least 18 years old (or the age of legal majority in your jurisdiction),\n•\tHave an active policy or client profile with AA Thailand or AA World, and\n•\tAre legally able to enter into a binding agreement.\n________________________________________\n5. Account and Security\nSome functions of the App may require you to log in. You are responsible for:\n•\tMaintaining the confidentiality of your login details,\n•\tEnsuring that your device is secure, and\n•\tInforming us or the App Provider immediately of any suspected unauthorised access.\n________________________________________\n6. Use of the App\nYou agree not to:\n•\tUse the App for unlawful, fraudulent, or abusive purposes,\n•\tInterfere with the operation of the App or other users\' experience,\n•\tAttempt to reverse engineer, decompile, or modify the App, or\n•\tUpload harmful or unauthorised material.\n________________________________________\n7. Data Protection and Privacy\nAA Thailand and AA World may process your personal data in accordance with their own privacy policies when handling your insurance-related information.\nHowever, you acknowledge and agree that:\n•\tThe App itself may process additional data (e.g. device data, usage analytics, interactions with third-party content),\n•\tSuch processing is conducted by the App Provider, and\n•\tAA Thailand and AA World do not control or assume responsibility for how the App Provider handles data outside of the insurance service relationship.\nPlease refer to the Privacy Policy for more information.\n________________________________________\n8. Third-Party Content and Links\nThe App may display or link to third-party content including:\n•\tArticles, news, or editorial pieces,\n•\tProduct promotions or shopping offers,\n•\tInsurance-related or unrelated advertisements.\nAA Thailand and AA World do not review, endorse, or accept responsibility for this content, and users should exercise caution before interacting with or acting upon it. Any dealings you have with third parties via the App are strictly between you and the relevant third party.\n________________________________________\n9. Intellectual Property\nAll intellectual property rights related to:\n•\tThe App technology, design, and user interface belong to the App Provider or their licensors.\n•\tAA Thailand and AA World retain ownership only of the insurance-related content or trademarks that directly relate to their services, if present within the App.\n________________________________________\n10. Availability and Functionality\nThe App is provided \"as is\" and \"as available\". Neither the App Provider, nor AA Thailand or AA World, guarantees:\n•\tUninterrupted access,\n•\tThat the App will be error-free or compatible with all devices, or\n•\tThat it will meet all user expectations at all times.\n________________________________________\n11. Liability Disclaimer\nTo the fullest extent permitted by law:\n•\tAA Thailand and AA World accept no liability for any loss, damage, or inconvenience arising from use of the App,\n•\tAA Thailand and AA World are not responsible for any third-party services, content, or products accessed through the App, and\n•\tAny disputes or claims related to app usage, malfunction, or third-party content must be directed to the App Provider.\n________________________________________\n12. Amendments\nThese Terms may be updated from time to time. Continued use of the App after changes are made constitutes acceptance of the revised Terms.\n________________________________________\n13. Termination\nWe or the App Provider may suspend or revoke your access to the App if you breach these Terms or if required by law or regulation.\n________________________________________\n14. Governing Law\nThese Terms are governed by the laws of the United Kingdom. Any disputes relating to the use of the App or these Terms shall be subject to the jurisdiction of the UK.',
      'de':
          'Zuletzt aktualisiert: August 2025\n\n1. Einführung\n\nDiese Allgemeinen Geschäftsbedingungen regeln Ihre Nutzung der mobilen Anwendung MyAA (die „App“). Die App wird von einem unabhängigen Drittanbieter bereitgestellt und betrieben.\nAA Insurance Brokers Co., Ltd. („AA Thailand“) und AA World Limited („AA World“) besitzen oder betreiben die App nicht und sind weder für die technische Bereitstellung noch für Drittinhalte verantwortlich.\nDurch das Herunterladen, Installieren oder Nutzen der App erklären Sie sich mit diesen Bedingungen einverstanden. Sollten Sie den Geschäftsbedingungen nicht zustimmen, ist die Nutzung der App ausgeschlossen.\n\n2. Zweck der App\n\nDie App dient dazu, den Zugriff der Nutzer auf Informationen zu Versicherungsverträgen, die über AA Thailand oder AA World vermittelt werden, zu verbessern. Dazu gehören unter anderem:\n\nVersicherungspolicen,\n\nVerlängerungserinnerungen,\n\nKontaktfunktionen und\n\nKundenservice.\n\nDie App kann außerdem Drittinhalte wie Artikel, Angebote, Werbung und Promotionen enthalten, die nicht von AA Thailand oder AA World kontrolliert, genehmigt oder kuratiert werden.\n\n3. Drittanbieter-Plattform und Verantwortung\n\nSie nehmen zur Kenntnis und erklären sich damit einverstanden, dass:\n\ndie App von einem Drittanbieter und nicht von AA Thailand oder AA World bereitgestellt wird,\n\nsämtliche Fragen im Zusammenhang mit technischem Support, Leistung oder Funktionalität in die Verantwortung des App-Anbieters fallen,\n\nAA Thailand und AA World keine Haftung für Drittanbieter-Inhalte wie Werbung, Artikel, Angebote oder Produkte übernehmen, die innerhalb der App dargestellt werden können, und\n\ndie Nutzung der App auf eigenes Risiko erfolgt und den Nutzungsbedingungen des App-Anbieters unterliegt.\n\n4. Berechtigung und Zugang\n\nSie dürfen die App nutzen, wenn Sie:\n\nmindestens 18 Jahre alt sind (oder das gesetzliche Mindestalter in Ihrem Land erreicht haben),\n\nüber eine aktive Police oder ein Kundenprofil bei AA Thailand oder AA World verfügen und\n\nrechtlich in der Lage sind, einen verbindlichen Vertrag abzuschließen.\n\n5. Konto und Sicherheit\n\nEinige Funktionen der App setzen eine Anmeldung voraus. Sie tragen die Verantwortung für:\n\ndie Wahrung der Vertraulichkeit Ihrer Zugangsdaten,\n\ndie Sicherstellung der Integrität und Sicherheit Ihres Endgeräts sowie\n\ndie unverzügliche Information an uns oder den App-Anbieter im Falle eines vermuteten oder tatsächlichen unbefugten Zugriffs.\n\n6. Nutzung der App\n\nSie verpflichten sich, die App insbesondere nicht zu nutzen, um:\n\nrechtswidrige, betrügerische oder missbräuchliche Handlungen vorzunehmen,\n\nden Betrieb der App oder die Nutzung durch andere zu beeinträchtigen oder zu stören,\n\ndie App ganz oder teilweise zurückzuentwickeln, zu dekompilieren, zu modifizieren oder in sonstiger Weise unbefugt zu verändern, oder\n\nschädliche, rechtswidrige oder unautorisierte Inhalte oder Daten hochzuladen, zu übertragen oder bereitzustellen.\n\n7. Datenschutz und Privatsphäre\n\nAA Thailand und AA World können Ihre personenbezogenen Daten im Rahmen ihrer jeweiligen Datenschutzrichtlinien verarbeiten, soweit dies zur Abwicklung Ihrer Versicherungsangelegenheiten erforderlich ist.\n\nSie nehmen jedoch zur Kenntnis und erklären sich damit einverstanden, dass:\n\ndie App eigenständig zusätzliche Daten verarbeiten kann (z. B. Gerätedaten, Nutzungsstatistiken, Interaktionen mit Drittinhalten),\n\ndiese Verarbeitung durch den App-Anbieter erfolgt, und\n\nAA Thailand und AA World weder Kontrolle über noch Verantwortung für die Verarbeitung solcher Daten außerhalb der Versicherungsdienstleistung übernehmen.\n\nBitte beachten Sie hierzu die jeweils geltende Datenschutzrichtlinie.\n\n8. Drittinhalte und Links\n\nDie App kann Inhalte Dritter darstellen oder auf solche verweisen, insbesondere:\n\nArtikel, Nachrichten oder redaktionelle Beiträge,\n\nProduktaktionen oder Shopping-Angebote,\n\nversicherungsbezogene wie auch nicht versicherungsbezogene Werbung.\n\nAA Thailand und AA World prüfen, genehmigen oder übernehmen keine Verantwortung für diese Inhalte. Nutzer sollten mit der erforderlichen Sorgfalt vorgehen, bevor sie mit solchen Inhalten interagieren oder auf deren Grundlage Entscheidungen treffen. Etwaige Vertragsbeziehungen, die Sie mit Dritten über die App eingehen, bestehen ausschließlich zwischen Ihnen und dem jeweiligen Dritten.\n\n9. Geistiges Eigentum\n\nAlle Rechte am geistigen Eigentum in Bezug auf:\n\ndie App-Technologie, das Design und die Benutzeroberfläche stehen dem App-Anbieter oder dessen Lizenzgebern zu,\n\nAA Thailand und AA World behalten sich lediglich Rechte an denjenigen Inhalten oder Marken vor, die unmittelbar ihre Dienstleistungen betreffen und innerhalb der App dargestellt werden.\n\n10. Verfügbarkeit und Funktionalität\n\nDie App wird „wie besehen“ und „wie verfügbar“ bereitgestellt. Weder der App-Anbieter noch AA Thailand oder AA World gewährleisten, dass:\n\nder Zugriff jederzeit ununterbrochen möglich ist,\n\ndie App fehlerfrei funktioniert oder mit sämtlichen Endgeräten kompatibel ist, oder\n\nsämtliche Erwartungen der Nutzer in jedem Fall erfüllt werden.\n\n11. Haftungsausschluss\n\nIm gesetzlich zulässigen Umfang gilt Folgendes:\n\nAA Thailand und AA World haften nicht für Verluste, Schäden oder Unannehmlichkeiten, die sich aus der Nutzung der App ergeben,\n\nAA Thailand und AA World übernehmen keine Verantwortung für über die App zugängliche Dienste, Inhalte oder Produkte Dritter, und\n\nsämtliche Streitigkeiten oder Ansprüche im Zusammenhang mit der Nutzung der App, technischen Fehlfunktionen oder Drittinhalten ausschließlich gegenüber dem App-Anbieter geltend zu machen sind.\n\n12. Änderungen\n\nDiese Bedingungen können von Zeit zu Zeit angepasst werden. Eine fortgesetzte Nutzung der App nach Inkrafttreten solcher Änderungen gilt als Zustimmung zu den jeweils aktualisierten Bedingungen.\n\n13. Kündigung\n\nWir oder der App-Anbieter sind berechtigt, Ihren Zugang zur App auszusetzen oder zu widerrufen, sofern Sie gegen diese Bedingungen verstoßen oder eine solche Maßnahme aus rechtlichen oder regulatorischen Gründen erforderlich ist.\n\n14. Anwendbares Recht\n\nDiese Bedingungen unterliegen dem Recht des Vereinigten Königreichs. Sämtliche Streitigkeiten im Zusammenhang mit der Nutzung der App oder diesen Bedingungen fallen in die ausschließliche Zuständigkeit der Gerichte des Vereinigten Königreichs.',
      'nl':
          'Last updated: August 2025\n\n1. Introduction\nThese Terms and Conditions (\"Terms\") govern your use of the MyAA mobile application (the \"App\"). The App is provided and operated by an independent third-party technology vendor (the “App Provider”). \nAA Insurance Brokers Co., Ltd. (“AA Thailand”) and AA World Limited (“AA World”) (collectively, “we”, “us”, or “our”) do not own or operate the App and are not responsible for its technical delivery or third-party content.\nBy downloading, installing, or using the App, you agree to be bound by these Terms. If you do not agree, do not use the App.\n________________________________________\n2. Purpose of the App\nThe App is designed to enhance user access to information about insurance policies arranged through AA Thailand or AA World, including policy documents, renewal reminders, contact features, and customer support.\nThe App may also include third-party content such as articles, offers, advertisements, and promotions that are not controlled, endorsed, or curated by AA Thailand or AA World.\n________________________________________\n3. Third-Party Platform and Responsibility\nYou acknowledge and agree that:\n•\tThe App is provided by a third-party App Provider, not by AA Thailand or AA World.\n•\tAny technical support, performance, or functionality issues are the responsibility of the App Provider.\n•\tAA Thailand and AA World do not endorse or accept responsibility for any third-party advertisements, articles, offers, or products that may appear in the App.\n•\tYour use of the App is at your own risk and subject to the App Provider’s policies.\n________________________________________\n4. Eligibility and Access\nYou may use the App if you:\n•\tAre at least 18 years old (or the age of legal majority in your jurisdiction),\n•\tHave an active policy or client profile with AA Thailand or AA World, and\n•\tAre legally able to enter into a binding agreement.\n________________________________________\n5. Account and Security\nSome functions of the App may require you to log in. You are responsible for:\n•\tMaintaining the confidentiality of your login details,\n•\tEnsuring that your device is secure, and\n•\tInforming us or the App Provider immediately of any suspected unauthorised access.\n________________________________________\n6. Use of the App\nYou agree not to:\n•\tUse the App for unlawful, fraudulent, or abusive purposes,\n•\tInterfere with the operation of the App or other users\' experience,\n•\tAttempt to reverse engineer, decompile, or modify the App, or\n•\tUpload harmful or unauthorised material.\n________________________________________\n7. Data Protection and Privacy\nAA Thailand and AA World may process your personal data in accordance with their own privacy policies when handling your insurance-related information.\nHowever, you acknowledge and agree that:\n•\tThe App itself may process additional data (e.g. device data, usage analytics, interactions with third-party content),\n•\tSuch processing is conducted by the App Provider, and\n•\tAA Thailand and AA World do not control or assume responsibility for how the App Provider handles data outside of the insurance service relationship.\nPlease refer to the Privacy Policy for more information.\n________________________________________\n8. Third-Party Content and Links\nThe App may display or link to third-party content including:\n•\tArticles, news, or editorial pieces,\n•\tProduct promotions or shopping offers,\n•\tInsurance-related or unrelated advertisements.\nAA Thailand and AA World do not review, endorse, or accept responsibility for this content, and users should exercise caution before interacting with or acting upon it. Any dealings you have with third parties via the App are strictly between you and the relevant third party.\n________________________________________\n9. Intellectual Property\nAll intellectual property rights related to:\n•\tThe App technology, design, and user interface belong to the App Provider or their licensors.\n•\tAA Thailand and AA World retain ownership only of the insurance-related content or trademarks that directly relate to their services, if present within the App.\n________________________________________\n10. Availability and Functionality\nThe App is provided \"as is\" and \"as available\". Neither the App Provider, nor AA Thailand or AA World, guarantees:\n•\tUninterrupted access,\n•\tThat the App will be error-free or compatible with all devices, or\n•\tThat it will meet all user expectations at all times.\n________________________________________\n11. Liability Disclaimer\nTo the fullest extent permitted by law:\n•\tAA Thailand and AA World accept no liability for any loss, damage, or inconvenience arising from use of the App,\n•\tAA Thailand and AA World are not responsible for any third-party services, content, or products accessed through the App, and\n•\tAny disputes or claims related to app usage, malfunction, or third-party content must be directed to the App Provider.\n________________________________________\n12. Amendments\nThese Terms may be updated from time to time. Continued use of the App after changes are made constitutes acceptance of the revised Terms.\n________________________________________\n13. Termination\nWe or the App Provider may suspend or revoke your access to the App if you breach these Terms or if required by law or regulation.\n________________________________________\n14. Governing Law\nThese Terms are governed by the laws of the United Kingdom. Any disputes relating to the use of the App or these Terms shall be subject to the jurisdiction of the UK.',
      'th':
          'Last updated: August 2025\n\n1. Introduction\nThese Terms and Conditions (\"Terms\") govern your use of the MyAA mobile application (the \"App\"). The App is provided and operated by an independent third-party technology vendor (the “App Provider”). \nAA Insurance Brokers Co., Ltd. (“AA Thailand”) and AA World Limited (“AA World”) (collectively, “we”, “us”, or “our”) do not own or operate the App and are not responsible for its technical delivery or third-party content.\nBy downloading, installing, or using the App, you agree to be bound by these Terms. If you do not agree, do not use the App.\n________________________________________\n2. Purpose of the App\nThe App is designed to enhance user access to information about insurance policies arranged through AA Thailand or AA World, including policy documents, renewal reminders, contact features, and customer support.\nThe App may also include third-party content such as articles, offers, advertisements, and promotions that are not controlled, endorsed, or curated by AA Thailand or AA World.\n________________________________________\n3. Third-Party Platform and Responsibility\nYou acknowledge and agree that:\n•\tThe App is provided by a third-party App Provider, not by AA Thailand or AA World.\n•\tAny technical support, performance, or functionality issues are the responsibility of the App Provider.\n•\tAA Thailand and AA World do not endorse or accept responsibility for any third-party advertisements, articles, offers, or products that may appear in the App.\n•\tYour use of the App is at your own risk and subject to the App Provider’s policies.\n________________________________________\n4. Eligibility and Access\nYou may use the App if you:\n•\tAre at least 18 years old (or the age of legal majority in your jurisdiction),\n•\tHave an active policy or client profile with AA Thailand or AA World, and\n•\tAre legally able to enter into a binding agreement.\n________________________________________\n5. Account and Security\nSome functions of the App may require you to log in. You are responsible for:\n•\tMaintaining the confidentiality of your login details,\n•\tEnsuring that your device is secure, and\n•\tInforming us or the App Provider immediately of any suspected unauthorised access.\n________________________________________\n6. Use of the App\nYou agree not to:\n•\tUse the App for unlawful, fraudulent, or abusive purposes,\n•\tInterfere with the operation of the App or other users\' experience,\n•\tAttempt to reverse engineer, decompile, or modify the App, or\n•\tUpload harmful or unauthorised material.\n________________________________________\n7. Data Protection and Privacy\nAA Thailand and AA World may process your personal data in accordance with their own privacy policies when handling your insurance-related information.\nHowever, you acknowledge and agree that:\n•\tThe App itself may process additional data (e.g. device data, usage analytics, interactions with third-party content),\n•\tSuch processing is conducted by the App Provider, and\n•\tAA Thailand and AA World do not control or assume responsibility for how the App Provider handles data outside of the insurance service relationship.\nPlease refer to the Privacy Policy for more information.\n________________________________________\n8. Third-Party Content and Links\nThe App may display or link to third-party content including:\n•\tArticles, news, or editorial pieces,\n•\tProduct promotions or shopping offers,\n•\tInsurance-related or unrelated advertisements.\nAA Thailand and AA World do not review, endorse, or accept responsibility for this content, and users should exercise caution before interacting with or acting upon it. Any dealings you have with third parties via the App are strictly between you and the relevant third party.\n________________________________________\n9. Intellectual Property\nAll intellectual property rights related to:\n•\tThe App technology, design, and user interface belong to the App Provider or their licensors.\n•\tAA Thailand and AA World retain ownership only of the insurance-related content or trademarks that directly relate to their services, if present within the App.\n________________________________________\n10. Availability and Functionality\nThe App is provided \"as is\" and \"as available\". Neither the App Provider, nor AA Thailand or AA World, guarantees:\n•\tUninterrupted access,\n•\tThat the App will be error-free or compatible with all devices, or\n•\tThat it will meet all user expectations at all times.\n________________________________________\n11. Liability Disclaimer\nTo the fullest extent permitted by law:\n•\tAA Thailand and AA World accept no liability for any loss, damage, or inconvenience arising from use of the App,\n•\tAA Thailand and AA World are not responsible for any third-party services, content, or products accessed through the App, and\n•\tAny disputes or claims related to app usage, malfunction, or third-party content must be directed to the App Provider.\n________________________________________\n12. Amendments\nThese Terms may be updated from time to time. Continued use of the App after changes are made constitutes acceptance of the revised Terms.\n________________________________________\n13. Termination\nWe or the App Provider may suspend or revoke your access to the App if you breach these Terms or if required by law or regulation.\n________________________________________\n14. Governing Law\nThese Terms are governed by the laws of the United Kingdom. Any disputes relating to the use of the App or these Terms shall be subject to the jurisdiction of the UK.',
    },
    'bf8mv7gl': {
      'en': 'I have read and agree to the Terms \nand Conditions',
      'de':
          'Ich habe die Allgemeinen Geschäftsbedingungen gelesen und stimme ihnen zu.',
      'nl': 'Ik heb de algemene voorwaarden gelezen en ga ermee akkoord',
      'th': 'ข้าพเจ้าได้อ่านและยอมรับข้อกำหนดและเงื่อนไขแล้ว',
    },
    'wq79c2qv': {
      'en': 'Continue',
      'de': 'Weiter',
      'nl': 'Doorgaan',
      'th': 'ดำเนินการต่อ',
    },
    'oorbykcu': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // ForgotPassword
  {
    'jh5fjh42': {
      'en':
          'Please enter your registered email below to receive password reset instruction.',
      'de':
          'Bitte geben Sie unten Ihre registrierte E-Mail-Adresse ein, um Anweisungen zum Zurücksetzen des Passworts zu erhalten.',
      'nl':
          'Voer hieronder uw geregistreerde e-mailadres in om instructies voor het opnieuw instellen van uw wachtwoord te ontvangen.',
      'th':
          'กรุณากรอกอีเมลที่ลงทะเบียนไว้ด้านล่างเพื่อรับคำแนะนำในการรีเซ็ตรหัสผ่าน',
    },
    'q0ey8f8h': {
      'en': 'Email address',
      'de': 'E-Mail Adresse',
      'nl': 'E-mail adres',
      'th': 'อีเมล',
    },
    '84dxxz3e': {
      'en': 'Email address',
      'de': 'E-Mail Adresse',
      'nl': 'E-mail adres',
      'th': 'อีเมล',
    },
    'kry9tvdc': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    'a23yxzxe': {
      'en': 'Date of Birth',
      'de': 'Geburtsdatum',
      'nl': 'Geboortedatum',
      'th': 'วันเดือนปีเกิด',
    },
    'p0ir27sy': {
      'en': 'Continue',
      'de': 'Weiter',
      'nl': 'Doorgaan',
      'th': 'ดำเนินการต่',
    },
    '6gncyxx4': {
      'en': 'Enter valid email address',
      'de': 'Geben Sie eine gültige E-Mail-Adresse ein',
      'nl': 'Voer een geldig e-mailadres in',
      'th': 'กรอกอีเมลให้ถูกต้อง',
    },
    'yz1jhs74': {
      'en': 'Please enter valid email address',
      'de': 'Bitte geben Sie eine gültige E-Mail-Adresse ein.',
      'nl': 'Voer een geldig e-mailadres in alstublieft',
      'th': 'กรุณากรอกอีเมลที่ถูกต้อ',
    },
    'xnr33s0o': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'eubt5mmb': {
      'en': 'Please select date of birth',
      'de': 'Geburtsdatum',
      'nl': 'Geboortedatum',
      'th': '',
    },
    '9eig211c': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '35417pdn': {
      'en': 'Forgot Password',
      'de': 'Passwort vergessen',
      'nl': 'Wachtwoord vergeten',
      'th': 'ลืมรหัสผ่าน',
    },
    'qfr2ci0a': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // ResetPassword
  {
    'kdqdhrs9': {
      'en':
          'Please enter your new password must be diffrent from previous used password.',
      'de':
          'Bitte geben Sie Ihr neues Passwort ein. Es muss sich vom zuvor verwendeten Passwort unterscheiden.',
      'nl':
          'Voer een nieuw wachtwoord in dat anders is dan het eerder gebruikte wachtwoord.',
      'th': 'กรุณากรอกรหัสผ่านใหม่ ซึ่งต้องไม่ซ้ำกับรหัสผ่านเดิม',
    },
    'ool0vu6c': {
      'en': 'New password',
      'de': 'Neues Passwort',
      'nl': 'Nieuw wachtwoord',
      'th': 'รหัสผ่านใหม่',
    },
    'whpiahzg': {
      'en': 'New password',
      'de': 'Neues Passwort',
      'nl': 'Nieuw wachtwoord',
      'th': 'รหัสผ่านใหม่',
    },
    '2qzg3gas': {
      'en': 'Confirm password',
      'de': 'Passwort bestätigen',
      'nl': 'Bevestig wachtwoord',
      'th': 'ยืนยันรหัสผ่าน',
    },
    '4j1e4alv': {
      'en': 'Confirm password',
      'de': 'Passwort bestätigen',
      'nl': 'Bevestig wachtwoord',
      'th': 'ยืนยันรหัสผ่าน',
    },
    'yxisch1c': {
      'en': 'Passwords do not match.',
      'de': 'Passwörter stimmen nicht überein.',
      'nl': 'Wachtwoorden komen niet overeen',
      'th': 'รหัสผ่านไม่ตรงกัน',
    },
    'ksvafbxc': {
      'en': 'Reset ',
      'de': 'Zurücksetzen',
      'nl': 'Opnieuw instellen',
      'th': 'รีเซ็ต',
    },
    'gxl8qaoi': {
      'en': 'Please enter valid new password',
      'de': 'Bitte geben Sie ein gültiges neues Passwort ein.',
      'nl': 'Voer een geldig nieuw wachtwoord in',
      'th': 'กรุณากรอกรหัสผ่านใหม่ให้ถูกต้อง',
    },
    'hwyzzint': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'z430b4yb': {
      'en': 'Please enter valid confirm password',
      'de': 'Bitte geben Sie ein gültiges neues Passwort ein.',
      'nl': 'Voer een geldig bevestigingswachtwoord in',
      'th': 'กรุณากรอกยืนยันรหัสผ่านให้ถูกต้อง',
    },
    'br70r29w': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '0ecjc22i': {
      'en': 'Reset Password',
      'de': 'Passwort zurücksetzen',
      'nl': 'Wachtwoord opnieuw instellen',
      'th': 'รีเซ็ตรหัสผ่าน',
    },
    'iy6m1gx9': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // Notification
  {
    'tl83q8jp': {
      'en': 'Notifications',
      'de': 'Benachrichtigungen',
      'nl': 'Meldingen',
      'th': 'การแจ้งเตือน',
    },
    'njfkhl49': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // BlogDetails
  {
    'dhrqz3jb': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // HomeMainPage
  {
    '27ji5m36': {
      'en': 'Welcome To MyAA',
      'de': 'Willkommen bei MyAA',
      'nl': 'Welkom bij MyAA',
      'th': 'ยินดีต้อนรับสู่ MyAA',
    },
    '9anx5d88': {
      'en': 'Your Next Renewal is',
      'de': 'Ihre nächste Verlängerung',
      'nl': 'Uw volgende verlenging is',
      'th': 'การต่ออายุครั้งถัดไปของคุณคือ',
    },
    'rqp8s1ft': {
      'en': 'Renew',
      'de': 'Verlängern',
      'nl': 'Verlengen',
      'th': 'ต่ออายุ',
    },
    '91t2b5i4': {
      'en': 'Get a Quote',
      'de': 'Angebot anfordern',
      'nl': 'Vraag een offerte aan',
      'th': 'ขอใบเสนอราคา',
    },
    '5brzw02v': {
      'en': 'View Offers',
      'de': 'Angebote',
      'nl': 'Bekijk aanbiedingen',
      'th': 'ดูข้อเสนอ',
    },
    'cxov7r1i': {
      'en': 'View Your Policies',
      'de': 'Meine Versicherungen',
      'nl': 'Bekijk uw polissen',
      'th': 'กรมธรรม์ของคุณ',
    },
    '95ib5ubn': {
      'en': 'You might also be interested in',
      'de': 'Vielleicht interessieren Sie sich auch für',
      'nl': 'Mogelijk bent u ook geïnteresseerd in',
      'th': 'คุณอาจสนใจสิ่งเหล่านี้ด้วย',
    },
    'ckcjqmh7': {
      'en': 'Life Insurance',
      'de': 'Lebensversicherung',
      'nl': 'Levensverzekering',
      'th': 'ประกันชีวิต',
    },
    'sqwyuu18': {
      'en': 'Protect your family with \ncomprehensive life cover',
      'de': 'Umfassender Schutz \nfür die Familie',
      'nl': 'Bescherm uw gezin met \ncomplete levensverzekering',
      'th': 'ปกป้องครอบครัวของคุณด้วย',
    },
    'a4hx6los': {
      'en': 'Explore',
      'de': 'Versicherungsschutz erweitern',
      'nl': 'Ontdek',
      'th': 'เพิ่มเติม',
    },
    'd94ey1o6': {
      'en': 'Health  \nInsurance',
      'de': 'Gesundheit',
      'nl': 'Ziektekostenverzekering',
      'th': 'ประกันสุขภาพ',
    },
    '5j6td1tq': {
      'en': 'Travel\nInsurance',
      'de': 'Reise',
      'nl': 'Reisverzekering',
      'th': 'ประกันการเดินทาง',
    },
    'se6edx21': {
      'en': 'Employee\nBenefits',
      'de': 'Mitarbeitervorteile ',
      'nl': 'Collectieve Zorgverzekering',
      'th': 'สวัสดิการพนักงาน',
    },
    'df32eqge': {
      'en': 'Ask A Question',
      'de': 'Fragen Sie uns',
      'nl': 'Stel een vraag',
      'th': 'ส่งคำถาม',
    },
    'r24ixykt': {
      'en': 'Type your question here...',
      'de': 'Geben Sie hier Ihre Frage ein...',
      'nl': 'Typ hier uw vraag…',
      'th': 'พิมพ์คำถามของคุณที่นี่...',
    },
    'piqpxrfa': {
      'en': 'question field is required',
      'de': 'Das Feld ist erforderlich',
      'nl': 'Het vraagveld is verplicht',
      'th': 'กรอกคำถาม',
    },
    'olxvcjch': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '6ytkig4r': {
      'en': 'Articles',
      'de': 'Artikel',
      'nl': 'Artikelen',
      'th': 'บทความ',
    },
    '9kfh3j71': {
      'en': 'View all',
      'de': 'Alle ansehen',
      'nl': 'Bekijk alles',
      'th': 'ดูทั้งหมด',
    },
    'wg788dgq': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // EditProfileDetails
  {
    'ocffuz4c': {
      'en': 'First name',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    'kwcedd98': {
      'en': 'Enter your first name',
      'de': 'Vorname eingeben',
      'nl': 'Voer uw voornaam in',
      'th': 'กรอกชื่อจริงของคุณ',
    },
    'axwwq8l1': {
      'en': 'Middle name (Optional)',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    'gfliaqk1': {
      'en': 'Enter your middle name (Optional)',
      'de': 'Vorname eingeben',
      'nl': 'Voer uw voornaam in',
      'th': 'กรอกชื่อจริงของคุณ',
    },
    'lm4objrz': {
      'en': 'Last name',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    'o037stp3': {
      'en': 'Enter your last name',
      'de': 'Nachname eingeben',
      'nl': 'Voer uw ahternaam in',
      'th': 'กรอกนามสกุลของคุณ',
    },
    'skk0dwf9': {
      'en': 'Nickname',
      'de': 'Spitzname',
      'nl': 'Roepnaam',
      'th': 'ชื่อเล่น',
    },
    'ps9c3s51': {
      'en': 'Enter your nickname',
      'de': 'Spitzname  eingeben',
      'nl': 'Roepnaam ahternaam in',
      'th': 'กรอกชื่อเล่นของคุณ',
    },
    'd857odtc': {
      'en': 'Email address',
      'de': 'E-Mail Adresse',
      'nl': 'E-mail adres',
      'th': 'อีเมล',
    },
    'j4f7jzxe': {
      'en': 'Enter your email',
      'de': 'E-Mail Adresse eingeben',
      'nl': 'Voer uw E-mail adres in',
      'th': '',
    },
    'pttw18st': {
      'en': 'TextField',
      'de': '',
      'nl': '',
      'th': '',
    },
    'c1zs4ae3': {
      'en': 'Date of Birth',
      'de': 'Geburtsdatum',
      'nl': 'Geboortedatum',
      'th': 'วันเดือนปีเกิด',
    },
    '5v2bijx6': {
      'en': 'Save',
      'de': 'Speichern',
      'nl': 'Opslaan',
      'th': 'บันทึก',
    },
    'zi1tt22i': {
      'en': 'FirstName is required',
      'de': 'Vorname ist erforderlich',
      'nl': 'Voer uw voornaam in',
      'th': 'กรอกชื่อจริง',
    },
    'jy78cgtc': {
      'en': 'Please choose an option from the dropdown',
      'de': 'BittWählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'ufufdsyv': {
      'en': 'LastName is required',
      'de': 'Nachname ist erforderlich',
      'nl': 'Achternaam is verplicht',
      'th': 'กรอกนามสกุล',
    },
    'v3xq1l8v': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    's2grt34m': {
      'en': 'Nickname is required',
      'de': 'Spitzname ist erforderlich',
      'nl': 'Roepnaam is verplicht',
      'th': 'กรอกชื่อเล่น',
    },
    'zlswhwql': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'rkzeoi5o': {
      'en': 'Primary Email is required',
      'de': 'Primäre E-Mail ist erforderlich.',
      'nl': 'Primair e-mailadres is verplicht',
      'th': 'กรอกอีเมลหลัก',
    },
    'wo6f9ax3': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '7rfgdyww': {
      'en': 'TextField is required',
      'de': 'Geburtsdatum',
      'nl': 'Geboortedatum',
      'th': '',
    },
    '853u2y34': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'oj8pa6gp': {
      'en': 'Edit Profile',
      'de': 'Profil bearbeiten',
      'nl': 'Profiel bewerken',
      'th': 'แก้ไขโปรไฟล์',
    },
    'fv4z3iff': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // GetAQuote
  {
    'gj0myi8a': {
      'en': 'Get a Quote',
      'de': 'Angebot anfordern',
      'nl': 'Vraag een offerte aan',
      'th': 'ขอใบเสนอราคา',
    },
    'bjxqgu8o': {
      'en': 'Get Your Discounted Quote',
      'de': 'Fordern Sie Ihr vergünstigtes Angebot an',
      'nl': 'Ontvang uw offerte met korting',
      'th': 'รับใบเสนอราคาพิเศษของคุณ',
    },
    'blghtuhk': {
      'en': 'First Name',
      'de': 'Vorname',
      'nl': 'Voornaam',
      'th': 'ชื่อจริง',
    },
    'dw1jw4v4': {
      'en': 'Last Name',
      'de': 'Nachname',
      'nl': 'Achternaam',
      'th': 'นามสกุล',
    },
    '6waddp8w': {
      'en': 'Email',
      'de': 'E-Mail',
      'nl': 'E-mail',
      'th': 'อีเมล',
    },
    '5ifwxzmf': {
      'en': 'Phone Number',
      'de': 'Telefonnummer',
      'nl': 'Telefoonnummer',
      'th': 'เบอร์โทรศัพท์',
    },
    'owgz0y6x': {
      'en': 'Type of Insurance',
      'de': 'Versicherungsart',
      'nl': 'Type verzekering',
      'th': 'ประเภทของประกันภัย',
    },
    'jffa0sci': {
      'en': 'Search...',
      'de': 'Suche ...',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'zzt66nzr': {
      'en': 'Location',
      'de': 'Region',
      'nl': 'Locatie',
      'th': 'สถานที่',
    },
    'sktye13h': {
      'en': 'Search...',
      'de': 'Suche ..',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'k39f0hny': {
      'en': 'Message',
      'de': 'Nachricht',
      'nl': 'Bericht',
      'th': 'ข้อความ',
    },
    'e7v2yeuz': {
      'en': 'Get Your Quote',
      'de': 'Angebot anfordern',
      'nl': 'Ontvang uw offerte',
      'th': 'รับใบเสนอราคา',
    },
    'vaphd7ml': {
      'en': 'FirstName is required',
      'de': 'Vorname ist erforderlich',
      'nl': 'Voornaam is verplicht',
      'th': 'กรอกชื่อจริง',
    },
    'a27anbob': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '2jhlct1e': {
      'en': 'LastName is required',
      'de': 'Nachname ist erforderlich',
      'nl': 'Achternaam is verplicht',
      'th': 'กรอกนามสกุล',
    },
    '4f82p4qj': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'tr6oihx3': {
      'en': 'Email Address is required',
      'de': 'E-Mail Adresse ist erforderlich',
      'nl': 'E-mail adres is verplicht',
      'th': 'กรอกอีเมลหลัก',
    },
    'a4anf0py': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'fmog3pik': {
      'en': 'Phone Number is required',
      'de': 'Telefonnummer ist erforderlich',
      'nl': 'Telefoonnummer is verplicht',
      'th': 'กรอกเบอร์โทรศัพท์',
    },
    'i2abg5i8': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'cxjonkh6': {
      'en': 'Please Select Type of Insurance',
      'de': 'Bitte wählen Sie die Versicherungsart',
      'nl': 'Selecteer het type verzekering alstublieft',
      'th': 'เลือกประเภทของประกันภัย',
    },
    'byam9e3a': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    's8kou4lb': {
      'en': 'Please Select Location',
      'de': 'Bitte wählen Sie die Region.',
      'nl': 'Selecteer een locatie alstublieft',
      'th': 'เลือกสถานที่',
    },
    '65b0y00h': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    'kvtvds1c': {
      'en': 'Message is required',
      'de': 'Details erforderlich',
      'nl': 'Bericht is verplicht',
      'th': 'กรอกข้อความ',
    },
    'tzejrb7x': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
    '0qgy4fka': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // Offers
  {
    '3c7gzby9': {
      'en': 'Explore now',
      'de': 'Jetzt entdecken',
      'nl': 'Ontdek nu',
      'th': 'สำรวจเลยตอนนี้',
    },
    '3pljl265': {
      'en': 'Offers',
      'de': 'Angebote',
      'nl': 'Aanbiedingen',
      'th': 'ข้อเสนอ',
    },
    'gr3umd48': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // OfflineMode
  {
    'qvzuzs9k': {
      'en': 'You\'re Offline',
      'de': 'Sie sind offline',
      'nl': 'U bent offline',
      'th': 'คุณออฟไลน์',
    },
    '302oztft': {
      'en':
          'It looks like you\'re not connected to the internet. Some features may not be available until you reconnect.',
      'de':
          'Es scheint, dass Sie keine Internetverbindung haben. Einige Funktionen sind möglicherweise erst wieder verfügbar, wenn Sie erneut verbunden sind.',
      'nl':
          'Het lijkt erop dat u geen verbinding heeft met het internet. Sommige functies zijn mogelijk niet beschikbaar totdat u opnieuw verbinding maakt.',
      'th':
          'ดูเหมือนว่าคุณไม่ได้เชื่อมต่ออินเทอร์เน็ต ข้อมูลบางส่วนอาจไม่สามารถใช้งานได้จนกว่าจะเชื่อมต่อใหม่',
    },
    'nw6xuy6u': {
      'en': 'Try Again',
      'de': 'Erneut versuchen',
      'nl': 'Probeer opnieuw',
      'th': 'ลองอีกครั้ง',
    },
  },
  // RecoveryOTP
  {
    'ok954cql': {
      'en': 'Please enter the code sent to ',
      'de': 'Bitte geben Sie den Code ein, der an Sie gesendet wurde.',
      'nl': 'Voer de code in die is verzonden naar',
      'th': 'กรุณากรอกรหัสที่ส่งไปยัง',
    },
    'fy7d410g': {
      'en':
          'Enter your email for the verification process. we will send 4 digits code to your email.',
      'de':
          'Geben Sie Ihre E-Mail-Adresse für den Verifizierungsprozess ein. Wir senden Ihnen einen 4-stelligen Code per E-Mail.',
      'nl':
          'Voer uw e-mailadres in voor het verificatieproces. We sturen een 4-cijferige code naar uw e-mail.',
      'th':
          'กรุณากรอกอีเมลของคุณเพื่อดำเนินการยืนยัน เราจะส่งรหัส 4 หลักไปยังอีเมลของคุณ',
    },
    '15bqclfm': {
      'en': 'Next',
      'de': 'Weiter',
      'nl': 'Volgende',
      'th': 'ถัดไป',
    },
    'v6gxyfr5': {
      'en': 'Didn’t get code? ',
      'de': 'Code nicht erhalten? ',
      'nl': 'Code niet ontvangen?',
      'th': 'ไม่ได้รับรหัส?',
    },
    '0lw0v7em': {
      'en': 'Resend OTP',
      'de': 'OTP erneut anfordern',
      'nl': 'Verstuur OTP opnieuw',
      'th': 'ส่งรหัส OTP อีกครั้ง',
    },
    '3nk9wed4': {
      'en': 'OTP has sent to this email',
      'de': 'OTP wurde an diese E-Mail-Adresse gesendet',
      'nl': 'OTP is naar dit e-mailadres verzonden',
      'th': 'ส่งรหัส OTP ไปที่อีเมลนี้แล้ว',
    },
    'f94e1nyn': {
      'en': 'Resent OTP',
      'de': 'OTP erneut senden',
      'nl': 'OTP opnieuw verzenden',
      'th': 'ส่งรหัส OTP อีกครั้ง',
    },
    'xk308hd9': {
      'en': 'Enter valid OTP',
      'de': 'Bitte geben Sie einen gültigen OTP-Code ein.',
      'nl': 'Voer een geldige eenmalige code (OTP) in',
      'th': 'กรุณากรอกรหัส OTP ให้ถูกต้อง',
    },
    'mpbqr4zl': {
      'en': 'OTP Verification',
      'de': 'OTP-Verifizierung',
      'nl': 'OTP-verificatie',
      'th': 'การยืนยัน OTP',
    },
    'q42ezucx': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // Upload
  {
    'y091ts9p': {
      'en': 'Upload',
      'de': '',
      'nl': '',
      'th': '',
    },
    'v69gjba0': {
      'en': 'Page Title',
      'de': '',
      'nl': '',
      'th': '',
    },
    'i6biou7v': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
  },
  // FooterNavigation
  {
    'sguuhecv': {
      'en': 'Home',
      'de': 'Start',
      'nl': 'Start Pagina',
      'th': 'หน้าหลัก',
    },
    'co60ksfa': {
      'en': 'Policies',
      'de': 'Versicherungen',
      'nl': 'Polissen',
      'th': 'กรมธรรม์',
    },
    'mefgv2d6': {
      'en': 'Account',
      'de': 'Konto',
      'nl': 'Gebruikersaccount',
      'th': 'บัญชีผู้ใช้',
    },
  },
  // CustomDialog1
  {
    '0lm8x9h0': {
      'en': 'Ok',
      'de': 'OK',
      'nl': 'OK',
      'th': 'ตกลง',
    },
  },
  // OtpAppBar
  {
    'd6hdpirb': {
      'en': 'OTP verification',
      'de': 'OTP-Verifizierung',
      'nl': 'Verificatie met eenmalige (OTP)code',
      'th': 'การยืนยันรหัส OTP',
    },
  },
  // CustomDialog2
  {
    'uiysy26j': {
      'en': 'Ok',
      'de': 'Ok',
      'nl': 'OK',
      'th': 'ตกลง',
    },
  },
  // LogOut
  {
    'u1zpj0fi': {
      'en': 'Are you sure you want to log out?',
      'de': 'Möchten Sie sich wirklich abmelden?',
      'nl': 'Weet je zeker dat je wilt uitloggen?',
      'th': 'คุณแน่ใจหรือไม่ว่าต้องการออกจากระบบ?',
    },
    'pmemic32': {
      'en': 'Cancel',
      'de': 'Abbrechen',
      'nl': 'Annuleren',
      'th': 'ยกเลิก',
    },
    'vo3t4ojw': {
      'en': 'Log out',
      'de': 'Abmelden',
      'nl': 'Uitloggen',
      'th': 'ออกจากระบบ',
    },
  },
  // ChildrenDropDownComponent
  {
    't8dqpiom': {
      'en': 'Search...',
      'de': 'Suche ..',
      'nl': 'Zoeken…',
      'th': 'ค้นหา…',
    },
    'ng2r0vrq': {
      'en': '0',
      'de': '0',
      'nl': '0',
      'th': '0',
    },
    '1i7b5erw': {
      'en': '1',
      'de': '1',
      'nl': '1',
      'th': '1',
    },
    'atnlftc8': {
      'en': '2',
      'de': '2',
      'nl': '2',
      'th': '2',
    },
    '0l1bthcr': {
      'en': '3',
      'de': '3',
      'nl': '3',
      'th': '3',
    },
    'plaq19e3': {
      'en': '4',
      'de': '4',
      'nl': '4',
      'th': '4',
    },
    'f0eij5sj': {
      'en': '5',
      'de': '5',
      'nl': '5',
      'th': '5',
    },
    'mxk81lgy': {
      'en': '6',
      'de': '6',
      'nl': '6',
      'th': '6',
    },
    'kgwknuk3': {
      'en': '7',
      'de': '7',
      'nl': '7',
      'th': '7',
    },
    'z0ge5sha': {
      'en': '8',
      'de': '8',
      'nl': '8',
      'th': '8',
    },
    'uday1hxq': {
      'en': '9',
      'de': '9',
      'nl': '9',
      'th': '9',
    },
    'alm82yx9': {
      'en': '10',
      'de': '10',
      'nl': '10',
      'th': '10',
    },
    'kodqr2y4': {
      'en': '11',
      'de': '11',
      'nl': '11',
      'th': '11',
    },
    'c2gq53ws': {
      'en': '12',
      'de': '12',
      'nl': '12',
      'th': '12',
    },
    'cn0w4qhb': {
      'en': '13',
      'de': '13',
      'nl': '13',
      'th': '13',
    },
    'q6sm2hi9': {
      'en': '14',
      'de': '14',
      'nl': '14',
      'th': '14',
    },
    '3tmrc138': {
      'en': '15',
      'de': '15',
      'nl': '15',
      'th': '15',
    },
    'cmyhd11y': {
      'en': '16',
      'de': '16',
      'nl': '16',
      'th': '16',
    },
    '6n3y8tul': {
      'en': '17',
      'de': '17',
      'nl': '17',
      'th': '17',
    },
    'cbqsm93t': {
      'en': '18',
      'de': '18',
      'nl': '18',
      'th': '18',
    },
  },
  // ProviderComponent
  {
    '85qv875s': {
      'en': 'Claim Support',
      'de': 'Anspruch einreichen',
      'nl': 'Claimondersteuning',
      'th': 'ช่วยเหลือเรื่องสินไหม',
    },
    '3rx5crpm': {
      'en': 'Phone Number',
      'de': 'Telefonisch',
      'nl': 'Telefoonnummer',
      'th': 'เบอร์',
    },
    'gqdf1nly': {
      'en': 'Webpage',
      'de': 'Online',
      'nl': 'Webpagina ',
      'th': 'เว็บไซต์',
    },
    'r8uyp44a': {
      'en': 'Click Here',
      'de': 'Hier klicken',
      'nl': 'Klik hier',
      'th': 'คลิกที่นี่',
    },
  },
  // AskAQuestion
  {
    'q73zviwm': {
      'en': 'Type your question here...',
      'de': 'Geben Sie hier Ihre Frage ein...',
      'nl': 'Typ hier je vraag…',
      'th': 'พิมพ์คำถามของคุณที่นี่…',
    },
    'z5q69a9s': {
      'en': 'question field is required',
      'de': 'Eingabe erforderlich',
      'nl': 'Het vraagveld is verplicht.',
      'th': 'จำเป็นต้องกรอกคำถาม',
    },
    'em29upwt': {
      'en': 'Please choose an option from the dropdown',
      'de': 'Wählen Sie eine Option',
      'nl': 'Kies een optie uit de vervolgkeuzelijst, alstublieft',
      'th': 'โปรดเลือกหนึ่งตัวเลือกจากรายการ',
    },
  },
  // PromptAccountDeletion
  {
    'jp0rjob1': {
      'en': 'Are you sure you want to request for account deletion?',
      'de':
          'Sind Sie sicher, dass Sie die Löschung Ihres Kontos beantragen möchten?',
      'nl':
          'Weet je zeker dat je een verzoek tot verwijdering van je account wilt indienen?',
      'th': 'คุณแน่ใจหรือไม่ว่าต้องการขอลบบัญชีผู้ใช้?',
    },
    'uga9j22h': {
      'en': 'Cancel',
      'de': 'Abbrechen',
      'nl': 'Annuleren',
      'th': 'ยกเลิก',
    },
    'pu7mxkac': {
      'en': 'Confirm',
      'de': 'Bestätigen',
      'nl': 'Bevestigen',
      'th': 'ยืนยัน',
    },
  },
  // BottomSheetLanguageSelector
  {
    'ib1bkonf': {
      'en': 'Select Language',
      'de': 'Sprache auswählen',
      'nl': 'Selecteer taal',
      'th': 'เลือกภาษา',
    },
    '098lcimo': {
      'en': 'English',
      'de': 'Englisch',
      'nl': 'Engels',
      'th': 'ภาษาอังกฤษ',
    },
    'e47xbbte': {
      'en': 'Thai',
      'de': 'Thai',
      'nl': 'Thais',
      'th': 'ภาษาไทย',
    },
    '5ml6kyg3': {
      'en': 'German',
      'de': 'Deutsch',
      'nl': 'Duits',
      'th': 'ภาษาเยอรมัน',
    },
    'yzikwt7t': {
      'en': 'Dutch',
      'de': 'Niederländisch',
      'nl': 'Nederlands',
      'th': 'ชาวฮอลันดา',
    },
  },
  // CustomDialogOTPSuccess
  {
    '5tt0dz24': {
      'en': 'Ok',
      'de': 'OK',
      'nl': 'OK',
      'th': 'ตกลง',
    },
  },
  // Miscellaneous
  {
    'q2yifbpl': {
      'en': 'Please enable notifications.',
      'de': 'Bitte aktivieren Sie die Benachrichtigungen.',
      'nl': 'Zet meldingen aan, alsjeblieft',
      'th': 'เปิดการแจ้งเตือน',
    },
    'a0xc3oul': {
      'en': '',
      'de': 'Fehler: [Error}',
      'nl': 'Fout: [Error}',
      'th': 'ข้อผิดพลาด: [Error}',
    },
    '8y7gwf6f': {
      'en': '',
      'de': 'E-Mail zum Zurücksetzen des Passworts wurde gesendet.',
      'nl': 'E-mail voor wachtwoordherstel verzonden!',
      'th': 'อีเมลนี้ถูกใช้งานแล้วกับบัญชีอื่น',
    },
    'nfiojh66': {
      'en': '',
      'de': 'E-Mail ist erforderlich.',
      'nl': 'e-mail is verplicht!',
      'th': 'ระบุอีเมล',
    },
    'ttoy2n21': {
      'en': '',
      'de': 'Telefonnummer erforderlich und muss mit + beginnen.',
      'nl': 'Telefoonnummer is verplicht en moet beginnen met een +',
      'th': 'ระบุหมายเลขโทรศัพท์ โดยต้องขึ้นต้นด้วยเครื่องหมาย +',
    },
    'o5n0399z': {
      'en': '',
      'de': 'Passwörter stimmen nicht überein.',
      'nl': 'Wachtwoorden komen niet overeen.',
      'th': 'รหัสผ่านไม่ตรงกัน',
    },
    '9skk8p3u': {
      'en': '',
      'de': 'Geben Sie den SMS-Bestätigungscode ein!',
      'nl': 'Voer de sms-verificatiecode in!',
      'th': 'กรุณากรอกรหัสยืนยันจาก SMS',
    },
    'jjo9egx9': {
      'en': '',
      'de':
          'Anmeldung liegt zu lange zurück. Bitte melden Sie sich erneut an, bevor Sie Ihr Konto löschen.',
      'nl':
          'Het is te lang geleden sinds je laatste aanmelding. Log opnieuw in voordat je je account verwijdert.',
      'th':
          'คุณไม่ได้เข้าสู่ระบบเป็นเวลานาน กรุณาเข้าสู่ระบบอีกครั้งก่อนลบบัญชีของคุณ',
    },
    '9l6e6myk': {
      'en': '',
      'de':
          'Anmeldung liegt zu lange zurück. Bitte melden Sie sich erneut an, bevor Sie Ihre E-Mail-Adresse aktualisieren.',
      'nl':
          'Het is te lang geleden sinds je laatste aanmelding. Log opnieuw in voordat je je e-mailadres wijzigt.',
      'th':
          'คุณไม่ได้เข้าสู่ระบบเป็นเวลานาน กรุณาเข้าสู่ระบบอีกครั้งก่อนอัปเดตอีเมลของคุณ',
    },
    'z56ncii9': {
      'en': '',
      'de':
          'Bestätigungs-E-Mail zur Änderung der E-Mail-Adresse wurde gesendet!',
      'nl': 'Bevestigingsmail voor e-mailadreswijziging verzonden!',
      'th': '',
    },
    '8mffibdu': {
      'en': '',
      'de': 'Die E-Mail-Adresse ist bereits vorhanden.',
      'nl': 'E-mail voor wachtwoordherstel verzonden!',
      'th': '',
    },
    'vdqwqgua': {
      'en': '',
      'de':
          'Die angegebene Authentifizierung ist falsch, fehlerhaft oder abgelaufen.',
      'nl':
          'De opgegeven verificatiegegevens zijn onjuist, ongeldig of verlopen',
      'th': 'ข้อมูลยืนยันตัวตนไม่ถูกต้อง หรือหมดอายุ',
    },
    '8il7gng9': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'eklgmmo7': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'qqspn3y3': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'm2fbhl8a': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'vjr6jfov': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'kooofrs6': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'pzptenw8': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'x74tqqq8': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    '94ekzrad': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    's2kwj1nn': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'rj6g0avn': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'vqdof8af': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'k85wlfj1': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
    'dnjocbbm': {
      'en': '',
      'de': '',
      'nl': '',
      'th': '',
    },
  },
].reduce((a, b) => a..addAll(b));
