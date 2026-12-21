@RestResource(urlMapping='/v1/ContactController/')
global with sharing class ContactController {
 
    @httpGet
    global static List<Contact>  getContactList(){
        return [SELECT Id, Name, Email, Phone FROM Contact LIMIT 10];
    }
 }