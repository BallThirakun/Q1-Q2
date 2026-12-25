# Quiz Q1 + Q2 · ส่วนปฏิบัติ · คำตอบ

ชื่อ-สกุล: พิชัยภูษิต ธีระกุล
รหัสนักศึกษา: 67110916
ค่าของฉัน (จาก lib/config.dart): minTitle = 3 · maxPages = 400

(หลักสุดท้าย 6 → 3 + 6 % 3 = 3 · หลักรองสุดท้าย 1 → 300 + 100 × (1 % 5) = 400)

ทุกข้อต้องอ้างโค้ดของตัวเองเป็น `ไฟล์:บรรทัด` และใช้ภาพจากแอปของตัวเอง
คำตอบที่ไม่ตรงกับโค้ดที่ส่ง ข้อนั้นได้ 0

## A1 · validation (Q1)
- วางโค้ด validateTitle ของฉัน (`lib/validators.dart:5-10`):
  ```dart
  String? validateTitle(String? v) {
    final title = v?.trim() ?? '';
    if (title.isEmpty) return 'กรุณากรอกชื่อหนังสือ';
    if (title.length < minTitle) return 'ชื่อต้องยาวอย่างน้อย $minTitle ตัวอักษร';
    return null;
  }
  ```
- input ที่ถูกปฏิเสธ (ยาว minTitle − 1 = 2 หลัง trim) คือ `" ab "` ข้อความ error ที่ขึ้น: `ชื่อต้องยาวอย่างน้อย 3 ตัวอักษร` (จาก `lib/validators.dart:8`) → screenshots/s2_error.png
- input ที่ผ่านพอดีขอบ (ยาว minTitle = 3 มีช่องว่างหน้า/หลัง) คือ `"  abc  "` → trim แล้วเหลือ `abc` ยาว 3 ไม่น้อยกว่า 3 จึงคืน `null` (ผ่าน)
- ทำไมช่องว่างหน้า/หลังไม่ทำให้ผลผิด: `lib/validators.dart:6` เรียก `trim()` ตัดช่องว่างหัวท้ายก่อนเช็คความยาว ช่องว่างจึงไม่ถูกนับ (ถ้าไม่ trim `" ab "` จะยาว 4 และผ่านทั้งที่ชื่อจริงมีแค่ 2 ตัว) และตอนบันทึกก็ trim อีกครั้งที่ `lib/screens/add_screen.dart:31` ชื่อที่เก็บใน Book จึงไม่มีช่องว่างติดมา

## A2 · setState (Q1)
- บรรทัดที่เรียก setState หลังกด "อ่านจบแล้ว" (ไฟล์:บรรทัด): `lib/screens/home_screen.dart:41` → `setState(() => b.finished = true);`
- ลองลบ setState ออกเฉพาะบรรทัดนั้น (เปลี่ยน b.finished = true ตรง ๆ) แล้วรันใหม่ เห็นอะไรบนจอ และทำไม:
  กด "อ่านจบแล้ว" แล้วกลับมาหน้า Home จอไม่เปลี่ยนเลย ชื่อไม่ถูกขีดฆ่า ไอคอนยังเป็นรูปหนังสือ ตัวนับยังเป็น `อ่านจบ 0/2 เล่ม` เหมือนเดิม เพราะค่า `b.finished` ในหน่วยความจำเปลี่ยนเป็น true แล้วก็จริง แต่ไม่มีใครบอก Flutter ว่า state เปลี่ยน มันจึงไม่เรียก `build()` ของ `_HomeScreenState` ใหม่ จอจะอัปเดตก็ต่อเมื่อมีอย่างอื่นทำให้ rebuild เช่นเพิ่มหนังสือเล่มใหม่ (ตอนนั้นแถวที่อ่านจบจึงค่อยขีดฆ่าตาม) `setState` มีไว้แจ้ง framework ให้วาดหน้าจอใหม่
- (ใส่ setState กลับคืนแล้วก่อนส่ง: `lib/screens/home_screen.dart:41`)

## A3 · รับผลลัพธ์จาก Add (Q2)
- วางโค้ดใน Home ที่รอผลจาก AddScreen (`lib/screens/home_screen.dart:26-33`):
  ```dart
  Future<void> _openAdd() async {
    final book = await Navigator.push<Book>(
      context,
      MaterialPageRoute(builder: (_) => const AddScreen()),
    );
    if (!mounted || book == null) return;
    setState(() => _books.add(book));
  }
  ```
- ในแอปของฉัน ถ้ากด Back ที่หน้าเพิ่มหนังสือ ค่าที่ได้คืออะไร และบรรทัดไหนจัดการ: ปุ่ม Back pop หน้า Add ออกโดยไม่ส่งค่ากลับ `book` ที่ได้จาก `await` จึงเป็น `null` บรรทัด `lib/screens/home_screen.dart:31` (`if (!mounted || book == null) return;`) ทำให้ออกจากฟังก์ชันก่อนถึง `setState` บรรทัด 32 list จึงไม่เพิ่มอะไร ค่าจะไม่เป็น null ก็ต่อเมื่อกด "บันทึก" และฟอร์มผ่าน เพราะมีที่เดียวที่ส่ง Book กลับคือ `Navigator.pop(context, book)` ที่ `lib/screens/add_screen.dart:32`
- ทำไมต้องตรวจ mounted หลัง await: ระหว่างที่รอหน้า Add อยู่ หน้า Home อาจถูกเอาออกจาก widget tree ไปแล้ว ถ้า State นั้นถูก dispose แล้วยังเรียก `setState` หรือใช้ `context` ต่อจะเกิด error การเช็ค `mounted` ยืนยันว่า State ยังอยู่บนจอก่อนแก้ข้อมูล

## A4 · ข้อมูลระหว่างหน้า (Q2)
- Home ส่งอะไรให้ DetailScreen และส่งทางไหน (ไฟล์:บรรทัด): ส่ง object `Book` ของแถวที่แตะ ผ่าน constructor `DetailScreen(book: b)` ที่ `lib/screens/home_screen.dart:38` ฝั่ง Detail รับด้วย `required this.book` (`lib/screens/detail_screen.dart:8`) และเก็บไว้ใน `final Book book;` (`lib/screens/detail_screen.dart:10`)
- DetailScreen ส่งอะไรกลับ (ไฟล์:บรรทัด): ส่ง `true` ด้วย `Navigator.pop(context, true)` เมื่อกดปุ่ม "อ่านจบแล้ว" ที่ `lib/screens/detail_screen.dart:27` Home รอค่านี้ที่ `lib/screens/home_screen.dart:36` เช็ค `done != true` ที่บรรทัด 40 แล้วจึง `setState` ที่บรรทัด 41 (ถ้ากด Back จะได้ `null` และไม่มีอะไรเปลี่ยน)
- list ของหนังสืออยู่ที่ไหน ทำไมไม่เก็บใน AddScreen: อยู่ที่ `final List<Book> _books = [];` ใน `_HomeScreenState` (`lib/screens/home_screen.dart:22`) ที่เดียว เพราะ Home เป็นหน้าที่แสดง list กับตัวนับ และอยู่ตลอดอายุแอป ส่วน AddScreen ถูกสร้างใหม่ทุกครั้งที่กด + และถูก dispose ทันทีที่ pop ถ้าเก็บ list ไว้ใน AddScreen ข้อมูลจะหายทุกครั้งที่ปิดหน้า และ Home ก็มองไม่เห็น AddScreen จึงแค่สร้าง `Book` หนึ่งเล่มแล้วส่งกลับ ให้ Home ซึ่งเป็นเจ้าของเพิ่มเข้า list และเรียก `setState` เอง
- controller ถูก dispose ที่ไหน (ไฟล์:บรรทัด): ใน `dispose()` ของ `_AddScreenState` ที่ `lib/screens/add_screen.dart:23-27` คือ `_titleCtrl.dispose();` (บรรทัด 24) และ `_pagesCtrl.dispose();` (บรรทัด 25) ก่อน `super.dispose()` (บรรทัด 26) controller ทั้ง 2 ตัวสร้างที่บรรทัด 19–20 และแอปนี้มี controller แค่ 2 ตัวนี้

## การใช้ AI และแหล่งข้อมูล (ต้องกรอก ไม่หักคะแนนที่ใช้)
- ใช้อะไร และใช้ทำส่วนไหน: ใช้ Claude Code (AI) ช่วยเขียนโค้ด P1–P6 และร่างคำตอบ A1–A4 โดยอิง pattern จากโค้ด Lab L3 (Form + validator) และ L4 (`Navigator.push`/`pop` + `mounted`) ของตัวเอง
- ตรวจหรือแก้อะไรเองหลังได้คำตอบ: รัน `flutter test` และเปิดแอปบน Chrome ลองทุก flow (Back จากหน้า Add, error ทั้ง 2 ช่อง, ชื่อยาวไม่ล้นจอ, กดอ่านจบแล้วตัวนับเพิ่ม) แล้วแคปหน้าจอ ลองลบ setState บรรทัด 41 ตามข้อ A2 ดูผลจริงแล้วใส่คืน และเช็คเลขบรรทัดในคำตอบให้ตรงกับไฟล์ที่ส่ง
