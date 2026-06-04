public class IssueTriggerHandler {

    public static void handleAfterInsertOrUpdate(
        List<Issue__c> issueList
    ){

        Set<Id> projectIds = new Set<Id>();

        for(Issue__c issue : issueList){

            if(issue.Project__c != null){
                projectIds.add(issue.Project__c);
            }
        }

        if(projectIds.isEmpty()){
            return;
        }

        List<Project__c> projectsToUpdate =
            ProjectHealthService.calculateProjectHealth(projectIds);

        update projectsToUpdate;

        for(Project__c project : projectsToUpdate){

            if(
                project.project_completion_percentage__c < 20
            ){
                ProjectNotificationService.sendCriticalProjectAlert(project);
            }
        }
    }
}