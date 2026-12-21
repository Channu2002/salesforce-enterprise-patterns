@RestResource(urlMapping='/Accounts/*')
global with sharing class AccountRestService
{
    @HttpGet 
    global static Account getAccountsById()
    {
        RestRequest req = RestContext.request;
    String accId  = req.requestURI.substring(req.requestURI.lastIndexOf('/') + 1);

        List<Account> accList = [SELECT Id,Name,Rating FROM Account WHERE Id =:accId LIMIT 1];

       if(accList.isEmpty())
        {
            RestContext.response.statusCode = 404;
            return null;
        }
        
        else
        {
            return accList[0];
        }
    }
}
