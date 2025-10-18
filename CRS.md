# **Customer Requirement Specification: CyberGuardian Analyzer**

**Document Version:** 2.0

**Date:** October 18, 2025

**Project:** CyberGuardian Cyber Safety Application (Flutter)

### **1\. Introduction**

#### **1.1 Purpose**

This document defines the functional and non-functional requirements for the CyberGuardian application. This version (2.0) reflects a pivot in product strategy to a single-purpose, AI-powered text analyzer. The application flow covers **user onboarding (role selection), authentication (sign up/login),** and the main **Text Analyzer Screen**.

#### **1.2 Scope**

The scope of this document covers the initial user onboarding, authentication, and the complete functionality of the Text Analyzer Screen. All previous requirements for separate parent/child dashboards are now obsolete. The application is to be developed for **iOS and Android** using the Flutter framework.

#### **1.3 Definitions, Acronyms, and Abbreviations**

* **CRS:** Customer Requirement Specification  
* **UI:** User Interface  
* **IPC:** Indian Penal Code  
* **AI:** Artificial Intelligence  
* **Flutter:** An open-source UI software development kit for cross-platform app development.

### **2\. Onboarding and Authentication Requirements (Functional)**

This section outlines the initial screens a user interacts with to access the analyzer.

#### **2.1 Role Selection Screen**

* **2.1.1** The initial launch screen shall present the user with two distinct choices: "I am a Parent" and "I am a Child".  
* **2.1.2** Upon selecting a role, the user shall be navigated to the Authentication Screen. *Note: While roles are selected, they both lead to the same analyzer screen in this version.*

#### **2.2 Authentication Screen**

* **2.2.1** This screen shall provide standard **Login** and **Sign Up** forms using email and password.  
* **2.2.2** The Login form shall require an email and password.  
* **2.2.3** The Sign Up form shall require an email and a secure password with confirmation.  
* **2.2.4** The system must provide clear error messaging for invalid credentials, duplicate accounts, etc.  
* **2.2.5** Upon successful authentication, the user shall be navigated to the Text Analyzer Screen.

### **3\. Text Analyzer Screen Requirements (Functional)**

This screen is the core feature of the application. It allows users to input text and receive an immediate AI-powered safety analysis.

#### **3.1 Header**

* **3.1.1** The screen shall display the application title, "CyberGuardian".  
* **3.1.2** A subtitle shall describe the function: "AI-powered text analyzer — safe responses, instant feedback".

#### **3.2 Text Input Area**

* **3.2.1** A large, multi-line text area shall be provided for the user to enter text.  
* **3.2.2** The text area shall be clearly designated and have placeholder text (e.g., "Enter text to analyze...").

#### **3.3 Action Buttons**

* **3.3.1** An "Analyze" button shall be prominently displayed.  
  * **3.3.1.1** Activating this button shall trigger the AI analysis of the text in the input area.  
  * **3.3.1.2** The button shall enter a disabled/loading state while analysis is in progress to prevent multiple submissions.  
* **3.3.2** A "Clear" button shall be available.  
  * **3.3.2.1** Activating this button shall clear the text from the input area and any results in the output area.

#### **3.4 Quick Suggestions Bar**

* **3.4.1** A horizontally scrolling or wrapping bar of suggestion buttons shall be displayed.  
* **3.4.2** These buttons will contain common words or phrases (e.g., "you are", "stupid", "hate").  
* **3.4.3** Tapping a suggestion button shall append its text to the current content of the input area.

#### **3.5 Analysis Results Display**

* **3.5.1** A designated output area shall display the results of the analysis. This area will be blank by default.  
* **3.5.2** Upon completion of analysis, the system shall display the detection status (e.g., "Cyberbullying detected — category: bullying").  
* **3.5.3** If a detected offense maps to a legal code, the system shall display the relevant section (e.g., "IPC: Section 509 \- Insulting modesty").  
* **3.5.4** If no threat is detected, a neutral status shall be displayed (e.g., "No threat detected").

#### **3.6 Tips Panel**

* **3.6.1** A static panel or sidebar shall display helpful tips for using the analyzer.

### **4\. Non-Functional Requirements**

* **4.1 Performance:**  
  * The analysis API call should return a result within 4 seconds.  
  * The UI must remain responsive and smooth (targeting 60 fps) even while the analysis is in progress.  
* **4.2 Usability & Accessibility:**  
  * The UI must be intuitive and comply with WCAG 2.1 Level AA guidelines.  
* **4.3 Security:** All API communications must be encrypted via TLS. User passwords must be securely hashed.  
* **4.4 UI Consistency:** The application shall maintain a consistent, brand-aligned UI across both iOS and Android platforms, presenting a unified CyberGuardian design language.