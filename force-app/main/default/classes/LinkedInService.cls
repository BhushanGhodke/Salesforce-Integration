public with sharing class LinkedInService {
 
    public static void userInfo(){
        HttpRequest request= new HttpRequest();
        request.setEndpoint('callout:LinkedIn'+'/v2/userinfo');
        request.setMethod('GET');
        request.setHeader('Content-Type', 'application/json');
        HttpResponse response= new HttpResponse();
        Http ht= new Http();
        try{
            response= ht.send(request);
            System.debug(response.getBody());
        }catch(System.CalloutException ex){
            System.debug(ex);
        }catch(System.Exception ex){
            System.debug(ex);
        }

    }

    public static void createPost(){
        HttpRequest request= new HttpRequest();
        request.setEndpoint('callout:LinkedIn'+'/v2/ugcPosts');
        request.setMethod('POST');
        request.setHeader('Content-Type','application/json');
        Map<String,Object> subMap= new Map<String,Object>{
            'linkedin_sub'=>System.Label.LinkedInSubject
        };

        String requestBody='''
            {
                "author": "urn:li:person:${linkedin_sub}",
                "lifecycleState": "PUBLISHED",
                "specificContent": {
                    "com.linkedin.ugc.ShareContent": {
                        "shareCommentary": {
                            "text": "🚀 Successfully Completed LinkedIn Integration!\n\nExcited to share that I have successfully implemented LinkedIn Integration using OAuth 2.0 authentication.\n\nDuring this hands-on implementation, I explored and learned:\n\n🔹 OAuth 2.0 Authentication Flow\n🔹 Client ID and Client Secret Configuration\n🔹 Authorization Code Grant Type\n🔹 Access Token Generation\n🔹 REST API Integration\n🔹 Secure Authentication and Data Exchange\n\nThis practical experience helped me understand how third-party applications communicate securely using OAuth 2.0.\n\nEvery hands-on project brings a new learning opportunity and helps me grow technically.\n\nLooking forward to exploring more integrations and learning new technologies! 🚀\n\n#LinkedInIntegration #OAuth2 #APIIntegration #RESTAPI #Authentication #Authorization #Postman #LearningJourney #ContinuousLearning "
                        },
                        "shareMediaCategory": "ARTICLE"
                    }
                },
                "visibility": {
                    "com.linkedin.ugc.MemberNetworkVisibility": "PUBLIC"
                }
            }
        '''.template(subMap); 

        System.debug(requestBody.trim());
        request.setBody(requestBody.trim());

        HttpResponse response = new HttpResponse();
        Http ht= new Http();
        try{
            response= ht.send(request);
            System.debug(response.getBody());
            System.debug(response.getBodyDocument());
        }catch(System.CalloutException ex){
            System.debug(ex.getMessage());
        }catch(System.Exception ex){
            System.debug(ex.getMessage());
        }

    }
}