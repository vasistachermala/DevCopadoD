public class Errordemo {
      public static void methoderror() {
        for(Integer i = 0; i < 150; i++) {
            List<Account> accs = [SELECT Id, Name FROM Account];
            System.debug(accs);
        }
    }
}