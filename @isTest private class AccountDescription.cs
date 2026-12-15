@isTest private class AccountDescriptionSyncQueueableTest
{
    @isTest  static void testDescriptionSync()
    {
        Account acc = new Account(Name = 'Test Corp');
        insert acc;

        Test.startTest();
        System.enqueueJob(new AccountDescriptionSyncQueueable(new List<Account>{acc}));
        Test.stopTest();

        Account updatedAcc = [SELECT Id,Description FROM Account WHERE Id =: acc.Id];
        System.assertEquals('Synced via Async Queue', updatedAcc.Description,'Description should match');
    }
}
