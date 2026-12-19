public class AccountRatingAction
{
    @InvocableMethod(label='Get Account Ratings')
    
        public static List<String> getRatings(List<Id> accountIds)
        {
            List<String> results  = new List<String>();

            if(accountIds == null || accountIds.isEmpty())
            {
                return results;
            }

            Map<Id,Account> accMap = new Map<Id,Account>([SELECT Id,Rating FROM Account WHERE Id IN :accountIds]);

            for(Id accId : accountIds)
            {
                Account acc = accMap.get(accId);
                if(acc !=null && acc.Rating !=null)
                {
                   results.add(acc.Rating);
                }

                else
                {
                    results.add('Unknown');
                }
            }

            return results ;
        }
    
}
