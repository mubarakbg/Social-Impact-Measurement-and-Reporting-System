# Social Impact Measurement and Reporting System

A comprehensive blockchain-based system for tracking, measuring, and reporting social impact outcomes using Clarity smart contracts on the Stacks blockchain.

## Overview

This system provides a transparent, immutable framework for managing social impact programs, tracking funding allocation, measuring effectiveness, and coordinating stakeholder feedback. It enables evidence-based decision making and resource optimization for social impact initiatives.

## Core Components

### 1. Impact Registry (`impact-registry.clar`)
- Central registry for all impact programs and initiatives
- Program registration, status management, and metadata storage
- Coordinator assignment and program lifecycle management

### 2. Outcome Tracker (`outcome-tracker.clar`)
- Tracks measurable outcomes and key performance indicators
- Records baseline measurements and progress updates
- Supports multiple outcome types and measurement methodologies

### 3. Funding Monitor (`funding-monitor.clar`)
- Monitors funding allocation and disbursement
- Tracks budget utilization and financial transparency
- Links funding to specific outcomes and programs

### 4. Reporting Engine (`reporting-engine.clar`)
- Generates transparent reports for donors and stakeholders
- Aggregates data across programs and time periods
- Provides standardized reporting formats

### 5. Feedback Coordinator (`feedback-coordinator.clar`)
- Collects and manages beneficiary feedback
- Coordinates program improvement suggestions
- Tracks feedback resolution and implementation

## Key Features

- **Transparent Tracking**: All impact data stored immutably on-chain
- **Multi-Stakeholder Access**: Different access levels for coordinators, donors, and beneficiaries
- **Evidence-Based Reporting**: Automated report generation with verifiable data
- **Continuous Improvement**: Feedback loop integration for program optimization
- **Resource Optimization**: Data-driven insights for better resource allocation

## Data Types

- **Programs**: Registered social impact initiatives with goals and metrics
- **Outcomes**: Measurable results with baseline and target values
- **Funding**: Financial allocations with transparency and tracking
- **Reports**: Standardized impact reports with aggregated data
- **Feedback**: Beneficiary input and program improvement suggestions

## Access Control

- **Program Coordinators**: Can register programs, update outcomes, and generate reports
- **Donors**: Can view reports, track funding utilization, and access transparency data
- **Beneficiaries**: Can provide feedback and view program information
- **Public**: Can access basic program information and summary reports

## Getting Started

1. Deploy all five smart contracts to the Stacks blockchain
2. Register your organization as a program coordinator
3. Create impact programs with defined outcomes and metrics
4. Allocate funding and begin tracking progress
5. Generate regular reports and collect stakeholder feedback

## Testing

Run the comprehensive test suite:

\`\`\`bash
npm test
\`\`\`

Tests cover all contract functionality, edge cases, and integration scenarios.
