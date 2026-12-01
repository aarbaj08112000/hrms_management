# HRMS — Suggested Features & Roadmap

## 1. High-Priority Suggested Features (Core HRMS)

### A. Payroll Run, Approval & Employee Payslip Portal
- **Payroll Batch Workflow:** `Draft → Reviewed → Approved → Paid/Locked` monthly payroll runs per company instead of ad-hoc PDF generation.
- **My Payslips Portal:** Dedicated self-service page where employees can view and download their historical monthly payslips securely.
- **Bulk Payslip Email Dispatch:** One-click email delivery of monthly payslips to all employees after payroll approval.
- **Bank Payout Export:** Generate NEFT/RTGS/CSV bank transfer sheets for approved payroll runs.

### B. Statutory & Tax Compliance
- **Configurable Deductions:** Built-in PF, ESI, Professional Tax (PT), and TDS / income tax slab rules.
- **Tax Declarations & Proofs:** Employee investment declaration submission (80C, HRA, etc.) with HR verification workflow.
- **Form 16 / Annual Tax Summary:** Annual earnings and tax deduction summary download.

### C. Employee Documents, Onboarding & Offboarding
- **Document Vault:** Upload and verify KYC/HR documents (Aadhaar, PAN, Passport, Offer Letter, Experience Letters) with expiry alerts.
- **Onboarding Checklist:** Track pre-joining and day-1 tasks (background verification, policy acknowledgement, IT setup).
- **Resignation & Exit Management:** Employee resignation submission, notice period tracking, department clearance checklist, and Full & Final (F&F) settlement.

### D. Expense & Reimbursement Management
- **Expense Claims:** Employees submit travel, food, or equipment claims with receipt uploads and category limits.
- **Approval & Payroll Sync:** Manager/Finance approval workflow with automatic payout inclusion in the next payroll run.

### E. Loans & Salary Advances
- **Advance/Loan Requests:** Track requested amount, approval status, tenure, and monthly EMI.
- **Auto-Deduction:** Automatically deduct monthly EMI installments inside `Salary::employeeSalaryCalculation()`.

---

## 2. Medium-Priority Suggested Features (Operations & Growth)

### F. Recruitment / Applicant Tracking (ATS)
- Job openings & requisition approvals.
- Candidate pipeline (`Applied → Screening → Interview → Offered → Hired`).
- Interview scheduling, feedback scorecards, and one-click conversion of hired candidates into `employee_master`.

### G. Performance Management (PMS)
- Goal / OKR / KRA setup per employee or designation.
- Periodic self-review & manager appraisal cycles with rating scales.
- Increment & promotion history linked to `employee_extended_salary_structure`.

### H. Asset Management
- Inventory of company assets (laptops, monitors, ID cards, SIMs).
- Issue/return tracking tied directly to employee onboarding and exit clearance.

### I. In-App Notifications & Audit Trail
- **Notification Bell:** Live unread alerts in the top navbar for leave approvals, attendance corrections, and announcements.
- **Activity Audit Log:** Track who created, updated, or deleted employees, salary structures, leaves, and role permissions.

### J. Reports & Analytics Export
- Monthly attendance muster, late-arrival / early-exit summary, and overtime report.
- Leave balance & encashment ledger.
- Department-wise headcount, attrition, and payroll cost breakdown (CSV/Excel/PDF).

---

## 3. Nice-to-Have / Future Enhancements
- **Geo-Fencing / IP-Restricted & QR Attendance:** Restrict `attendance.html` check-ins to office Wi-Fi/IPs or GPS radius, or use QR kiosk check-in (leveraging the existing `phpqrcode` library).
- **Project Timesheets:** Log daily billable/non-billable hours against client projects.
- **CSRF Protection Hardening:** Inject global CSRF tokens via `$.ajaxSetup()` and Smarty forms, then enable `$config['csrf_protection'] = TRUE` in `application/config/config.php`.
- **REST API / Mobile App Support:** JWT/token-based endpoints for mobile check-in, leave requests, and payslip downloads.

