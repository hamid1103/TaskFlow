# task_flow_api.api.TaskFlowBackendApi

## Load the API package
```dart
import 'package:task_flow_api/api.dart';
```

All URIs are relative to *https://localhost:7235*

Method | HTTP request | Description
------------- | ------------- | -------------
[**rootGet**](TaskFlowBackendApi.md#rootget) | **GET** / | 


# **rootGet**
> String rootGet()



### Example
```dart
import 'package:task_flow_api/api.dart';

final api = TaskFlowApi().getTaskFlowBackendApi();

try {
    final response = api.rootGet();
    print(response);
} on DioException catch (e) {
    print('Exception when calling TaskFlowBackendApi->rootGet: $e\n');
}
```

### Parameters
This endpoint does not need any parameter.

### Return type

**String**

### Authorization

No authorization required

### HTTP request headers

 - **Content-Type**: Not defined
 - **Accept**: text/plain

[[Back to top]](#) [[Back to API list]](../README.md#documentation-for-api-endpoints) [[Back to Model list]](../README.md#documentation-for-models) [[Back to README]](../README.md)

