public with sharing class PS_CurrencyAPIService {
   
    public static void getExchangeRate(){
        //1. prepare request
        HttpRequest request = new HttpRequest();
        request.setEndpoint('https://open.er-api.com/v6/latest/USD');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('Accept', 'application/json');
        request.setMethod('GET');
         //2. Send the request
        Http http = new Http();  
        try{ 
        HttpResponse response= http.send(request);
        //3. Print the information
        String responseBody= response.getBody();
        Integer statusCode = response.getStatusCode();
        String status= response.getStatus();
        System.System.debug('The response from currency API--> '+responseBody);
        System.System.debug('The response from currency API--> '+status);
        System.System.debug('The response from currency API--> '+statusCode);
        }catch(System.CalloutException calloutEx){
            System.debug(calloutEx.getMessage());
        }catch(System.Exception e){
            e.getMessage();
        }
    }
}