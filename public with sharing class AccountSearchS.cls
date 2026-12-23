public with sharing class AccountSearchService
{
    public static List<Account> searchAccountsByName(String searchKey)
    {
          if(String.isBlank(searchKey))
          {
            return new List<Account>();
          }

          String safeKey = String.escapeSingleQuotes(searchKey);
          String query = 'SELECT Id,Name,rating FROM Account WHERE Name LIKE \'%' + safeKey +  '%\'  WITH USER_MODE';

          return Database.query(query);
    }

}
