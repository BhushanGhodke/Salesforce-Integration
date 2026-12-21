@RestResource(urlMapping='/v1/AccountController/*')
global with sharing class AccountController {

    @HttpGet
    global static List<Account>  getAccountList(){
        return [SELECT Id, Name, Type, Industry FROM Account LIMIT 10];
    }

   /* @HttpGet  // only one GET method in Class
    global static Account getAccountById(String id){ // httpGet Method Does not support parameter
        return [SELECT Id, Name FROM Account WHERE id =:id];
    }*/

}