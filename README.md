# Smart Issue Tracker

## Overview

Smart Issue Tracker is a Salesforce-based project and issue management system built using Apex, Lightning Web Components (LWC), SOQL, Triggers, Reports, and Dashboards.

The application helps teams manage projects, track issues, monitor project health, and identify operational risks through automated backend workflows and dashboard components.

---

# Features

## Project Management

* Create and manage projects
* Track project status and priority
* Monitor completion percentage
* Automatic project health calculation

## Issue Tracking

* Create and assign issues
* Track priorities and deadlines
* Link issues to projects
* Monitor issue progress

## Automated Project Health Calculation

* Trigger-based backend logic
* Dynamic calculation of:

  * Open Issues
  * Closed Issues
  * Total Issues
  * Completion Percentage

## Email Alert System

* Automatic email notifications for critical projects
* Triggered when project completion falls below threshold

## Overdue Issue Monitoring

* LWC dashboard component displaying overdue issues
* Shows:

  * Issue Name
  * Priority
  * Due Date
  * Days Overdue

## Reports & Dashboards

* Project health reports
* Issue tracking dashboards
* Operational visibility for project monitoring

---

# Technologies Used

* Salesforce Apex
* Lightning Web Components (LWC)
* SOQL
* Apex Triggers
* Salesforce Reports & Dashboards
* VS Code + Salesforce CLI

---

# Architecture

## Backend

* Apex Services
* Apex Controllers
* Trigger-based automation
* Wrapper classes for LWC communication

## Frontend

* Lightning Web Components
* Reactive wire service
* Dashboard cards and monitoring UI

---

# Key Components

## Apex Classes

* ProjectHealthService
* ProjectNotificationService
* OverdueIssueController
* ProjectHealthController

## Triggers

* IssueTrigger

## LWC Components

* projectHealthDashboard
* overdueIssueCard

---

# Future Enhancements

* Agentforce AI integration
* AI-generated project summaries
* Predictive risk analysis
* Smart issue recommendations
* Automated escalation workflows

---

# Author

Kush Arora
