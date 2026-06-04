public class OverdueIssueWrapper {

    @AuraEnabled
    public String issueName;

    @AuraEnabled
    public String priority;

    @AuraEnabled
    public Date dueDate;

    @AuraEnabled
    public Integer daysOverdue;
}