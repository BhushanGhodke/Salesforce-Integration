public with sharing class PostGridAddressVerification {
   
    public static void veifyStructuredAddress(){
        HttpRequest request = new HttpRequest();
        request.setMethod('POST');
        request.setEndPoint('https://api.postgrid.com/v1/addver/verifications?includeDetails=false&geocode=true');
        request.setHeader('Content-Type', 'application/x-www-form-urlencoded');
        request.setHeader('x-api-key',System.Label.PostGridAPiKey);
        String requestBody=
                 'address[line1]='+ '251 E 13th St' +
                 '&address[line2]='+ '' + 
                 '&address[city]=' + 'new york city' + 
                 '&address[provinceOrState]='+ 'ny' +
                 '&address[postalOrZip]=' +'' + 
                 '&address[country]=' + 'us' + 
                 '&address[recipient]=' + 'Milk Bar';  

        request.setBody(requestBody);
        Http http = new Http();
        try{
        HttpResponse response= http.send(request);
         Integer statusCode =response.getStatusCode();
         String responseBody=response.getBody();
         if(statusCode==200 || statusCode==201){
            System.debug(responseBody);
         }else{
            System.debug(responseBody);
         }
        }catch(CalloutException ex){
            System.debug('Error Message '+ex.getMessage());
        }catch(Exception ex){
            System.debug('Error Message '+ex.getMessage());
        }

    }
}