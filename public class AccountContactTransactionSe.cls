public class AccountContactTransactionService
{
    public static Boolean createAccountWithContact(String accName, String contactLastName)
    {
        Savepoint sp = Database.setSavepoint();

        try
        {
            Account acc = new Account(Name = accName);
            Insert acc;

            Contact con = new Contact(LastName = contactLastName,AccountId = acc.Id);
              Insert con;
            return true;

        }

        catch(DmlException e)
        {
            Database.rollback(sp);
            System.debug('Transaction rolled back: ' + e.getMessage());
            return false;
        }
    }
}
