import 'package:flutter/material.dart';

void main() {
  runApp(const BabalBlogApp());
}

class BabalBlogApp extends StatelessWidget {
  const BabalBlogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Babal Blog',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: const Color(0xFFF8F9FB),
        useMaterial3: true,
      ),
      home: const BlogListPage(),
    );
  }
}

// Dummy blog data
class Blog {
  final String title;
  final String author;
  final String date;
  final String imageUrl;
  final String content;

  Blog({
    required this.title,
    required this.author,
    required this.date,
    required this.imageUrl,
    required this.content,
  });
}

final List<Blog> blogs = [
  Blog(
    title: "Flutter UI Trends in 2025",
    author: "Swornim Joshi",
    date: "Sept 15, 2025",
    imageUrl: "https://picsum.photos/seed/flutter/800/400",
    content: "Flutter continues to dominate cross-platform development..."
        "\n\nHere are the top UI trends to watch in 2025:\n"
        "- Glassmorphism\n- Neumorphism\n- Micro animations\n- AI-driven designs",
  ),
  Blog(
    title: "10 Tips for Writing Clean Dart Code",
    author: "Dilip Shrestha",
    date: "Sept 10, 2025",
    imageUrl: "https://picsum.photos/seed/dart/800/400",
    content:
        "Writing clean code improves readability and maintainability...\n\n"
        "1. Use meaningful variable names\n"
        "2. Follow Dart style guide\n"
        "3. Avoid nested code\n"
        "4. Use const where possible\n"
        "5. Break widgets into smaller components",
  ),
  Blog(
    title: "State Management: Provider vs Riverpod",
    author: "Nirajan Dhungel",
    date: "Sept 5, 2025",
    imageUrl: "https://picsum.photos/seed/state/800/400",
    content:
        "Choosing the right state management can make or break your Flutter app..."
        "\n\nBoth Provider and Riverpod are popular choices. "
        "Provider is simple, while Riverpod offers better scalability and testability.",
  ),
];

/// Blog List Page
class BlogListPage extends StatelessWidget {
  const BlogListPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Babal Blog 📝",
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: blogs.length,
        itemBuilder: (context, index) {
          final blog = blogs[index];
          return GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => BlogDetailPage(blog: blog),
                ),
              );
            },
            child: Card(
              margin: const EdgeInsets.only(bottom: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius:
                        const BorderRadius.vertical(top: Radius.circular(16)),
                    child: Image.network(blog.imageUrl,
                        height: 180, width: double.infinity, fit: BoxFit.cover),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(blog.title,
                            style: const TextStyle(
                                fontSize: 20, fontWeight: FontWeight.bold)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text("by ${blog.author}",
                                style: TextStyle(
                                    fontSize: 14, color: Colors.grey[600])),
                            const Spacer(),
                            Text(blog.date,
                                style: TextStyle(
                                    fontSize: 14, color: Colors.grey[600])),
                          ],
                        )
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/// Blog Detail Page
class BlogDetailPage extends StatelessWidget {
  final Blog blog;
  const BlogDetailPage({super.key, required this.blog});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(blog.title, overflow: TextOverflow.ellipsis),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(blog.imageUrl),
            ),
            const SizedBox(height: 20),
            Text(blog.title,
                style:
                    const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Text("By ${blog.author} • ${blog.date}",
                style: TextStyle(fontSize: 14, color: Colors.grey[700])),
            const Divider(height: 30, thickness: 1),
            Text(blog.content,
                style:
                    const TextStyle(fontSize: 16, height: 1.6, color: Colors.black87)),
          ],
        ),
      ),
    );
  }
}
