import 'package:test/test.dart';
import 'package:task_flow_api/task_flow_api.dart';


/// tests for TaskApi
void main() {
  final instance = TaskFlowApi().getTaskApi();

  group(TaskApi, () {
    //Future<int> apiTaskCountGet() async
    test('test apiTaskCountGet', () async {
      // TODO
    });

    //Future<List<TaskResponse>> apiTaskGet({ int page, int pageSize }) async
    test('test apiTaskGet', () async {
      // TODO
    });

    //Future apiTaskIdDelete(int id) async
    test('test apiTaskIdDelete', () async {
      // TODO
    });

    //Future<TaskResponse> apiTaskIdGet(int id) async
    test('test apiTaskIdGet', () async {
      // TODO
    });

    //Future<TaskResponse> apiTaskIdPut(int id, UpdateTaskRequest updateTaskRequest) async
    test('test apiTaskIdPut', () async {
      // TODO
    });

    //Future<TaskResponse> insertTask(CreateTaskRequest createTaskRequest) async
    test('test insertTask', () async {
      // TODO
    });

  });
}
