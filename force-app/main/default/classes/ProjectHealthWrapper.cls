public class ProjectHealthWrapper {

    @AuraEnabled
    public Id projectId;

    @AuraEnabled
    public String projectName;

    @AuraEnabled
    public Decimal completionPercentage;

    @AuraEnabled
    public Decimal totalIssues;

    @AuraEnabled
    public Decimal openIssues;

    @AuraEnabled
    public String status;

    @AuraEnabled
    public String healthLabel;

    @AuraEnabled
    public String healthClass;

}