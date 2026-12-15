public class OpportunityValidationService
{
    public class InvalidAmountException extends Exception {}

    public static void validateAndInsert(List<Opportunity> oppsToInsert)
    {

        if(oppsToInsert == null || oppsToInsert.isEmpty())
        {
            return ;
        }

            for(Opportunity opp : oppsToInsert)
            {
               if( opp.Amount == null || opp.Amount <=0)
               {
                  throw new InvalidAmountException('Amount should be greater than 0');
               }
            }

            try {
                  insert oppsToInsert;
               }

               catch(DmlException e)
               {
                    throw new InvalidAmountException('Insert failed : ' + e.getMessage());
               }
    }
    
}
