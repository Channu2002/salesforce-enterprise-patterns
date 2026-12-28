public class AccountSyncEventPublisher
{
    public static void publishSyncEvents(List<Account> accounts)
    {
        if( accounts == null || accounts.isEmpty())
        {
            return ;
        }

        List<Account_Sync__e> events = new List<Account_Sync__e>();
        
            for(Account acc : accounts)
            {
                events.add(new Account_Sync__e(Account_Id__c = acc.Id, Event_Type__c = 'CREATED'));
            }
        
        List<Database.SaveResult> results = EventBus.publish(events);
        for(Database.SaveResult sr : results)
        {
            if(!sr.isSuccess())
            {
                for(Database.Error err : sr.getErrors())
                {
                    System.debug('Publish Failed : ' + err.getMessage());
                }
            }
        }
        
}
}
