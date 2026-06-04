trigger IssueTrigger on Issue__c (after Insert,after update,after delete ,after undelete) {
	
    Set<ID>projectIds=new Set<ID>();
    if(Trigger.isInsert||Trigger.isUpdate||Trigger.isUndelete){
        for(Issue__c issue:Trigger.new){
            if(issue.Project__c!=NULL){
                projectIds.add(issue.Project__c);
            }
        }
    }
    if(Trigger.isDelete){
        for(Issue__c issue:Trigger.old){
            if(issue.Project__c!=NULL){
                projectIds.add(issue.Project__c);
            }
        }
    }
    if(!projectIds.isEmpty()){

        ProjectHealthService.updateProjectHealth(projectIds);
    
        List<Project__c> projects = [
    
            SELECT Id,
                   Name,
                   status__c,
                   open_issues__c,
                   project_completion_percentage__c
    
            FROM Project__c
    
            WHERE Id IN :projectIds
        ];
    
        for(Project__c project : projects){
    
            if(
                project.project_completion_percentage__c < 20
            ){
    
                ProjectNotificationService.sendCriticalProjectAlert(project);
            }
        }
    }
    
    
}