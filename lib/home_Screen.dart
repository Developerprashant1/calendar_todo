import 'dart:convert';
import 'package:calendar_todo/Ui_Helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Home_Screen extends StatefulWidget {
  @override
  State<Home_Screen> createState() => _Home_ScreenState();
}

class _Home_ScreenState extends State<Home_Screen> {
  DateTime currentMonth = DateTime.now();
  DateTime selectedDate = DateTime.now();

  // Map key: "yyyy-MM-dd" -> list of todos (each todo is a map with title, subject, createdAt)
  Map<String, List<Map<String, String>>> todosByDate = {};

  @override
  void initState() {
    super.initState();
    _loadTodosFromPrefs();
  }

  String _toKey(DateTime d) {
    final y = d.year.toString().padLeft(4, '0');
    final m = d.month.toString().padLeft(2, '0');
    final dd = d.day.toString().padLeft(2, '0');
    return "$y-$m-$dd";
  }

  Future<void> _loadTodosFromPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString('todos_map') ?? '{}';
    final Map<String, dynamic> decoded = json.decode(raw);
    final Map<String, List<Map<String, String>>> normalized = {};
    decoded.forEach((k, v) {
      final list = (v as List<dynamic>).map((e) => Map<String, String>.from(e as Map)).toList();
      normalized[k] = list;
    });
    setState(() {
      todosByDate = normalized;
    });
  }

  Future<void> _saveTodosToPrefs() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('todos_map', json.encode(todosByDate));
  }

  // return list of DateTime for currentMonth
  List<DateTime> _daysForMonth(DateTime month) {
    final first = DateTime(month.year, month.month, 1);
    final last = DateTime(month.year, month.month + 1, 0);
    return List.generate(last.day, (i) => DateTime(month.year, month.month, i + 1));
  }

  void _prevMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month - 1);
    });
  }

  void _nextMonth() {
    setState(() {
      currentMonth = DateTime(currentMonth.year, currentMonth.month + 1);
    });
  }

  Future<void> _openAddDialog(DateTime forDate) async {
    final titleCtrl = TextEditingController();
    final subjectCtrl = TextEditingController();

    await showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: mColors.white,
          title: Sub_heading(mSub_Heading: "Add To Do", mFontSize: 20),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: titleCtrl,
                style: TextStyle(color: mColors.black),
                decoration: mInputDecoration(mHintText: "Title", borderColor: Colors.grey),
              ),

              heightSpacer(mHeight: 8),

              TextFormField(
                controller: subjectCtrl,
                style: TextStyle(color: mColors.black),
                decoration: mInputDecoration(mHintText: "Subject", borderColor: Colors.grey),
              ),
            ],
          ),

          actions: [
            Custom_Details_Btn(
              mFontSize: 15,
              mTitle: "Add ToDo",
              mWidth: double.infinity,
              mHeight: 50.h,
              mBorderRadius: 10.r,
              onPressed: () {
                final t = titleCtrl.text.trim();
                final s = subjectCtrl.text.trim();
                if (t.isEmpty && s.isEmpty) return;
                final key = _toKey(forDate);
                final item = {'title': t, 'subject': s, 'createdAt': DateTime.now().toIso8601String()};
                setState(() {
                  todosByDate[key] = (todosByDate[key] ?? [])..add(item);
                });
                _saveTodosToPrefs();
                Navigator.pop(context);
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _confirmDelete(String dateKey, int index) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder:
          (c) => AlertDialog(
            backgroundColor: mColors.white,
            title: Image.asset("assets/images/delete.gif", height: 100),
            content: Sub_heading(mSub_Heading: "Do you want to delete this To Do?", mColor: Colors.red),

            actions: [
              Custom_Details_Btn(
                mFontSize: 15,
                mWidth: 100,
                mTitle: "Close",
                mBgColor: Colors.grey,
                mColorBorder: Colors.grey,
                mHeight: 45.h,
                mBorderRadius: 10.r,
                onPressed: () => Navigator.pop(c, false),
              ),

              widthSpacer(),

              Custom_Details_Btn(
                mWidth: 100,
                mFontSize: 15,
                mTitle: "Delete",
                mBgColor: Colors.red,
                mColorBorder: Colors.red,
                mHeight: 45.h,
                mBorderRadius: 10.r,
                onPressed: () => Navigator.pop(c, true),
              ),
            ],
          ),
    );

    if (confirmed == true) {
      setState(() {
        todosByDate[dateKey]!.removeAt(index);
        if (todosByDate[dateKey]!.isEmpty) todosByDate.remove(dateKey);
      });
      _saveTodosToPrefs();
    }
  }

  Future<void> _showDetails(Map<String, String> item) async {
    await showDialog(
      context: context,
      builder:
          (c) => AlertDialog(
            backgroundColor: mColors.white,
            title: Sub_heading(mSub_Heading: "View To Do", mFontSize: 19, textAlign: TextAlign.center),

            // title: Text(),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Sub_heading(mSub_Heading: "Title: ${item['title']?.isEmpty == true ? "No Title" : item['title']!}"),
                heightSpacer(),
                Paragraph(
                  mParagraph: item['subject']?.isEmpty == true ? "No Subject" : item['subject']!,
                  mFontWeight: FontWeight.w400,
                ),

                heightSpacer(mHeight: 12),
                Paragraph(
                  mParagraph: "Added: ${item['createdAt'] ?? ''}",
                  mFontSize: 12,
                  mColor: Colors.grey,
                  textAlign: TextAlign.center,
                ),
              ],
            ),
            actions: [
              Custom_Details_Btn(
                mFontSize: 15,
                mTitle: "Okay",
                mWidth: double.infinity,
                mBgColor: Colors.blue,
                mColorBorder: Colors.blue,
                mHeight: 50.h,
                mBorderRadius: 10.r,
                onPressed: () => Navigator.pop(c),
              ),
            ],
          ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final days = _daysForMonth(currentMonth);
    final firstWeekday = DateTime(currentMonth.year, currentMonth.month, 1).weekday; // 1=Mon ... 7=Sun
    // We want a 7-column grid starting from Sunday; convert so Sunday leads to 0
    final leadingEmpty = (firstWeekday % 7);

    // build calendar tiles
    final tiles = <Widget>[];
    for (int i = 0; i < leadingEmpty; i++) {
      tiles.add(SizedBox.shrink());
    }

    for (final d in days) {
      final key = _toKey(d);
      final hasItem = (todosByDate[key] ?? []).isNotEmpty;
      final isSel = _toKey(d) == _toKey(selectedDate);

      tiles.add(
        GestureDetector(
          onTap: () {
            setState(() {
              selectedDate = d;
            });
          },
          onLongPress: () {
            _openAddDialog(d);
          },
          child: Container(
            margin: EdgeInsets.all(4.r),
            padding: EdgeInsets.symmetric(vertical: 6.r),
            decoration: BoxDecoration(
              color: isSel ? Colors.blue.shade50 : Colors.transparent,
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Paragraph(mParagraph: "${d.day}", mFontSize: 14, textAlign: TextAlign.center),

                if (hasItem) heightSpacer(mHeight: 2),
                if (hasItem)
                  Container(width: 6.w, height: 6.h, decoration: BoxDecoration(color: Colors.green, shape: BoxShape.circle)),
              ],
            ),
          ),
        ),
      );
    }

    final selKey = _toKey(selectedDate);
    final itemsForSelected = todosByDate[selKey] ?? [];

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 75,
        backgroundColor: mColors.blue,
        foregroundColor: mColors.white,
        title: Sub_heading(mSub_Heading: "Calendar ToDo List", mFontSize: 25, mColor: mColors.white),
      ),
      body: SafeArea(
        child: Container(
          color: mColors.blue,
          child: Column(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.only(topLeft: Radius.circular(17.r), topRight: Radius.circular(17.r)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // header with prev / month / next
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          IconButton(icon: Icon(Icons.chevron_left), onPressed: _prevMonth),
                          Sub_heading(
                            mSub_Heading: "${currentMonth.month} / ${currentMonth.year}",
                            mColor: mColors.black,
                            mFontSize: 20,
                          ),

                          IconButton(icon: Icon(Icons.chevron_right), onPressed: _nextMonth),
                        ],
                      ),

                      heightSpacer(),

                      // weekday row
                      Row(
                        children:
                            ["Sun", "Mon", "Tue", "Wed", "Thu", "Fri", "Sat"]
                                .map(
                                  (w) => Expanded(child: Paragraph(mParagraph: "${w}", mFontSize: 14, textAlign: TextAlign.center)),
                                )
                                .toList(),
                      ),

                      heightSpacer(),

                      // calendar grid
                      GridView.count(
                        crossAxisCount: 7,
                        shrinkWrap: true,
                        physics: NeverScrollableScrollPhysics(),
                        childAspectRatio: 1,
                        children: tiles,
                      ),

                      heightSpacer(mHeight: 30),

                      Sub_heading(mSub_Heading: "To Do Lists", mFontSize: 19),

                      // Heading(
                      //   mSub_Heading: "To Do List (${selectedDate.day}/${selectedDate.month}/${selectedDate.year})",
                      //   mFontWeight: FontWeight.w600,
                      // ),
                      heightSpacer(mHeight: 8),

                      // list
                      Expanded(
                        child:
                            itemsForSelected.isEmpty
                                ? Center(child: Paragraph(mParagraph: "No todos. Long press a date to add."))
                                : ListView.builder(
                                  itemCount: itemsForSelected.length,
                                  itemBuilder: (ctx, idx) {
                                    final it = itemsForSelected[idx];
                                    return Container(
                                      margin: EdgeInsets.only(bottom: 10.r),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5.r),
                                        border: Border.all(color: Colors.grey.shade300),
                                      ),
                                      child: ListTile(
                                        onLongPress: () => _showDetails(it),
                                        leading: Image.asset("assets/images/logo.png", width: 40),
                                        title: Sub_heading(
                                          mSub_Heading: "${selectedDate.day}/${selectedDate.month}/${selectedDate.year}",
                                        ),
                                        subtitle: Paragraph(
                                          mParagraph: "${it['title']?.isEmpty == true ? "No title" : it['title']!}",
                                        ),
                                        // subtitle: Text(it['title']?.isEmpty == true ? "No title" : it['title']!),
                                        // subtitle: Text(it['subject'] ?? ""),
                                        trailing: IconButton(
                                          icon: Icon(Icons.delete, color: Colors.red),
                                          onPressed: () => _confirmDelete(selKey, idx),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
