String statusMeaning(int code) {
  switch (code) {
    case 200:
      return 'OK - Request Successful';

    case 401:
      return 'Unauthorized - Authentication Required';

    case 404:
      return 'Not Found - Resource Does Not Exist';

    case 500:
      return 'Internal Server Error';

    default:
      return 'Unknown Status Code';
  }
}

// Top-level List containing three API calls
List<Map<String, dynamic>> apiCalls = [
  {
    'Request': {
      'Method': 'GET',
      'Full URL': 'https://dummyjson.com/products/1',
      'Host': 'dummyjson.com',
      'Path': '/products/1',
    },
    'Response': {
      'Status Code': 200,
      'Content Type': 'application/json',
      'ID': 1,
      'Title': 'Essence Mascara Lash Princess',
      'Price': 9.99,
      'Category': 'beauty',
    },
  },
  {
    'Request': {
      'Method': 'GET',
      'Full URL': 'https://dummyjson.com/products/99999',
      'Host': 'dummyjson.com',
      'Path': '/products/99999',
    },
    'Response': {
      'Status Code': 404,
      'Content Type': 'application/json',
      'Message': 'Product not found',
    },
  },
  {
    'Request': {
      'Method': 'GET',
      'Full URL': 'https://dummyjson.com/http/401',
      'Host': 'dummyjson.com',
      'Path': '/http/401',
    },
    'Response': {
      'Status Code': 401,
      'Content Type': 'application/json',
      'Message': 'Unauthorized',
    },
  },
];

void main() {
  print('================================================');
  print('                 API FACT SHEET');
  print('================================================');

  for (int i = 0; i < apiCalls.length; i++) {
    print('\nAPI CALL ${i + 1}');
    print('------------------------------------------------');

    // Request details
    print('\nREQUEST');

    apiCalls[i]['Request'].forEach((key, value) {
      print('${key.padRight(18)} : $value');
    });

    // Response details
    print('\nRESPONSE');

    apiCalls[i]['Response'].forEach((key, value) {
      print('${key.padRight(18)} : $value');
    });

    // Status code meaning
    int code = apiCalls[i]['Response']['Status Code'];

    print(
      '${'Status Meaning'.padRight(18)} : ${statusMeaning(code)}',
    );
  }

  print('\n================================================');
}
