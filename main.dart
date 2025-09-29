import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Global Reciprocal Colleges',
      theme: ThemeData(primarySwatch: Colors.amber),
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: Text('Global Reciprocal Colleges'),
        backgroundColor: Colors.red,
        elevation: 0,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.red, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcTLZFkwMv-zepUclcZyzMHdtPFd9Hbu3JSG0ay2T-wl-KmqQzip',
                  width: 200,
                  height: 200,
                  fit: BoxFit.cover,
                ),
              ),
            ),

            //School Name
            SizedBox(height: 20),
            Text(
              'Global Reciprocal Colleges',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),

            //Core Values
            SizedBox(height: 30),
            Container(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    'Touching Hearts, Renewing Mind, Transforming Lives',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.red,
                    ),
                  ),
                  SizedBox(height: 10),
                ],
              ),
            ),

            //Buttons
            ElevatedButton(
              child: Text("Colleges"),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => CollegesPage()),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

//Colleges
class CollegesPage extends StatelessWidget {
  final List<Map<String, String>> colleges = [
    {
      'title': 'College Of Accountancy',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNBhxnLT27HweK3w4arV5tcf_fzczioyOkUQ&s',
      'desc':
          'The Bachelor of Science in Accountancy (BSA) is a four-year program which provides general accounting education to learners who wish to pursue a professional career as accountants, particularly as public accountants for the civil service. The program develops accounting professionals who are steeped in the core values, namely: Fortitude, Excellence, and Uprightness. ',
    },
    {
      'title': 'College Of Computer Studies',
      'image':
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2X31ziiW4cV79jGgeNFdhoofitkZv7QLMvw&s',
      'desc': 'The BS Information Technology program includes the study of the utilization of both hardware and software technologies involving planning, installing, customizing, operating, managing and administering; and maintaining information technology infrastructure that provides computing solutions to address the needs of an organization.',
    },
    {
      'title': 'College Of Education',
      'image':
          'https://encrypted-tbn3.gstatic.com/images?q=tbn:ANd9GcSW29CvM4kzJSJ-3kq9ZHwIA2luvJvXvIWNBbq982GXez8CePtD',
      'desc': 'GRC- College of Education offers Bachelor of Secondary Education (BSEd) and Bachelor of Elementary Education (BEEd). Each is a four-year program that prepares future educators in the pedagogical field. It is based on the essential components of the teaching profession as reflected in the Professional Education courses required by the Commission on Higher Education, including but not limited to the following: philosophical foundations of education, principles of teaching, curriculum development, child and adolescent psychology, facilitating learner-centered teaching, assessment of learning, educational technology, preparation of instructional materials, and classroom management, as well as expertise in the respective fields of specialization. The areas of specialization offered by the BSEd program are: English, Filipino, and Social Studies while the BEEd focuses on the Generalist Program. Both BSEd and BEEd culminate with an intensive 108 hours of field study and 600 hours of practice teaching at the cooperating/affiliated public/private schools. The final phase of each program is aimed at the  pragmatic application of concepts and theories under the direct supervision and in-depth mentoring of professional teachers. ',
    },
    {
      'title': 'College of Business Administration',
      'image': 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtJw_A6dXJQYUk2ToY57XgEs7RvqS6GocRAw&s',
      'desc':
          'The Bachelor of Science in Business Administration Major in Marketing Management is a four-year program designed to produce graduates with values.  The program will equip its graduates with both technical skills and competencies of performing careers in marketing, market research, advertising and public relations that meet the needs of the fast-changing business environment.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Colleges")),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: GridView.builder(
          itemCount: colleges.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          itemBuilder: (context, index) {
            final college = colleges[index];
            final isNetworkImage = college['image']!.startsWith('http');

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CollegesDetailPage(
                      title: college['title']!,
                      imageUrl: college['image']!,
                      desc: college['desc'],
                    ),
                  ),
                );
              },
              child: Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      width: 100,
                      height: 100,
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: isNetworkImage
                            ? Image.network(
                                college['image']!,
                                fit: BoxFit.cover,
                              )
                            : Image.asset(college['image']!, fit: BoxFit.cover),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Text(
                        college['title']!,
                        textAlign: TextAlign.center,
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CollegesDetailPage extends StatelessWidget {
  final String title;
  final String imageUrl;
  final String? desc;

  CollegesDetailPage({required this.title, required this.imageUrl, this.desc});

  @override
  Widget build(BuildContext context) {
    final isNetworkImage = imageUrl.startsWith('http');

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          isNetworkImage
              ? Image.network(imageUrl, height: 250, fit: BoxFit.cover)
              : Image.asset(imageUrl, height: 250, fit: BoxFit.cover),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Text(desc ?? '', style: TextStyle(fontSize: 16)),
          ),
        ],
      ),
    );
  }
}
