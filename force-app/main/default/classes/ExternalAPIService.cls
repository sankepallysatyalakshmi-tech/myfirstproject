public with sharing class ExternalAPIService {
    public static String getAccountAddresses(String searchAddress) {
        Http http = new Http();
        HttpRequest request = new HttpRequest();
        HttpResponse response = new HttpResponse();
        String responseBody = '';

        // Make HTTP callout to external system's API
        request.setEndpoint('https://api.api-ninjas.com/v1/account?address=' + EncodingUtil.urlEncode(searchAddress, 'UTF-8'));
        request.setMethod('GET');
        
        try {
            response = http.send(request);
            responseBody = response.getBody();
            Integer statusCode = response.getStatusCode();
            
            // Handle response based on status code
            if (statusCode == 200) {
                // Success
                return responseBody;
            } else {
                // Handle other status codes (e.g., 400, 500)
                System.debug('HTTP Error: ' + response.getStatus());
            }
        } catch (Exception e) {
            // Handle any exceptions
            System.debug('Exception occurred: ' + e.getMessage());
        }
        return responseBody;
    }
}