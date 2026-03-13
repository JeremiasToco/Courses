import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/route_manager.dart';
import 'package:test/controllers/course_controller.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});
  final _courseController = CourseController();
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text("Cursos disponíveis"),
          actions: [
            GestureDetector(
              onTap: () {
                _courseController.courses.clear();
                _courseController.listCourses();
              },
              child: Icon(
                CupertinoIcons.search,
                size: 40,
              ),
            ),
            SizedBox(
              width: 10,
            ),
          ],
        ),
        body: Obx(() {
          if (_courseController.loading.value) {
            return Center(
              child: CircularProgressIndicator(),
            );
          } else {
            return ListView.builder(
                itemCount: _courseController.courses.length,
                itemBuilder: (BuildContext, x) {
                  return ListTile(
                    leading: Icon(Icons.school),
                    title: Text("${_courseController.courses[x]["title"]}"),
                    subtitle:
                        Text("${_courseController.courses[x]["description"]}"),
                    trailing: Column(
                      children: [
                        GestureDetector(
                          child: Icon(Icons.delete),
                          onTap: () {
                            _courseController.deleteCourse(
                                _courseController.courses[x]["id"]);
                            _courseController.courses.clear();
                            _courseController.listCourses();
                          },
                        ),
                      ],
                    ),
                    minTileHeight: 80,
                  );
                });
          }
        }),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.toNamed("/course");
          },
          child: Icon(CupertinoIcons.plus),
        ),
      ),
    );
  }
}
