

// // import 'dart:convert';
// // import 'package:flutter/material.dart';
// // import 'package:flutter_application_1/Note%20Details%20Screen.dart';
// // import 'package:flutter_application_1/model.dart';
// // import 'package:flutter_application_1/NewNoteScreen.dart';
// // import 'package:shared_preferences/shared_preferences.dart';

// // class HomeScreenEmpty extends StatefulWidget {
// //   const HomeScreenEmpty({super.key});

// //   @override
// //   State<HomeScreenEmpty> createState() => _HomeScreenEmptyState();
// // }

// // class _HomeScreenEmptyState extends State<HomeScreenEmpty> {
// //   final List<Color> noteColors = [
// //     Color(0xff04332D),
// //     Color(0xff526E48),
// //     Color(0xff224F06),
// //     Color(0xff4C4B16),
// //     Color(0xff04332D),
// //     Color(0xff526E48),
// //     Color(0xff224F06),
// //     Color(0xff4C4B16),
// //   ];

// //   List<Notemodel> listnote = [];

// //   @override
// //   void initState() {
// //     super.initState();
// //     _loadNotes();
// //   }

// //   void _loadNotes() async {
// //     try {
// //       final pref = await SharedPreferences.getInstance();
// //       final filnote = pref.getString("note");
// //       if (filnote != null) {
// //         final noteDecode = jsonDecode(filnote) as List;
// //         setState(() {
// //           listnote = noteDecode.map((e) => Notemodel.formjeson(e)).toList();
// //         });
// //       }
// //     } catch (e) {
// //       print("Error loading notes: $e");
// //     }
// //   }

// //   void _deleteNote(int index) async {
// //     final pref = await SharedPreferences.getInstance();
// //     listnote.removeAt(index);
// //     final updatedNotes = listnote.map((e) => e.toMap()).toList();
// //     await pref.setString("note", jsonEncode(updatedNotes));
// //     setState(() {});
// //   }

// //   @override
// //   Widget build(BuildContext context) {
// //     return Scaffold(
// //       backgroundColor: Colors.white,
// //       body: SafeArea(
// //         child: Padding(
// //           padding: const EdgeInsets.symmetric(horizontal: 24),
// //           child: Column(
// //             crossAxisAlignment: CrossAxisAlignment.start,
// //             children: [
// //               Text(
// //                 'Notes',
// //                 style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
// //               ),
// //               SizedBox(height: 20),
// //               Expanded(
// //                 child: listnote.isEmpty
// //                     ? Center(
// //                         child: Column(
// //                           mainAxisAlignment: MainAxisAlignment.center,
// //                           children: [
// //                             Image.asset(
// //                               "images/rafiki.png",
// //                               height: 200,
// //                               fit: BoxFit.contain,
// //                             ),
// //                             SizedBox(height: 24),
// //                             Text(
// //                               'Create your first note!',
// //                               style: TextStyle(
// //                                   fontSize: 20,
// //                                   fontWeight: FontWeight.w400,
// //                                   color: Color(0xff252525)),
// //                             ),
// //                           ],
// //                         ),
// //                       )
// //                     : GridView.builder(
// //                         itemCount: listnote.length,
// //                         gridDelegate:
// //                             SliverGridDelegateWithFixedCrossAxisCount(
// //                           crossAxisCount: 2,
// //                           crossAxisSpacing: 15,
// //                           mainAxisSpacing: 12,
// //                           childAspectRatio: 0.8,
// //                         ),
// //                         itemBuilder: (context, index) {
// //                           final note = listnote[index];
// //                           final color = noteColors[index % noteColors.length];

// //                           return GestureDetector(
// //                             onTap: () async {
// //                               final result = await Navigator.push(
// //                                 context,
// //                                 MaterialPageRoute(
// //                                   builder: (context) => NoteDetailsScreen(
// //                                     noteToEdit: note,
// //                                     index: index,
// //                                   ),
// //                                 ),
// //                               );
// //                               if (result == true) _loadNotes();
// //                             },
// //                             child: Container(
// //                               padding: EdgeInsets.all(12),
// //                               decoration: BoxDecoration(
// //                                 color: color,
// //                                 borderRadius: BorderRadius.circular(20),
// //                               ),
// //                               child: Column(
// //                                 crossAxisAlignment: CrossAxisAlignment.start,
// //                                 children: [
// //                                   Row(
// //                                     children: [
// //                                       Container(
// //                                         width: 30,
// //                                         height: 30,
// //                                         decoration: BoxDecoration(
// //                                           color: note.isDone
// //                                               ? Colors.green[100]
// //                                               : Colors.red[100],
// //                                           shape: BoxShape.circle,
// //                                         ),
// //                                         child: IconButton(
// //                                           padding: EdgeInsets.zero,
// //                                           icon: Icon(
// //                                             note.isDone
// //                                                 ? Icons.check
// //                                                 : Icons.close,
// //                                             size: 18,
// //                                           ),
// //                                           onPressed: () async {
// //                                             setState(() {
// //                                               note.isDone = !note.isDone;
// //                                             });
// //                                             final pref =
// //                                                 await SharedPreferences
// //                                                     .getInstance();
// //                                             final updatedNotes = listnote
// //                                                 .map((e) => e.toMap())
// //                                                 .toList();
// //                                             pref.setString(
// //                                                 "note",
// //                                                 jsonEncode(
// //                                                     updatedNotes));
// //                                           },
// //                                         ),
// //                                       ),
// //                                       SizedBox(width: 4),
// //                                       Flexible(
// //                                         child: Text(
// //                                           note.isDone ? "Done" : "Not Done",
// //                                           overflow: TextOverflow.ellipsis,
// //                                           style: TextStyle(
// //                                             fontWeight: FontWeight.bold,
// //                                             color: note.isDone
// //                                                 ? Colors.green
// //                                                 : Colors.red,
// //                                           ),
// //                                         ),
// //                                       ),
// //                                       Spacer(),
// //                                       IconButton(
// //                                         icon: Icon(Icons.delete,
// //                                             color: Colors.white),
// //                                         onPressed: () {
// //                                           _deleteNote(index);
// //                                         },
// //                                       ),
// //                                     ],
// //                                   ),
// //                                   SizedBox(height: 8),
// //                                   SingleChildScrollView(
// //                                     child: Column(
// //                                       crossAxisAlignment:
// //                                           CrossAxisAlignment.start,
// //                                       children: [
// //                                         Text(
// //                                           note.title ?? "",
// //                                           style: TextStyle(
// //                                               fontSize: 16,
// //                                               fontWeight: FontWeight.bold,
// //                                               color: Colors.white),
// //                                         ),
// //                                         SizedBox(height: 4),
// //                                         Text(
// //                                           note.typesomething ?? "",
// //                                           style: TextStyle(
// //                                               fontSize: 12,
// //                                               color: Colors.white70),
// //                                         ),
// //                                         SizedBox(height: 4),
// //                                         Text(
// //                                           "Created: ${note.date}",
// //                                           style: TextStyle(
// //                                               fontSize: 10,
// //                                               color: Colors.white60),
// //                                         ),
// //                                       ],
// //                                     ),
// //                                   ),
// //                                 ],
// //                               ),
// //                             ),
// //                           );
// //                         },
// //                       ),
// //               ),
// //             ],
// //           ),
// //         ),
// //       ),
// //       floatingActionButton: FloatingActionButton(
// //         onPressed: () async {
// //           final result = await Navigator.push(
// //             context,
// //             MaterialPageRoute(builder: (context) => Newnotescreen()),
// //           );
// //           if (result == true) _loadNotes();
// //         },
// //         backgroundColor: Color(0xff04332D),
// //         child: Icon(Icons.add, size: 30),
// //       ),
// //     );
// //   }
// // }
// import 'dart:convert';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_1/Note%20Details%20Screen.dart';
// import 'package:flutter_application_1/model.dart';
// import 'package:flutter_application_1/NewNoteScreen.dart';
// import 'package:shared_preferences/shared_preferences.dart';

// class HomeScreenEmpty extends StatefulWidget {
//   const HomeScreenEmpty({super.key});

//   @override
//   State<HomeScreenEmpty> createState() => _HomeScreenEmptyState();
// }

// class _HomeScreenEmptyState extends State<HomeScreenEmpty> {
//   final List<Color> noteColors = [
//     Color(0xff04332D),
//     Color(0xff526E48),
//     Color(0xff224F06),
//     Color(0xff4C4B16),
//     Color(0xff04332D),
//     Color(0xff526E48),
//     Color(0xff224F06),
//     Color(0xff4C4B16),
//   ];

//   List<Notemodel> listnote = [];

//   @override
//   void initState() {
//     super.initState();
//     _loadNotes();
//   }

//   void _loadNotes() async {
//     final pref = await SharedPreferences.getInstance();
//     final filnote = pref.getString("note");

//     if (filnote != null) {
//       final noteDecode = jsonDecode(filnote) as List;
//       setState(() {
//         listnote = noteDecode.map((e) => Notemodel.formjeson(e)).toList();
//       });
//     }
//   }

//   void _deleteNote(int index) async {
//     final pref = await SharedPreferences.getInstance();
//     listnote.removeAt(index);
//     final updatedNotes = listnote.map((e) => e.toMap()).toList();
//     await pref.setString("note", jsonEncode(updatedNotes));
//     setState(() {});
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SafeArea(
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 24),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text(
//                 'Notes',
//                 style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400),
//               ),
//               SizedBox(height: 20),
//               Expanded(
//                 child: listnote.isEmpty
//                     ? Center(
//                         child: Column(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             Image.asset(
//                               "images/rafiki.png",
//                               height: 200,
//                               fit: BoxFit.contain,
//                             ),
//                             SizedBox(height: 24),
//                             Text(
//                               'Create your first note!',
//                               style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.w400,
//                                   color: Color(0xff252525)),
//                             ),
//                           ],
//                         ),
//                       )
//                     : GridView.builder(
//                         itemCount: listnote.length,
//                         gridDelegate:
//                             SliverGridDelegateWithFixedCrossAxisCount(
//                           crossAxisCount: 2,
//                           crossAxisSpacing: 15,
//                           mainAxisSpacing: 12,
//                           childAspectRatio: 0.8,
//                         ),
//                         itemBuilder: (context, index) {
//                           final note = listnote[index];
//                           final color = noteColors[index % noteColors.length];

//                           return GestureDetector(
//                             onTap: () async {
//                               final result = await Navigator.push(
//                                 context,
//                                 MaterialPageRoute(
//                                   builder: (context) => NoteDetailsScreen(
//                                     noteToEdit: note,
//                                     index: index,
//                                   ),
//                                 ),
//                               );
//                               if (result == true) _loadNotes();
//                             },
//                             child: Container(
//                               padding: EdgeInsets.all(12),
//                               decoration: BoxDecoration(
//                                 color: color,
//                                 borderRadius: BorderRadius.circular(20),
//                               ),
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Row(
//                                     mainAxisAlignment:
//                                         MainAxisAlignment.spaceBetween,
//                                     children: [
//                                       Row(
//                                         children: [
//                                           Container(
//                                             width: 30,
//                                             height: 30,
//                                             decoration: BoxDecoration(
//                                               color: note.isDone
//                                                   ? Colors.green[100]
//                                                   : Colors.red[100],
//                                               shape: BoxShape.circle,
//                                             ),
//                                             child: IconButton(
//                                               padding: EdgeInsets.zero,
//                                               icon: Icon(
//                                                 note.isDone
//                                                     ? Icons.check
//                                                     : Icons.close,
//                                                 size: 18,
//                                               ),
//                                               onPressed: () async {
//                                                 setState(() {
//                                                   note.isDone = !note.isDone;
//                                                 });
//                                                 final pref =
//                                                     await SharedPreferences
//                                                         .getInstance();
//                                                 final updatedNotes = listnote
//                                                     .map((e) => e.toMap())
//                                                     .toList();
//                                                 pref.setString(
//                                                     "note",
//                                                     jsonEncode(
//                                                         updatedNotes));
//                                               },
//                                             ),
//                                           ),
//                                           SizedBox(width: 8),
//                                           Expanded(
//                                             child: Text(
//                                               note.isDone ? "Done" : "Not Done",
//                                               style: TextStyle(
//                                                 fontWeight: FontWeight.bold,
//                                                 color: note.isDone
//                                                     ? Colors.green
//                                                     : Colors.red,
//                                               ),
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                       IconButton(
//                                         icon: Icon(Icons.delete,
//                                             color: Colors.white),
//                                         onPressed: () {
//                                           _deleteNote(index);
//                                         },
//                                       ),
//                                     ],
//                                   ),
//                                   SizedBox(height: 8),
//                                   SingleChildScrollView(
//                                     child: Column(
//                                       crossAxisAlignment:
//                                           CrossAxisAlignment.start,
//                                       children: [
//                                         Text(
//                                           note.title ?? "",
//                                           style: TextStyle(
//                                               fontSize: 16,
//                                               fontWeight: FontWeight.bold,
//                                               color: Colors.white),
//                                         ),
//                                         SizedBox(height: 4),
//                                         Text(
//                                           note.typesomething ?? "",
//                                           style: TextStyle(
//                                               fontSize: 12,
//                                               color: Colors.white70),
//                                         ),
//                                         SizedBox(height: 4),
//                                         Text(
//                                           "Created: ${note.date}",
//                                           style: TextStyle(
//                                               fontSize: 10,
//                                               color: Colors.white60),
//                                         ),
//                                       ],
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           );
//                         },
//                       ),
//               ),
//             ],
//           ),
//         ),
//       ),
//       floatingActionButton: FloatingActionButton(
//         onPressed: () async {
//           final result = await Navigator.push(
//             context,
//             MaterialPageRoute(builder: (context) => Newnotescreen()),
//           );
//           if (result == true) _loadNotes();
//         },
//         backgroundColor: Color(0xff04332D),
//         child: Icon(Icons.add, size: 30),
//       ),
//     );
//   }
// }

import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_application_1/Note%20Details%20Screen.dart';
import 'package:flutter_application_1/model.dart';
import 'package:flutter_application_1/NewNoteScreen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomeScreenEmpty extends StatefulWidget {
  const HomeScreenEmpty({super.key});

  @override
  State<HomeScreenEmpty> createState() => _HomeScreenEmptyState();
}

class _HomeScreenEmptyState extends State<HomeScreenEmpty> {
  final List<Color> noteColors = [
    Color(0xff04332D),
    Color(0xff526E48),
    Color(0xff224F06),
    Color(0xff4C4B16),
    Color(0xff04332D),
    Color(0xff526E48),
    Color(0xff224F06),
    Color(0xff4C4B16),
  ];

  List<Notemodel> listnote = [];

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  void _loadNotes() async {
    final pref = await SharedPreferences.getInstance();
    final filnote = pref.getString("note");
    if (filnote != null) {
      final noteDecode = jsonDecode(filnote) as List;
      setState(() {
        listnote = noteDecode.map((e) => Notemodel.formjeson(e)).toList();
      });
    }
  }

  void _deleteNote(int index) async {
    final pref = await SharedPreferences.getInstance();
    listnote.removeAt(index);
    final updatedNotes = listnote.map((e) => e.toMap()).toList();
    await pref.setString("note", jsonEncode(updatedNotes));
    setState(() {});
  }

  void _saveNotes() async {
    final pref = await SharedPreferences.getInstance();
    final updatedNotes = listnote.map((e) => e.toMap()).toList();
    await pref.setString("note", jsonEncode(updatedNotes));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Notes', style: TextStyle(fontSize: 30, fontWeight: FontWeight.w400)),
              SizedBox(height: 20),
              Expanded(
                child: listnote.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset("images/rafiki.png", height: 200, fit: BoxFit.contain),
                            SizedBox(height: 24),
                            Text(
                              'Create your first note!',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400, color: Color(0xff252525)),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        itemCount: listnote.length,
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 15,
                          mainAxisSpacing: 12,
                          childAspectRatio: 0.75,
                        ),
                        itemBuilder: (context, index) {
                          final note = listnote[index];
                          final color = noteColors[index % noteColors.length];

                          return GestureDetector(
                            onTap: () async {
                              final result = await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => NoteDetailsScreen(
                                    noteToEdit: note,
                                    index: index,
                                  ),
                                ),
                              );
                              if (result == true) _loadNotes();
                            },
                            child: Container(
                              padding: EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: color,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Container(
                                        width: 28,
                                        height: 28,
                                        decoration: BoxDecoration(
                                          color: note.isDone ? Colors.green[100] : Colors.red[100],
                                          shape: BoxShape.circle,
                                        ),
                                        child: IconButton(
                                          padding: EdgeInsets.zero,
                                          icon: Icon(
                                            note.isDone ? Icons.check : Icons.close,
                                            size: 18,
                                            color: note.isDone ? Colors.green[800] : Colors.red[800],
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              note.isDone = !note.isDone;
                                            });
                                            _saveNotes();
                                          },
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          note.isDone ? "Done" : "Not Done",
                                          style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: note.isDone ? Colors.green : Colors.red),
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      IconButton(
                                        icon: Icon(Icons.delete, color: Colors.white),
                                        onPressed: () => _deleteNote(index),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 8),
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        note.title ?? "",
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                            color: Colors.white),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        note.typesomething ?? "",
                                        maxLines: 3,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 12, color: Colors.white70),
                                      ),
                                      SizedBox(height: 4),
                                      Text(
                                        "Created: ${note.date}",
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 10, color: Colors.white60),
                                      ),
                                    ],
                                  ),
                                ],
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
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Newnotescreen()),
          );
          if (result == true) _loadNotes();
        },
        backgroundColor: Color(0xff04332D),
        child: Icon(Icons.add, size: 30,color: Color(0xffffffff),),
      ),
    );
  }
}
