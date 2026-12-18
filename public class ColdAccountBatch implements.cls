public class ColdAccountBatch implements Database.Batchable<sObject>
{
    public Database.QueryLocator start(Database.BatchableContext bc)
    {
        return  Database.getQueryLocator([SELECT Id,Name,Description FROM Account 
                                           WHERE Rating = 'Cold']);
    }

    public void execute(Database.BatchableContext bc, List<Account> scope)
    {
        if(scope == null || scope.isEmpty())
        {
            return;
        }

        for(Account acc :scope)
        {
            acc.Description = 'Marked Cold by Nightly Batch';
        }

        update scope;
    }

    public void finish(Database.BatchableContext bc)
    {
        System.debug('ColdAccountBatch completed!');
    }
}
