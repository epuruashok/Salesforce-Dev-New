trigger AccountTrigger on Account (before insert, before update, before delete, after insert, after update, after delete, after undelete) {
    //adding changes for Ashok
    switch on trigger.operationType{
        when AFTER_INSERT{
            AccountHelper.createChildContacts(trigger.new);
        }
    }
}