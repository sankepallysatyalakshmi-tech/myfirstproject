@isTest
private class Example1_Test {
    @isTest
    static void testme(){
        Account a1=new Account(name='aaa',Industry='Banking',annualRevenue=100000);
        Account a2=new Account(name='bbb',Industry='Energy',annualRevenue=50000);
        try{
            insert a1;
            insert a2;
        }catch(Exception e){
            System.debug(e);
        }
        Account acc1=[select id,annualRevenue from Account where id=:a1.id];
        System.assertEquals(acc1.AnnualRevenue,100000);
        Account acc2=[select id ,annualRevenue from Account where id=:a2.id];
        System.assertEquals(acc2.AnnualRevenue,50000);
    }
}