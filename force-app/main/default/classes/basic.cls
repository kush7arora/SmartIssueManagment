public class basic {
    public static void showInfo(){
        String hello='KUSH';
        Integer age= 21;
        System.debug(hello);
        System.debug(age);
        Integer marks=45;
        if(marks>40){
            System.debug('pass');
        }
        else{
            System.debug('fail');
        }
        
        for(Integer i=0;i<=5;i++){
            System.debug(i);
        }
        List<String>cities=new List<String>();
        
        cities.add('Delhi');
        cities.add('Mumbai');
        cities.add('Pune');
        System.debug(cities[0]);
        for(String c:cities){
            System.debug(c);
        }
        Account acc=new Account();
        acc.Name='Tech Corp';
        acc.Industry='IT';
        insert acc;
        
        System.debug(acc.Id);
        System.debug(acc.name);
        
        List<Account>fetch=[SELECT ID,NAME,INDUSTRY FROM ACCOUNT LIMIT 10];
        fetch[4].Industry='IT';
        System.debug(fetch[4].Industry);
        update fetch[4];
        
        
        Set<String>st=new Set<String>();
        st.add('delhi');
        st.add('delhi');
        st.add('Mumbai');
        for(String c:st){
            System.debug(c);
        }
        Map<Integer,String>mp=new Map<Integer,String>();
        mp.put(101, 'Kush');
		mp.put(102, 'Rahul');
        String ans=mp.get(101);
        System.debug(ans);
    }
    
    
    
    
}