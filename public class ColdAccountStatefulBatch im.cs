public class ColdAccountStatefulBatch implements Database.Batchable<sObject>, Database.Stateful
{
    private Integer totalUpdated = 0;

    public  Database.QueryLocator start(Database.BatchableContext bc)
    {
      return  Database.getQueryLocator([SELECT Id,Name,Description FROM
                                        Account WHERE Rating = 'Cold']);


    }


    public void execute(Database.BatchableContext bc,List<Account> scope)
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
        totalUpdated += scope.size();
    }

    public void finish(Database.BatchableContaxt  bc)
    {
        System.debug('Total Cold Accounts Updated: ' + totalUpdated);
    }
}
