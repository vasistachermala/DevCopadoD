public with sharing class updateBatch implements Database.Batchable<SObject>  {
    public Database.QueryLocator start(Database.BatchableContext bc){
        return   Database.getQueryLocator('Select id,name,Industry from Account Where Industry=Null');

    }
    public void execute(Database.BatchableContext bc,List<Account> scope){
        system.debug('Data Fetched'+ scope);
        for(Account acc: scope){
            acc.Industry='Technology';
        }
        update scope;


    }
    public void finish(Database.BatchableContext bc){
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        mail.setToAddresses(new String[] {'vasichermala07@gmail.com'});
        // mail.setReplyTo('vasistachermala07@gmail.com');
        // mail.setSenderDisplayName('Batch Processing');
        mail.setSubject('Batch Process Completed');
        mail.setPlainTextBody('Batch Process has completed');
        Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });


    

    }
}