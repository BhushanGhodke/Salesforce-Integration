public with sharing class FreeCurrencyApiConverter {

    public static void getUpdatedCurrencyRates(String countryCode){


        String apikey= System.Label.freeCureencyApiKey;
        String url ='https://api.freecurrencyapi.com/v1/latest?base_currency=USD&currencies='+countryCode;
        HttpRequest request = new HttpRequest();
        request.setEndpoint(url);
        request.setMethod('GET');
        request.setHeader('apikey', apikey);

        Http httpReq= new Http();
        try {
            HttpResponse response= httpReq.send(request);
            if(response.getStatusCode()==200 || response.getStatusCode()==201){
               // process logic
            }else{
               //error 
            }
        } catch (CalloutException ex) {
            System.debug('Line Number '+ ex.getLineNumber());
            System.debug('Cause '+ ex.getCause());
            System.debug('Message '+ex.getMessage());
            System.debug('StackTraceString '+ ex.getStackTraceString());
            System.debug('TypeName '+ex.getTypeName());
        }catch(Exception ex){
            System.debug('Line Number '+ ex.getLineNumber());
            System.debug('Cause '+ ex.getCause());
            System.debug('Message '+ex.getMessage());
            System.debug('StackTraceString '+ ex.getStackTraceString());
            System.debug('TypeName '+ex.getTypeName());
        }
        System.debug(response.getStatusCode());
        System.debug(response.getBody());

    }

}