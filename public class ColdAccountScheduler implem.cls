public class ColdAccountScheduler implements Schedulable
{
    public void execute(SchedulableContext sc)
    {
        Database.executeBatch(new ColdAccountBatch(),200);
        
        
    }
}
//System.schedule('Nightly Cold Account Batch','0 0 0 * * ?',new ColdAccountScheduler());
