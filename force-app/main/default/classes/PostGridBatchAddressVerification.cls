public with sharing class PostGridBatchAddressVerification implements Database.Batchable<sObject>, Database.AllowsCallouts{

    public Database.QueryLocator start(Database.BatchableContext batchContext){
        return Database.getQueryLocator('''
           SELECT  Id, Name, BillingStreet, BillingCity, BillingState, BillingPostalCode, 
                    BillingCountry, BillingStateCode, BillingCountryCode, ShippingStreet, ShippingCity, ShippingState, ShippingPostalCode, ShippingCountry, ShippingStateCode, ShippingCountryCode 
            FROM Account 
            WHERE CreatedDate = TODAY
            AND (AddressVerificationStatus__c= 'FAILED' OR AddressVerificationStatus__c= NULL)  
        ''');
    }

    public void execute(Database.BatchableContext batchContext, List<Account> accountList){
        List<AddressRequest.Addresses> addresses= new List<AddressRequest.Addresses> ();
        for(Account acc:accountList){
            AddressRequest.Addresses address = new AddressRequest.Addresses();
            address.line1=acc.BillingStreet;
            address.city=acc.BillingCity;
            address.country=acc.BillingCountryCode;
            address.postalOrZip=acc.BillingPostalCode;
            address.provinceOrState=acc.BillingStateCode;
            addresses.add(address);
        }
        AddressRequest requestBody= new AddressRequest();
        requestBody.addresses=addresses;

        HttpRequest request= new HttpRequest();
        request.setEndpoint('https://api.postgrid.com/v1/addver/verifications/batch');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json');
        request.setHeader('x-api-key', System.Label.PostGridAPiKey);
        System.debug(System.JSON.serializePretty(requestBody));
        request.setBody(System.JSON.serializePretty(requestBody));   
        HttpResponse response= new HttpResponse();
        Http http = new Http();
        try{
            response= http.send(request);
            Integer statusCode = response.getStatusCode();
            String responseBody = response.getBody();
            System.debug('Response Body '+responseBody);
            if(statusCode==200 || statusCode==201){
                AddressBatchWrapper wrapper= (AddressBatchWrapper)System.JSON.deserialize(responseBody, AddressBatchWrapper.class);
                List<AddressBatchWrapper.Results> results = wrapper.data?.results;
                for(Integer i=0;i<results.size();i++){
                    AddressBatchWrapper.Results result =results.get(i);
                    Account acc= accountList.get(i);
                    acc.AddressVerificationStatus__c= result?.verifiedAddress?.status?.toUpperCase();
                    acc.BillingCity=result?.verifiedAddress?.city;
                } 
                update accountList;
            }else{

            }
        }catch(CalloutException ex){
            System.debug(ex.getMessage());
        }catch(Exception ex){
            System.debug(ex.getMessage());
        }
    }

    public void finish (Database.BatchableContext batchContext){

    }
}