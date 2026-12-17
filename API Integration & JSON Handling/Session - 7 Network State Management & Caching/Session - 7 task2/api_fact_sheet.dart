String statusMeaning(int code) {
  switch (code) {
    case 200:
      return 'Success';
    case 401:
      return 'Unauthorized';
    case 404:
      return 'Not Found';
    case 500:
      return 'Server Error';
    default:
      return 'Unknown Status';
  }
}

List<Map<String, dynamic>> apiCalls = [
  {
    'method': 'GET',
    'url': 'https://dummyjson.com/products/1',
    'host': 'dummyjson.com',
    'path': '/products/1',
    'status': 200,
    'contentType': 'application/json',
    'description': 'Get single product',
  },
  {
    'method': 'GET',
    'url': 'https://dummyjson.com/products/99999',
    'host': 'dummyjson.com',
    'path': '/products/99999',
    'status': 404,
    'contentType': 'application/json',
    'description': 'Product not found',
  },
  {
    'method': 'GET',
    'url': 'https://dummyjson.com/http/401',
    'host': 'dummyjson.com',
    'path': '/http/401',
    'status': 401,
    'contentType': 'application/json',
    'description': 'Unauthorized request',
  },
];
