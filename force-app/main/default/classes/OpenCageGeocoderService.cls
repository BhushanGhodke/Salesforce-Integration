public with sharing class OpenCageGeocoderService {
    
    public static void reverseGeoCoding(String accountId){

      Account accRecord=[SELECT Id, Location__Latitude__s, Location__Longitude__s 
                                FROM Account WHERE Id=:accountId AND Location__Latitude__s!=null AND Location__Longitude__s!=null LIMIT 1];

       String queryParams=accRecord.Location__Latitude__s+','+accRecord.Location__Longitude__s; 
       System.debug(queryParams);                        
      HttpRequest request= new HttpRequest();
      request.setEndpoint(System.Label.OPENCAGE_API_URL+'?key='+System.Label.OPENCAGE_API_KEY+'&q='+queryParams+'&pretty=1');
      request.setHeader('Content-Type', 'application/json');
      request.setHeader('Accept', 'application/json');
      request.setMethod('GET');
      
      Http http = new Http();
      try {
        HttpResponse response= http.send(request);
        String responseBody = response.getBody();
        Integer statusCode=response.getStatusCode();
        if(statusCode==200){
            OpenCageReverseResponseWrapper wrapper=(OpenCageReverseResponseWrapper)JSON.deserialize(responseBody, OpenCageReverseResponseWrapper.class);
            System.debug(wrapper);
            if(wrapper?.results?.size()>0){
                OpenCageReverseResponseWrapper.results rslt= wrapper.results.get(0);
                //update account record
                accRecord.BillingStreet= rslt?.components?.road;
                accRecord.BillingCity=rslt?.components?.city;
                accRecord.BillingCountry=rslt?.components?.country;
                accRecord.BillingPostalCode=rslt?.components?.postcode;
               // accRecord.BillingState=rslt?.components?.state;
                update accRecord;
            }
        }else{
             
        }
      
    } catch (Exception ex) {
          System.debug(ex.getMessage());
      }
    }

}