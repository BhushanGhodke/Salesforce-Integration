@RestResource(urlMapping='/v1/AccountController/*')
global with sharing class AccountController {

/*  Method for Get All Account From Salesforce    
@HttpGet
    global static List<Account>  getAccountList(){
        RestRequest req= RestContext.request;
        System.debug(System.JSON.serializePretty(req));

        RestResponse res= RestContext.response;
        System.debug(System.JSON.serializePretty(res));
        return [SELECT Id, Name, Type, Industry FROM Account LIMIT 10];
    }
*/

// Method for Get Account Record by AccountId

@HttpGet
    global static Account  getAccountList(){
        RestRequest req= RestContext.request;
        System.debug(System.JSON.serializePretty(req));

        RestResponse res= RestContext.response;
        System.debug(System.JSON.serializePretty(res));
        String accountId= req.requestURI.substringAfterLast('/');
        Account accRecord =[SELECT Id, Name, Rating, Phone, Industry, BillingAddress, ShippingAddress FROM Account WHERE Id=:accountId ];
        return accRecord;
    }

   /* @HttpGet  // only one GET method in Class
    global static Account getAccountById(String id){ // httpGet Method Does not support parameter
        return [SELECT Id, Name FROM Account WHERE id =:id];
    }*/

    @httpPost
    global static Account createAccount(){
        RestRequest  req= RestContext.request;
        System.debug(JSON.serializePretty(req));

        String reqBody=req.requestBody?.toString();
        System.debug(reqBody);
        Map<String,Object> accountMap= (Map<String,Object>) JSON.deserializeUntyped(reqBody);

        RestResponse res= RestContext.response;
        System.debug(JSON.serialize(res));

        Account accRecord = new Account();
        accRecord.Name=(String)accountMap.get('name');
        accRecord.Rating=(String)accountMap.get('rating');
        accRecord.Phone=(String)accountMap.get('phone');
        insert accRecord;
        System.debug(accRecord);
        System.debug(accRecord.Id);
        return accRecord;
    }

    @httpDelete
    global static void deleteRecord(){
        RestRequest req= RestContext.request;
       String accountId= req.requestURI.substringAfterLast('/');
       Database.delete(accountId);
    }

    @httpPatch
    global static Account updateAccount(){
        RestRequest req= RestContext.request;
        String accountId = req.requestURI.substringAfterLast('/');
        String request= req.requestBody.toString();
        Map<String,Object> responseMap= (Map<String,Object>)JSON.deserializeUntyped(request);
        //Name, Industry, Rating
        Account accToUpdate = new Account(Id=accountId);
        accToUpdate.Name=(String)responseMap.get('accountName');
        accToUpdate.Industry=(String)responseMap.get('industry');
        accToUpdate.Rating=(String)responseMap.get('rating');
        accToUpdate.Phone=(String)responseMap.get('phone'); 
        Database.update(accToUpdate);
        return accToUpdate;
    }

    public class AccountWrapper{
        public String id;
        public String name;
        public BillingAddress billingAddress;
        public ShippingAddress shippingAddress;
    }

    public class BillingAddress{
        public String city;

    }

    public class ShippingAddress{
        public String city;
    }

}