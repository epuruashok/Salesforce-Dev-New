public with sharing class AccountHelper {
    // this method will create child contacts for the newly created Accounts.
    //Changes are made for Ashok
    public static void createChildContacts(List<Account> accList){
        List<Contact> conList = new List<Contact>();
        for(Account accRec : accList){
            Contact conRec = new Contact();
            conRec.LastName = accRec.Name;
            conRec.Phone = accRec.Phone;
            conRec.Description = accRec.Description;
            conRec.AccountId = accRec.Id;
            conList.add(conRec);
        }
        if(!conList.isEmpty()){
            insert conList;
        }
    }
}