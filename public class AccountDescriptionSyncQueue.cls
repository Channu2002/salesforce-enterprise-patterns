public class AccountDescriptionSyncQueueable implements Queueable
{
    private List<Account> accountsToSync;

    public AccountDescriptionSyncQueueable(List<Account> accounts)
    {
        this.accountsToSync = Accounts;

    }
     public void execute(QueueableContext context)
     {
        if(accountsToSync == null ||  accountsToSync.isEmpty())
        {
            return;
        }

          List<Account> accsToUpdate = new List<Account>();
          for(Account acc : accountsToSync)
          {
              accsToUpdate.add( new Account(Id = acc.Id,Description = 'Synced via Async Queue'));
          }

            if(!accsToUpdate.isEmpty())
          {
            update accsToUpdate;
          }
     }
        
}
