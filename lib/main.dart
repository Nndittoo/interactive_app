import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Interactive Playground',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const MainPage(),
    );
  }
}

// =======================================================
// MAIN PAGE
// =======================================================

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [
    DashboardPage(),
    AnimationPage(),
    DragDropPage(),
    ApiPage(),
    StepperPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],

      // ===================================================
      // BOTTOM NAVIGATION BAR
      // ===================================================

      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.dashboard),
            label: "Dashboard",
          ),
          NavigationDestination(
            icon: Icon(Icons.animation),
            label: "Animation",
          ),
          NavigationDestination(
            icon: Icon(Icons.touch_app),
            label: "Drag",
          ),
          NavigationDestination(
            icon: Icon(Icons.api),
            label: "API",
          ),
          NavigationDestination(
            icon: Icon(Icons.list_alt),
            label: "Stepper",
          ),
        ],
      ),
    );
  }
}

// =======================================================
// DASHBOARD PAGE
// TABBAR + PAGEVIEW + REORDERABLE LISTVIEW
// =======================================================

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage>
    with TickerProviderStateMixin {
  late TabController _tabController;

  final PageController _pageController = PageController();

  final List<String> tasks = [
    "Belajar Flutter",
    "Membuat UI",
    "State Management",
    "API Integration",
  ];

  @override
  void initState() {
    super.initState();

    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Interactive Dashboard"),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.home), text: "Home"),
            Tab(icon: Icon(Icons.list), text: "Tasks"),
            Tab(icon: Icon(Icons.pages), text: "Pages"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [

          // ===============================================
          // TAB 1
          // ===============================================

          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                _buildCard(
                  "Flutter Interactive Widgets",
                  Icons.flutter_dash,
                  Colors.indigo,
                ),

                const SizedBox(height: 20),

                _buildCard(
                  "UI Modern dan Minimalis",
                  Icons.design_services,
                  Colors.orange,
                ),
              ],
            ),
          ),

          // ===============================================
          // TAB 2
          // REORDERABLE LISTVIEW
          // ===============================================

          ReorderableListView(
            padding: const EdgeInsets.all(20),
            children: [
              for (final task in tasks)
                Card(
                  key: ValueKey(task),
                  child: ListTile(
                    leading: const Icon(Icons.drag_handle),
                    title: Text(task),
                  ),
                ),
            ],
            onReorder: (oldIndex, newIndex) {
              setState(() {
                if (newIndex > oldIndex) {
                  newIndex -= 1;
                }
                final item = tasks.removeAt(oldIndex);
                tasks.insert(newIndex, item);
              });
            },
          ),

          // ===============================================
          // TAB 3
          // PAGE VIEW
          // ===============================================

          Column(
            children: [
              Expanded(
                child: PageView(
                  controller: _pageController,
                  children: [
                    _buildPage("Page 1", Colors.indigo),
                    _buildPage("Page 2", Colors.orange),
                    _buildPage("Page 3", Colors.green),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildCard(String title, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: color,
            child: Icon(icon, color: Colors.white),
          ),
          const SizedBox(width: 20),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPage(String title, Color color) {
    return Container(
      margin: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Center(
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 30,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// =======================================================
// ANIMATION PAGE
// ANIMATED CONTAINER + HERO
// =======================================================

class AnimationPage extends StatefulWidget {
  const AnimationPage({super.key});

  @override
  State<AnimationPage> createState() => _AnimationPageState();
}

class _AnimationPageState extends State<AnimationPage> {
  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Animation")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // ===========================================
            // HERO ANIMATION
            // ===========================================

            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const HeroDetailPage(),
                  ),
                );
              },
              child: Hero(
                tag: "flutterHero",
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    color: Colors.indigo,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: const Icon(
                    Icons.flutter_dash,
                    color: Colors.white,
                    size: 70,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 50),

            // ===========================================
            // ANIMATED CONTAINER
            // ===========================================

            GestureDetector(
              onTap: () {
                setState(() {
                  isExpanded = !isExpanded;
                });
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                width: isExpanded ? 250 : 120,
                height: isExpanded ? 250 : 120,
                curve: Curves.easeInOut,
                decoration: BoxDecoration(
                  color:
                      isExpanded ? Colors.orange : Colors.green,
                  borderRadius: BorderRadius.circular(
                    isExpanded ? 40 : 20,
                  ),
                ),
                child: const Center(
                  child: Text(
                    "Tap Me",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class HeroDetailPage extends StatelessWidget {
  const HeroDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Hero(
          tag: "flutterHero",
          child: Container(
            width: 250,
            height: 250,
            decoration: BoxDecoration(
              color: Colors.indigo,
              borderRadius: BorderRadius.circular(40),
            ),
            child: const Icon(
              Icons.flutter_dash,
              color: Colors.white,
              size: 120,
            ),
          ),
        ),
      ),
    );
  }
}

// =======================================================
// DRAG & DROP PAGE
// =======================================================

class DragDropPage extends StatefulWidget {
  const DragDropPage({super.key});

  @override
  State<DragDropPage> createState() => _DragDropPageState();
}

class _DragDropPageState extends State<DragDropPage> {
  bool isAccepted = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Drag & Drop")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [

            // DRAGGABLE

            Draggable<String>(
              data: "Flutter",
              feedback: Material(
                color: Colors.transparent,
                child: _buildDragItem(Colors.indigo),
              ),
              childWhenDragging: Opacity(
                opacity: 0.3,
                child: _buildDragItem(Colors.indigo),
              ),
              child: _buildDragItem(Colors.indigo),
            ),

            const SizedBox(height: 60),

            // DRAG TARGET

            DragTarget<String>(
              onAcceptWithDetails: (details) {
                setState(() {
                  isAccepted = true;
                });
              },
              builder: (context, candidateData, rejectedData) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 220,
                  height: 220,
                  decoration: BoxDecoration(
                    color: isAccepted
                        ? Colors.green
                        : Colors.orange,
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Center(
                    child: Text(
                      isAccepted
                          ? "Berhasil!"
                          : "Drop Here",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDragItem(Color color) {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(24),
      ),
      child: const Icon(
        Icons.flutter_dash,
        color: Colors.white,
        size: 70,
      ),
    );
  }
}

// =======================================================
// API PAGE
// FUTURE BUILDER + API
// =======================================================

// =======================================================
// API PAGE
// FUTURE BUILDER + API (BAHASA INDONESIA)
// =======================================================

class ApiPage extends StatelessWidget {
  const ApiPage({super.key});

  // ===============================================
  // FETCH DATA API
  // ===============================================

  Future<List<dynamic>> fetchPosts() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/posts"),
    );

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Gagal mengambil data");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Belajar API Flutter"),
        centerTitle: true,
      ),

      body: FutureBuilder<List<dynamic>>(
        future: fetchPosts(),

        builder: (context, snapshot) {

          // ===========================================
          // LOADING
          // ===========================================

          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 20),
                  Text(
                    "Sedang mengambil data...",
                    style: TextStyle(fontSize: 16),
                  ),
                ],
              ),
            );
          }

          // ===========================================
          // ERROR
          // ===========================================

          if (snapshot.hasError) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 80,
                    color: Colors.red,
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    "Terjadi Kesalahan",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    snapshot.error.toString(),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            );
          }

          // ===========================================
          // DATA BERHASIL DIAMBIL
          // ===========================================

          final posts = snapshot.data!;

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: 10,

            itemBuilder: (context, index) {
              final post = posts[index];

              return Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),

                child: ExpansionTile(

                  // ICON
                  leading: CircleAvatar(
                    backgroundColor: Colors.indigo,
                    child: Text(
                      "${index + 1}",
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  ),

                  // JUDUL
                  title: Text(
                    post['title'],
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  subtitle: const Text(
                    "Klik untuk melihat detail",
                  ),

                  children: [

                    // ISI POST
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [

                          const Row(
                            children: [
                              Icon(
                                Icons.article,
                                color: Colors.indigo,
                              ),

                              SizedBox(width: 10),

                              Text(
                                "Isi Artikel",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 12),

                          Text(
                            post['body'],
                            style: const TextStyle(
                              height: 1.5,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Row(
                            mainAxisAlignment:
                                MainAxisAlignment.end,
                            children: [

                              // BUTTON LIKE

                              ElevatedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Artikel disukai ❤️",
                                      ),
                                    ),
                                  );
                                },

                                icon: const Icon(
                                  Icons.favorite,
                                ),

                                label: const Text("Suka"),
                              ),

                              const SizedBox(width: 10),

                              // BUTTON SHARE

                              OutlinedButton.icon(
                                onPressed: () {
                                  ScaffoldMessenger.of(context)
                                      .showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Artikel dibagikan 🚀",
                                      ),
                                    ),
                                  );
                                },

                                icon: const Icon(Icons.share),

                                label:
                                    const Text("Bagikan"),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
// =======================================================
// STEPPER PAGE
// =======================================================

class StepperPage extends StatefulWidget {
  const StepperPage({super.key});

  @override
  State<StepperPage> createState() => _StepperPageState();
}

class _StepperPageState extends State<StepperPage> {
  int currentStep = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Stepper Widget")),
      body: Stepper(
        currentStep: currentStep,

        onStepContinue: () {
          if (currentStep < 2) {
            setState(() {
              currentStep++;
            });
          }
        },

        onStepCancel: () {
          if (currentStep > 0) {
            setState(() {
              currentStep--;
            });
          }
        },

        steps: const [
          Step(
            title: Text("Login"),
            content: Text("Masukkan email dan password"),
            isActive: true,
          ),
          Step(
            title: Text("Profile"),
            content: Text("Lengkapi data profile"),
            isActive: true,
          ),
          Step(
            title: Text("Finish"),
            content: Text("Pendaftaran selesai"),
            isActive: true,
          ),
        ],
      ),
    );
  }
}