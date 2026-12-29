public with sharing class AccountSecurityService
{
    public static List<Account> getSafeAccounts(List<Account> rawAccounts)
    {
        if(rawAccounts == null || rawAccounts.isEmpty())
        {
            return new List<Account>();
        }

        SObjectAccessDecision decision = Security.stripInaccessible(AccessType.READABLE,rawAccounts);

        if(!decision.getRemovedFields().isEmpty())
        {
                System.debug('Stripped fields : ' + decision.getRemovedFields());
        }

        return (List<Account>) decision.getRecords();
    }
}