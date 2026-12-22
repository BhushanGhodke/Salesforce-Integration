@RestResource(urlMapping='/v1/ContactController/')
global with sharing class ContactController {
 
    @httpGet
    global static List<Contact>  getContactList(){
        return [SELECT Id, Name, Email, Phone FROM Contact LIMIT 10];
    }

    @httpPost
    global static ResponseWrapper createData(Account accountRecord, Contact contactRecord){
        System.debug(System.LoggingLevel.DEBUG, accountRecord);
        System.debug(System.LoggingLevel.DEBUG, contactRecord);

        List<Contact> existingContact = [SELECT Id,FirstName, Email, LastName, Account.Name FROM Contact WHERE Email=: contactRecord.Email];
        ResponseWrapper wrapper = new ResponseWrapper();
        if(existingContact?.size()>0){
            contactRecord=existingContact.get(0);
            wrapper.contactRecord=contactRecord;
            wrapper.accountRecord=accountRecord;
            wrapper.message='Contact Alreay Existing';
            wrapper.status='Existing'; 
        }else{
            insert accountRecord;
            contactRecord.AccountId= accountRecord.Id;
            insert contactRecord;
              wrapper.contactRecord=contactRecord;
            wrapper.accountRecord=accountRecord;
            wrapper.message='Contact Inserted';
            wrapper.status='NEW'; 
        }
        return wrapper;
    }

    global class ResponseWrapper{
        global Account accountRecord;
        global Contact contactRecord;
        global String status; 
        global String message;
    }
 }