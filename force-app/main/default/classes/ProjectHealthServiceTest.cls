@isTest
public class ProjectHealthServiceTest {

    @isTest
    static void testProjectCompletionPercentage(){
		Project__c project = new Project__c(
           Name='IOT update',
           status__c='in Progress',
            start_date__c=Date.newInstance(2026,6,3),
            priority__c='Medium'        
        );
        insert project;
        Issue__c issue1=new Issue__c(
        	Name='version 1',
            Project__c=project.ID,
            status__c='Open',
            priority__c='High',
            category__c='Bug'
        );
        Issue__c issue2=new Issue__c(
        	Name='version 2',
            Project__c=project.ID,
            status__c='Closed',
            priority__c='High',
            actual_hour__c=4,
            category__c='Bug'
        );
        Test.startTest();
        insert issue1;
        insert issue2;
        Test.stopTest();
        Project__c updatedProject=[SELECT project_completion_percentage__c FROM Project__c WHERE ID=:project.ID];
        System.assertEquals(50.0 ,updatedProject.project_completion_percentage__c);
    }

}