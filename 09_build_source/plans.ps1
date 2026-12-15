$plans = @{
  '1001' = @{ contract = 'Managed services agreement'
    services = @('Data platform review|Advisory and reporting|Live', 'Reporting support|Monthly reporting|Live', 'Managed support|Service desk, business hours|Live', 'Cloud landing zone|Setup and governance|Renewal planned', 'Training programme|Quarterly workshops|Scheduled')
    signals = @('Data platform investment|Sample News Source A · 9 Nov 2026|News', 'Reporting and automation review|Signal from contract notes · 11 Nov 2026|Signal', 'Budget cycle opens Q1 2027|Account plan note · 10 Nov 2026|Signal', 'Renewal conversation started|Outlook thread · 3 Nov 2026|Outlook', 'New data lead appointed|Potential sponsor (sample)|LinkedIn')
    initiatives = @('Data platform modernisation|Sample initiative|In planning', 'Reporting automation|Sample initiative|Active', 'Managed support expansion|Sample initiative|In planning', 'Training rollout|Sample initiative|Active', 'Cloud landing zone review|Sample initiative|Paused')
    whitespace = @('Data and AI advisory|Suggested OFF-DATA-01 (sample)', 'Additional managed services|Suggested OFF-PROC-03 (sample)', 'Cloud security services|Suggested OFF-CLOUD-02 (sample)', 'Training and enablement|Suggested OFF-PROC-03 (sample)', 'Industry solutions|Suggested OFF-DATA-01 (sample)')
    risks = @('Budget approval not yet scheduled|High', 'Decision timeline uncertain|Medium', 'Resource constraints|Low', 'Competing supplier in data platform|Medium', 'Dependency on third-party integration|Low')
    actions = @('Confirm renewal approach with Test contact A|20 Nov', 'Review data platform scope before renewal|1 Dec', 'Update account plan with latest signals|10 Dec', 'Prepare executive briefing for Test contact B|15 Dec', 'Share reporting case study|18 Dec') }
  '1002' = @{ contract = 'Application support SOW'
    services = @('Application support|Live service desk|Live', 'Security monitoring|24 by 7 monitoring|Live', 'Compliance reporting|Quarterly evidence pack|Live')
    signals = @('Regulatory consultation published|Sample News Source A · 9 Nov 2026|News', 'Core banking review budget|Signal from CFO office · 10 Nov 2026|Signal', 'Risk team hiring|Signal from LinkedIn, pending DPIA · 4 Nov 2026|LinkedIn')
    initiatives = @('Core banking integration|Sample initiative|In planning', 'Third-party risk programme|Sample initiative|Active', 'Cloud resilience|Sample initiative|Paused')
    whitespace = @('Data governance advisory|Suggested OFF-DATA-01 (sample)', 'Cloud resilience|Suggested OFF-CLOUD-02 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('Third-party review due 30 Nov|High', 'Renewal budget not confirmed|Medium', 'Regulatory change timeline|Medium')
    actions = @('Complete third-party review pack|30 Nov', 'Reconfirm Bravo 1 close date with the CFO|13 Nov', 'Agree application support renewal terms|27 Nov') }
  '1003' = @{ contract = 'Business analysis SOW'
    services = @('Business analysis|Discovery and requirements|Live', 'Programme assurance|Quarterly assurance|Live', 'Training|Workforce skills|Scheduled')
    signals = @('Digital strategy published|Sample News Source B · 9 Nov 2026|News', 'Procurement framework refresh|Sample news · 6 Nov 2026|News', 'New programme director appointed|Sample news · 3 Nov 2026|News')
    initiatives = @('Digital case management|Sample initiative|In planning', 'Data sharing standard|Sample initiative|Active', 'Workforce skills|Sample initiative|In planning')
    whitespace = @('Business analysis SOW extension|Suggested OFF-PROC-03 (sample)', 'Data and AI advisory|Suggested OFF-DATA-01 (sample)', 'Cloud migration assessment|Suggested OFF-CLOUD-02 (sample)')
    risks = @('Tender timeline unclear|High', 'Budget year end 31 Dec|Medium', 'Single programme owner|Medium')
    actions = @('Confirm business analysis SOW renewal route|26 Nov', 'Log tender notice status|3 Dec', 'Review Charlie opportunity with programme director|18 Dec') }
  '1004' = @{ contract = 'Digital delivery framework call-off'
    services = @('Digital delivery|Agile delivery team|Live', 'Service design|Discovery and design|Live', 'Assurance|Independent review|Scheduled')
    signals = @('Spending review announcement|Sample News Source B · 9 Nov 2026|News', 'Digital service standard update|Sample news · 5 Nov 2026|News', 'New SRO appointed|Sample news · 2 Nov 2026|News')
    initiatives = @('Service redesign|Sample initiative|Active', 'Data sharing|Sample initiative|In planning', 'Cloud hosting review|Sample initiative|Paused')
    whitespace = @('Data and AI advisory|Suggested OFF-DATA-01 (sample)', 'Cloud migration|Suggested OFF-CLOUD-02 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('Procurement route undecided|High', 'Budget reprofiling|Medium', 'SRO change|Medium')
    actions = @('Set next action on Delta 1 (overdue)|13 Nov', 'Confirm procurement route with commercial lead|20 Nov', 'Prepare pre-market engagement note|15 Dec') }
  '1005' = @{ contract = 'Solution services agreement'
    services = @('Solution services|Design and delivery|Live', 'Integration support|API and data integration|Live', 'Licence management|Renewal tracking|Live')
    signals = @('Leadership change at Echo|Sample news · 8 Nov 2026|News', 'Competitor review|Signal from sponsor thread · 5 Nov 2026|Signal', 'Cost reduction programme|Sample news · 3 Nov 2026|News')
    initiatives = @('Solution consolidation|Sample initiative|Active', 'Renewal pricing review|Sample initiative|In planning', 'Integration roadmap|Sample initiative|Paused')
    whitespace = @('Managed support|Suggested OFF-PROC-03 (sample)', 'Data platform|Suggested OFF-DATA-01 (sample)', 'Cloud security|Suggested OFF-CLOUD-02 (sample)')
    risks = @('Activity gap on Echo 1|High', 'Sponsor change|High', 'Price pressure|Medium')
    actions = @('Log customer contact on Echo 1|13 Nov', 'Send renewal options to sponsor|17 Nov', 'Confirm solution consolidation scope|30 Nov') }
  '1006' = @{ contract = 'Data platform services agreement'
    services = @('Data platform services|Platform operation|Live', 'Reporting|Monthly analytics|Live', 'Support|Business hours|Live')
    signals = @('Positive QBR feedback|Sample news · 6 Nov 2026|Signal', 'Expansion interest|Signal from account review · 4 Nov 2026|Signal', 'New analytics lead|Sample news · 1 Nov 2026|News')
    initiatives = @('Data platform phase 2|Sample initiative|In planning', 'Reporting automation|Sample initiative|Active', 'Training|Sample initiative|Active')
    whitespace = @('Data and AI|Suggested OFF-DATA-01 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)', 'Cloud|Suggested OFF-CLOUD-02 (sample)')
    risks = @('Renewal terms|Medium', 'Internal capacity|Low', 'Vendor consolidation|Medium')
    actions = @('Start renewal conversation|19 Nov', 'Prepare reporting value summary|27 Nov', 'Confirm phase 2 sponsor|8 Dec') }
  '1007' = @{ contract = 'Cloud platform SOW'
    services = @('Cloud platform|Managed landing zone|Live', 'Managed hosting|Production hosting|Live', 'Support|Business hours|Live')
    signals = @('Cloud framework renewal|Sample News Source B · 7 Nov 2026|News', 'Digital budget update|Sample news · 4 Nov 2026|News', 'New commercial lead|Sample news · 2 Nov 2026|News')
    initiatives = @('Platform consolidation|Sample initiative|Active', 'Security uplift|Sample initiative|In planning', 'Contract benchmarking|Sample initiative|In planning')
    whitespace = @('Cloud security|Suggested OFF-CLOUD-02 (sample)', 'Data platform|Suggested OFF-DATA-01 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('Close date at risk on Golf 1|High', 'Framework lot change|Medium', 'Budget timing|Medium')
    actions = @('Reconfirm Golf 1 close date with commercial lead|13 Nov', 'Set next action on Golf 2|16 Nov', 'Prepare cloud renewal options|4 Jan 2027') }
  '1008' = @{ contract = 'Managed service agreement'
    services = @('Managed service|Service operation|Live', 'Data hosting|Secure hosting|Live', 'Helpdesk|Business hours|Live')
    signals = @('New digital agency appointed|Sample News Source A · 9 Nov 2026|News', 'Health sector funding update|Sample News Source B · 5 Nov 2026|News', 'Strategy consultation|Sample news · 2 Nov 2026|News')
    initiatives = @('Service modernisation|Sample initiative|In planning', 'Data hosting migration|Sample initiative|Active', 'Workforce training|Sample initiative|In planning')
    whitespace = @('Data and AI|Suggested OFF-DATA-01 (sample)', 'Cloud migration|Suggested OFF-CLOUD-02 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('No recent activity on the Hotel opportunity|High', 'Funding timeline|Medium', 'Single technical contact|Medium')
    actions = @('Log contact on the Hotel opportunity|13 Nov', 'Confirm funding timeline|27 Nov', 'Review service modernisation scope|15 Jan 2027') }
  '1009' = @{ contract = 'No contract on file'
    services = @('Helpdesk|Business hours|Live', 'Reporting|Monthly reporting|Live', 'Licence support|Renewal support|Live')
    signals = @('Regional growth announced|Sample news · 8 Nov 2026|News', 'New finance director|Sample news · 5 Nov 2026|News', 'Vendor review|Signal from procurement · 3 Nov 2026|Signal')
    initiatives = @('Reporting uplift|Sample initiative|In planning', 'Licence optimisation|Sample initiative|Active', 'Service desk|Sample initiative|Paused')
    whitespace = @('Data platform|Suggested OFF-DATA-01 (sample)', 'Managed support|Suggested OFF-PROC-03 (sample)', 'Cloud|Suggested OFF-CLOUD-02 (sample)')
    risks = @('No contract end date recorded|High', 'Development proposal stalled|Medium', 'Budget|Medium')
    actions = @('Add contract end date in Sirion|13 Nov', 'Confirm proposal timeline|27 Nov', 'Update account plan|29 Jan 2027') }
  '1010' = @{ contract = 'Interim services contract'
    services = @('Interim services|Interim leadership cover|Live', 'Programme support|Delivery support|Live', 'Advisory|Short-term advice|Scheduled')
    signals = @('Interim budget freeze|Sample News Source B · 9 Nov 2026|News', 'Programme board moved|Sample news · 6 Nov 2026|Signal', 'Interim lead departure|Signal from account team · 3 Nov 2026|Signal')
    initiatives = @('Interim cover model|Sample initiative|Active', 'Exit planning|Sample initiative|In planning', 'Programme handover|Sample initiative|In planning')
    whitespace = @('Data governance|Suggested OFF-DATA-01 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)', 'Cloud|Suggested OFF-CLOUD-02 (sample)')
    risks = @('Close date passed on Juliet 1|High', 'Interim contract ends 3 Dec|High', 'Budget freeze|Medium')
    actions = @('Engage customer on interim renewal (21 days)|16 Nov', 'Reconfirm Juliet 1 close date|13 Nov', 'Agree exit plan with programme lead|27 Nov') }
  '1011' = @{ contract = 'Security services contract'
    services = @('Security services|Managed security|Live', 'Monitoring|Security monitoring|Live', 'Compliance support|Evidence and audit|Live')
    signals = @('Cyber security grant|Sample News Source B · 8 Nov 2026|News', 'Public sector security standard update|Sample news · 5 Nov 2026|News', 'New CISO appointed|Sample news · 2 Nov 2026|News')
    initiatives = @('Security uplift|Sample initiative|Active', 'Monitoring consolidation|Sample initiative|In planning', 'Compliance evidence automation|Sample initiative|In planning')
    whitespace = @('Cloud security|Suggested OFF-CLOUD-02 (sample)', 'Data governance|Suggested OFF-DATA-01 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('Missing next action on the Kilo opportunity|High', 'Tender timing|Medium', 'Contract end 2 Feb|Medium')
    actions = @('Set next action on the Kilo opportunity|16 Nov', 'Confirm security services renewal route|27 Nov', 'Schedule compliance review|15 Jan 2027') }
  '1012' = @{ contract = 'Fleet services SOW'
    services = @('Fleet services|Fleet management|Live', 'Telematics support|Vehicle data|Live', 'Reporting|Monthly fleet report|Live')
    signals = @('Fleet modernisation tender|Sample News Source B · 8 Nov 2026|News', 'Procurement framework update|Sample news · 4 Nov 2026|News', 'New fleet manager|Sample news · 2 Nov 2026|News')
    initiatives = @('Fleet electrification|Sample initiative|Active', 'Telematics rollout|Sample initiative|In planning', 'Route optimisation|Sample initiative|In planning')
    whitespace = @('Cloud services|Suggested OFF-CLOUD-02 (sample)', 'Data and AI|Suggested OFF-DATA-01 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('Renewal scope not agreed|High', 'Procurement route|Medium', 'Budget timing|Medium')
    actions = @('Engage Lima on renewal approach (20 days)|16 Nov', 'Log procurement check status|20 Nov', 'Confirm Lima 2 opportunity timing|27 Jan 2027') }
  '1013' = @{ contract = 'Product review licence'
    services = @('Product review|Quarterly review|Live', 'Licence support|Licence administration|Live', 'Training|Product training|Live')
    signals = @('Analytics hiring|Sample News Source A · 10 Nov 2026|News', 'Regulatory consultation|Sample news · 7 Nov 2026|News', 'Product roadmap update|Sample news · 3 Nov 2026|Signal')
    initiatives = @('Analytics platform|Sample initiative|In planning', 'Licence consolidation|Sample initiative|Active', 'Product training|Sample initiative|Active')
    whitespace = @('Data and AI|Suggested OFF-DATA-01 (sample)', 'Cloud|Suggested OFF-CLOUD-02 (sample)', 'Process automation|Suggested OFF-PROC-03 (sample)')
    risks = @('Third-party review pending|Medium', 'Licence timeline|Medium', 'Product owner change|Low')
    actions = @('Prepare renewal options before product review|20 Nov', 'Complete third-party review pack|30 Nov', 'Confirm Mike 1 proposal timeline|11 Dec') }
  '1014' = @{ contract = 'Regional expansion SOW'
    services = @('Regional expansion|Regional delivery|Live', 'Reporting|Monthly report|Live', 'Advisory|Short-term advice|Scheduled')
    signals = @('Regional expansion|Sample News Source B · 6 Nov 2026|News', 'Public sector growth plan|Sample news · 4 Nov 2026|News', 'New regional lead|Sample news · 2 Nov 2026|News')
    initiatives = @('Regional rollout|Sample initiative|Active', 'Shared services|Sample initiative|In planning', 'Reporting standard|Sample initiative|Active')
    whitespace = @('Process automation|Suggested OFF-PROC-03 (sample)', 'Data and AI|Suggested OFF-DATA-01 (sample)', 'Cloud|Suggested OFF-CLOUD-02 (sample)')
    risks = @('Tender route undecided|High', 'Kickoff not scheduled|Medium', 'Budget year end|Medium')
    actions = @('Agree kickoff agenda|16 Nov', 'Agree SOW renewal approach|27 Nov', 'Confirm tender route|15 Dec') }
}

$contactPools = @{
  'Private Sector' = @('Sponsor (Chief Operating Officer)', 'Technical lead (Head of IT)', 'Procurement (Procurement manager)', 'Finance (Finance director)', 'Operations (Operations lead)')
  'Financial Services' = @('Risk (Chief Risk Officer)', 'Technology (Head of Technology)', 'Vendor management (Vendor manager)', 'Compliance (Compliance lead)', 'Finance (CFO)')
  'Ireland Public Sector' = @('Accounting Officer', 'Programme director', 'Procurement lead', 'Finance officer', 'Digital lead')
  'UK Public Sector' = @('Senior Responsible Owner', 'Commercial lead', 'Procurement lead', 'Finance business partner', 'Digital lead')
}
