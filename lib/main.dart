import 'package:flutter/material.dart';
import 'package:flutter_ai_practice/main_provider.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => UserProvider(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => Provider.of<UserProvider>(context, listen: false).getApiUsers(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Consumer<UserProvider>(
        builder: (context, userProvider, child) {
          return MyScaffold(context, userProvider);
        },
      ),
    );
  }

  Scaffold MyScaffold(BuildContext context, UserProvider userProvider) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 228, 228, 228),
      body: userProvider.isLoading
          ? const Center(
              child: CircularProgressIndicator(),
            ) // وضعیت اول: لودینگ
          : userProvider.users.isEmpty
          ? const Center(
              child: Text('هیچ کاربری یافت نشد'),
            ) // وضعیت دوم: لیست خالی
          : RefreshIndicator(
              onRefresh: () => userProvider.getApiUsers(showLoader: false),
              child: ListView.builder(
                // وضعیت سوم: نمایش لیست
                itemCount: userProvider.users.length,
                itemBuilder: (context, index) {
                  // final user = userProvider.users[index];
                  // return Card(
                  //   margin: const EdgeInsets.symmetric(
                  //     horizontal: 16,
                  //     vertical: 8,
                  //   ),
                  //   shape: RoundedRectangleBorder(
                  //     borderRadius: BorderRadius.circular(15),
                  //   ),
                  //   child: Padding(
                  //     padding: const EdgeInsets.all(8.0),
                  //     child: Row(
                  //       children: [
                  //         CircleAvatar(
                  //           backgroundColor: Colors.blue,
                  //           child: Text(
                  //             user.name![0],
                  //             style: const TextStyle(color: Colors.white),
                  //           ),
                  //         ),
                  //         Spacer(),
                  //         Icon(size: 16,Icons.arrow_forward_ios, color: Colors.grey[600]),
                  //       ],
                  //     ),
                  //   ),
                  // );
                  final user = userProvider.users[index];
                  // گرفتن حرف اول اسم به صورت ایمن
                  String firstLetter = user.name?.isNotEmpty == true
                      ? user.name![0]
                      : "?";

                  return Card(
                    margin: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 3, // کمی سایه برای قشنگی بیشتر
                    child: ListTile(
                      // بخش آواتار
                      leading: CircleAvatar(
                        backgroundColor: Colors.blueAccent,
                        child: Text(
                          firstLetter,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      // نام کاربر
                      title: Text(
                        user.name ?? 'نامشخص',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      // ایمیل کاربر
                      subtitle: Text(user.email ?? 'بدون ایمیل'),
                      // آیکون سمت راست
                      trailing: Icon(
                        Icons.arrow_forward_ios,
                        size: 16,
                        color: Colors.grey[400],
                      ),
                      onTap: () {
                        // اینجا بعداً می‌توانیم بگوییم با کلیک روی هر کارت چه اتفاقی بیفتد
                        print("کاربر ${user.name} انتخاب شد.");
                      },
                    ),
                  );
                },
              ),
            ),
    );
  }
}
