class ApiConstants {
  static const String baseUrl = 'http://103.163.119.173:5000';
  // static const String baseUrl = 'https://127.0.0.1:5000';
  // static const String baseUrl = 'http://127.0.0.1:5167'; // iOS Simulator
  static const String apiVersion = '/api';

  // ==========================================
  // AUTH ENDPOINTS
  // ==========================================
  static const String login = '$apiVersion/Auth/login';
  static const String logout = '$apiVersion/Auth/logout';
  static const String driverInfo = '$apiVersion/driver/profile';
  static const String userDetail = '$apiVersion/Auth/detailUser';

  // ==========================================
  // DRIVER ROLE ENDPOINTS
  // ==========================================
  static const String driverOrders =
      '$apiVersion/DriverRole/listOrderForDriver';
  static const String driverOrderDetail =
      '$apiVersion/DriverRole/detailOrderForDriver';
  static const String driverUpdateStatus =
      '$apiVersion/DriverRole/updateStatusOrderForDriver';
  static const String driverSeenAt = '$apiVersion/DriverRole/DriverSeenAt';
  static const String trackingLocation = '$apiVersion/Tracking/location';
  static const String trackingCurrentOrder =
      '$apiVersion/Tracking/currentOrder';

  // ==========================================
  // OPERATOR ROLE ENDPOINTS
  // ==========================================
  static const String operatorOrders = '$apiVersion/Order/listOrder';
  static const String operatorOrderDetail = '$apiVersion/Order/detailOrder';
  static const String operatorUpdateStatus =
      '$apiVersion/Order/updateStatusOrder';
  static const String operatorConfirmOrder =
      '$apiVersion/Order/updateStatusOrderForOperator';
  static const String updateOrder = '$apiVersion/Order/updateOrder';
  static const String dispatchOrderPdf = '$apiVersion/Order';

  // ==========================================
  // DRIVER MANAGEMENT ENDPOINTS
  // ==========================================
  /// Get list of drivers
  static const String listDrivers = '$apiVersion/admin/Driver/listDriver';

  /// Assign driver to order
  static const String assignDriver = '$apiVersion/Order/assignDriver';

  // ==========================================
  // TRUCK MANAGEMENT ENDPOINTS
  // ==========================================
  /// Get list of trucks
  static const String listTrucks = '$apiVersion/admin/Truck/searchTruck';

  /// Assign truck to order
  static const String assignTruck = '$apiVersion/Order/assignTruck';

  // ==========================================
  // RMOOC MANAGEMENT ENDPOINTS
  // ==========================================
  /// Get list of Rmoocs
  static const String listRmoocs = '$apiVersion/admin/Truck/searchRmooc';

  /// Assign Rmooc to order
  static const String assignRmooc = '$apiVersion/Order/assignRmooc';

  // ==========================================
  // IMAGE UPLOAD ENDPOINTS
  // ==========================================

  /// New image upload endpoint
  static const String uploadOrderImage =
      '$apiVersion/Image/createImageAndUpload';

  // ==========================================
  // DEFAULT QUERY PARAMETERS
  // ==========================================

  /// Driver default params - ⭐ UPDATED
  static const Map<String, String> defaultDriverOrderParams = {
    'order': 'desc', // ⭐ Changed: desc (newest first)
    'sortBy': 'orderDate', // ⭐ Changed: orderDate
    'pageSize': '13',
    'pageNumber': '1',
  };

  /// Operator default params - ⭐ UPDATED
  static const Map<String, String> defaultOperatorOrderParams = {
    'order': 'desc', // ⭐ Changed: desc (newest first)
    'sortBy': 'orderDate', // ⭐ Changed: orderDate
    'pageSize': '30',
    'pageNumber': '1',
  };

  /// Driver list default params
  static const Map<String, String> defaultDriverListParams = {
    'order': 'asc',
    'sortBy': 'id',
    'pageSize': '100',
    'pageNumber': '1',
  };

  /// Truck list default params
  static const Map<String, String> defaultTruckListParams = {
    'order': 'asc',
    'sortBy': 'id',
    'pageSize': '30',
    'pageNumber': '1',
  };

  /// Rmooc list default params
  static const Map<String, String> defaultRmoocListParams = {
    'order': 'asc',
    'sortBy': 'id',
    'pageSize': '30',
    'pageNumber': '1',
  };

  // ==========================================
  // TIMEOUT SETTINGS
  // ==========================================
  static const int connectTimeout = 30000;
  static const int receiveTimeout = 30000;

  // ==========================================
  // HEADERS
  // ==========================================
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };

  // ==========================================
  // HELPER METHODS
  // ==========================================

  /// Build full URL cho Operator order detail
  static String getOperatorOrderDetailUrl(String orderId) {
    return '$operatorOrderDetail?id=$orderId';
  }

  /// Build full URL cho Driver order detail
  static String getDriverOrderDetailUrl(String orderId) {
    return '$driverOrderDetail?orderID=$orderId';
  }

  /// Build URL cho tracking current order
  static String getTrackingCurrentOrderUrl(String orderId) {
    return '$trackingCurrentOrder?OrderId=$orderId';
  }

  /// Build URL cho Operator confirm order
  static String getOperatorConfirmOrderUrl(String orderId) {
    return '$operatorConfirmOrder?orderID=$orderId';
  }

  /// Build URL for update order
  static String getUpdateOrderUrl(String orderId) {
    return '$updateOrder?id=$orderId';
  }

  /// Build URL cho file PDF lệnh điều động
  static String getDispatchOrderPdfUrl(String orderId) {
    return '$dispatchOrderPdf/$orderId/dispatch-order/pdf';
  }

  /// Build URL cho driver list with search
  static String getDriverListUrl({String? keySearch}) {
    final params = Map<String, String>.from(defaultDriverListParams);
    if (keySearch != null && keySearch.isNotEmpty) {
      params['keySearch'] = keySearch;
    }

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return '$listDrivers?$queryString';
  }

  /// Build URL cho assign driver
  static String getAssignDriverUrl(String orderId, int driverId) {
    return '$assignDriver?orderID=$orderId&driverID=$driverId';
  }

  /// Build URL cho truck list with search
  static String getTruckListUrl({String? keySearch}) {
    final params = Map<String, String>.from(defaultTruckListParams);
    if (keySearch != null && keySearch.isNotEmpty) {
      params['keySearch'] = keySearch;
    }

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return '$listTrucks?$queryString';
  }

  /// Build URL cho assign truck
  static String getAssignTruckUrl(String orderId, int truckId) {
    return '$assignTruck?orderID=$orderId&truckID=$truckId';
  }

  /// Build URL cho rmooc list with search
  static String getRmoocListUrl({String? keySearch}) {
    final params = Map<String, String>.from(defaultRmoocListParams);
    if (keySearch != null && keySearch.isNotEmpty) {
      params['keySearch'] = keySearch;
    }

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return '$listRmoocs?$queryString';
  }

  /// Build URL cho assign rmooc
  static String getAssignRmoocUrl(String orderId, int rmoocId) {
    return '$assignTruck?orderID=$orderId&rmoocID=$rmoocId';
  }

  /// Build full URL cho User Detail
  static String getUserDetailUrl(String username) {
    return '$userDetail?username=$username';
  }

  // Build URL with search for Driver
  static String getDriverOrdersUrl({
    String? searchKey,
    int? status,
    String order = 'desc',
    String sortBy = 'id',
    int pageSize = 13,
    int pageNumber = 1,
  }) {
    final params = <String, String>{
      'order': order,
      'sortBy': sortBy,
      'pageSize': pageSize.toString(),
      'pageNumber': pageNumber.toString(),
    };

    if (searchKey != null && searchKey.isNotEmpty) {
      params['searchKey'] = searchKey;
    }

    if (status != null) {
      params['status'] = status.toString();
    }

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return '$driverOrders?$queryString';
  }

  // Build URL with search for Operator
  static String getOperatorOrdersUrl({
    String? searchKey,
    int? status,
    String order = 'asc',
    String sortBy = 'id',
    int pageSize = 30,
    int pageNumber = 1,
    String? fromDate,
    String? toDate,
  }) {
    final params = <String, String>{
      'order': order,
      'sortBy': sortBy,
      'pageSize': pageSize.toString(),
      'pageNumber': pageNumber.toString(),
    };

    if (searchKey != null && searchKey.isNotEmpty) {
      params['searchKey'] = searchKey;
    }

    if (status != null) {
      params['status'] = status.toString();
    }

    if (fromDate != null) {
      params['fromDate'] = fromDate;
    }

    if (toDate != null) {
      params['toDate'] = toDate;
    }

    final queryString = params.entries
        .map((e) => '${e.key}=${Uri.encodeComponent(e.value)}')
        .join('&');

    return '$operatorOrders?$queryString';
  }
}
