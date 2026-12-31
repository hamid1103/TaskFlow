# task_flow_api.api.TaskApi

## Load the API package
```dart
import 'package:task_flow_api/api.dart';
```

All URIs are relative to *https://localhost:7235*

Method | HTTP request | Description
------------- | ------------- | -------------
[**deleteTask**](TaskApi.md#deletetask) | **DELETE** /api/Task/{id} | 
[**getTask**](TaskApi.md#gettask) | **GET** /api/Task/{id} | 
[**getTaskCount**](TaskApi.md#gettaskcount) | **GET** /api/Task/count | 
[**getTasks**](TaskApi.md#gettasks) | **GET** /api/Task | 
[**insertTask**](TaskApi.md#inserttask) | **POST** /api/Task | 
[**updateTask**](TaskApi.md#updatetask) | **PUT** /api/Task/{id} | 


# **deleteTask**
> deleteTask(id)



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskApi();
final int id = 56; // int | 

try {
    api.deleteTask(id);
} on DioException catch (e) {
    print('Exception when calling TaskApi->deleteTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

void (empty response body)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: Not defined

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTask**
> TaskResponse getTask(id)



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskApi();
final int id = 56; // int | 

try {
    final response = api.getTask(id);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TaskApi->getTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 

### Return type

[**TaskResponse**](TaskResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTaskCount**
> int getTaskCount()



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskApi();

try {
    final response = api.getTaskCount();
    print(response);
} on DioException catch (e) {
    print('Exception when calling TaskApi->getTaskCount: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**int**

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **getTasks**
> List<TaskResponse> getTasks(page, pageSize)



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskApi();
final int page = 56; // int | 
final int pageSize = 56; // int | 

try {
    final response = api.getTasks(page, pageSize);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TaskApi->getTasks: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **page** | **int**|  | [optional] [default to 1]
 **pageSize** | **int**|  | [optional] [default to 25]

### Return type

[**List&lt;TaskResponse&gt;**](TaskResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **insertTask**
> TaskResponse insertTask(createTaskRequest)



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskApi();
final CreateTaskRequest createTaskRequest = ; // CreateTaskRequest | 

try {
    final response = api.insertTask(createTaskRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TaskApi->insertTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **createTaskRequest** | [**CreateTaskRequest**](CreateTaskRequest.md)|  | 

### Return type

[**TaskResponse**](TaskResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

# **updateTask**
> TaskResponse updateTask(id, updateTaskRequest)



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskApi();
final int id = 56; // int | 
final UpdateTaskRequest updateTaskRequest = ; // UpdateTaskRequest | 

try {
    final response = api.updateTask(id, updateTaskRequest);
    print(response);
} on DioException catch (e) {
    print('Exception when calling TaskApi->updateTask: $e\n');
}
```

### Parameters

Name | Type | Description  | Notes
------------- | ------------- | ------------- | -------------
 **id** | **int**|  | 
 **updateTaskRequest** | [**UpdateTaskRequest**](UpdateTaskRequest.md)|  | 

### Return type

[**TaskResponse**](TaskResponse.md)

### Authorization

[Bearer](../README.md#Bearer)

### HTTP request headers

 - **Content-Type**: application/json, text/json, application/*+json
 - **Accept**: text/plain, application/json, text/json

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

