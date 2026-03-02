// lib/features/guidelines/therapy_guidelines_data.dart

import '../shared/therapy_class.dart';
import 'therapy_guidelines_card.dart';

/// Modèle unifié : soit une card (sections), soit un placeholder (subtitle).
class TherapyGuidelineTabData {
  final String tabLabel; // texte de l’onglet
  final String title; // titre de la card/placeholder
  final List<TherapyGuidelinesSection>? sections; // si null => placeholder
  final String? placeholderSubtitle;

  const TherapyGuidelineTabData.card({
    required this.tabLabel,
    required this.title,
    required List<TherapyGuidelinesSection> sections,
  })  : sections = sections,
        placeholderSubtitle = null;

  const TherapyGuidelineTabData.placeholder({
    required this.tabLabel,
    required this.title,
    required this.placeholderSubtitle,
  }) : sections = null;
}

/// ✅ Liste CONST des onglets (à importer partout)
/// ⚠️ Doit rester synchronisée avec l’ordre de kTherapyGuidelinesData.
const kGuidelineTabs = <String>[
  'ALK/EGFR-i',
  'Androgen deprivation therapy',
  'Anthracyclines',
  'BCR-ABL',
  'Breast cancer endocrine therapy',
  'BTK-i',
  'Cisplatin',
  'CDK 4/6-i',
  'Cyclophosphamide',
  'FLT3-i',
  'Fluoropyrimidines',
  'HER2-i',
  'Immune checkpoint-i',
  'Proteasom-i',
  'RAF-MEK-i',
  'Taxane',
  'VEGF-i',
];

/// ✅ Source unique des données (ordre = ordre des tabs)
/// IMPORTANT : même longueur et même ordre que kGuidelineTabs.
const kTherapyGuidelinesData = <TherapyGuidelineTabData>[
  TherapyGuidelineTabData.card(
    tabLabel: 'ALK/EGFR-i',
    title: 'ALK/EGFR-i — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 22',
        assets: ['assets/images/alk_egfr/alk_egfr_figure22.png'],
        caption:
        'Anaplastic lymphoma kinase and epidermal growth factor receptor inhibitor-related cardiovascular toxicities. AF, atrial fibrillation; ALK, anaplastic lymphoma kinase; DL, dyslipidaemia; DM, diabetes mellitus; EGFR, epidermal growth factor receptor; EMA, European Medicines Agency; FDA, Food and Drug Administration; HF, heart failure; HG, hyperglycaemia; HTN, hypertension; MedDRA, medical dictionary for regulatory activities; ↑QTc, corrected QT interval prolongation; SBr, sinus bradycardia; VTE, venous thromboembolism. Adverse reactions reported in multiple clinical trials or during post-marketing use are listed by system organ class (in MedDRA) and frequency. If the frequency is unknown or cannot be estimated from the available data, a blank space has been left. a Osimertinib increases the risk of hypomagnesaemia. Figure developed from EMA prescribing information, 252 FDA prescribing information.253',
      ),
      TherapyGuidelinesSection(
        header: 'Table 19 — Recommandations',
        assets: ['assets/images/alk_egfr/alk_egfr_table19.png'],
        caption:
        'ALK, anaplastic lymphoma kinase; BP, blood pressure; CV, cardiovascular; ECG, electrocardiogram; EGFR, epidermal growth factor receptor; HbA1c, glycated haemoglobin. aClass of recommendation. bLevel of evidence. cPhysical examination, BP measurement, ECG, lipid profile, and HbA1c measurement.,',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'Androgen deprivation therapy',
    title: 'Androgen deprivation therapy — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 21',
        assets: ['assets/images/androgen/androgen_figure21.png'],
        caption:
        'Androgen deprivation therapy-related cardiovascular toxicities. ADT, androgen deprivation therapy; AF, atrial fibrillation; DM, diabetes mellitus; EMA, European Medicines Agency; FDA, Food and Drug Administration; GnRH, gonadotropin-releasing hormone; HF, heart failure; HG, hyperglycaemia; HTN, hypertension; IHD, ischaemic heart disease; MedDRA, medical dictionary for regulatory activities; MI, myocardial infarction; ↑QTc, corrected QT interval prolongation; TdP, torsade de pointes. Adverse reactions reported in multiple clinical trials or during post-marketing use are listed by system organ class (in MedDRA) and frequency. If the frequency is unknown or cannot be estimated from the available data, a blank space has been left. aADT may prolong the QTc interval. In patients with a history of risk factors for QT prolongation and in patients receiving concomitant medicinal products that might prolong the QT interval, physicians should assess the benefit/risk ratio including the potential for TdP prior to initiating the treatment. bIncreased risk of QTc prolongation in combination with ADT. 49,339,340,349,350 Figure developed from EMA prescribing information,252 FDA prescribing information.253',
      ),
      TherapyGuidelinesSection(
        header: 'Table 16 — Recommandations',
        assets: ['assets/images/androgen/androgen_table16.png'],
        caption:
        'ACS, acute coronary syndromes; ADT, androgen deprivation therapy; BP, blood pressure; CAD, coronary artery disease; CCS, chronic coronary syndromes; CV, cardiovascular; CVD, cardiovascular disease; ECG, electrocardiogram; GnRH, gonadotropin-releasing hormone; HbA1c, glycated haemoglobin; QTc, corrected QT interval; SCORE2, Systematic Coronary Risk Estimation 2; SCORE2-OP, Systematic Coronary Risk Estimation 2—Older Persons. aClass of recommendation. bLevel of evidence. cBP, lipids, fasting glucose, HbA1c, ECG, and patient education on healthy lifestyle and lifestyle risk factor control is recommended. dSCORE2 (,70 years) or SCORE2-OP (≥70 years) CV risk stratification: ,50 years: low risk ,2.5%, moderate risk 2.5% to ,7.5%, high risk ≥7.5%; 50–69 years: low risk ,5%; moderate risk 5% to ,10%; high risk ≥10%; ≥70 years: low risk ,7.5%, moderate risk 7.5% to ,15%, high risk ≥15%. eSee Table 9. fCCS and ACS.',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'Anthracyclines',
    title: 'Anthracyclines — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 10',
        assets: ['assets/images/anthracyclines/anthra_figure10.png'],
        caption:
        'Cardiovascular toxicity monitoring in patients receiving anthracycline chemotherapy. cTn, cardiac troponin; C, chemotherapy cycle; ECG, electrocardiogram; M, months; NP, natriuretic peptides; TTE, transthoracic echocardiography; tx, treatment. Biomarker and TTE assessment should ideally be performed before the corresponding anthracycline cycle (C1–C6). aCardiac magnetic resonance should be considered for the assessment of cardiac function when TTE is unavailable or not diagnostic. In moderate-risk patients, TTE should be considered after a cumulative dose of ≥250 mg/m2 of doxorubicin or equivalent. In low-risk patients, TTE may be considered after a cumulative dose of ≥250 mg/m2 of doxorubicin or equivalent. bMeasurement of NP and/or cTn is recommended in all patients with cancer if these biomarkers are going to be used during treatment monitoring.cTn and NP monitoring every two cycles during anthracycline chemotherapy and within 3 months after therapy completion may be considered in low-risk patients (Class IIb, Level C). cTn and NP monitoring every two cycles during anthracycline chemotherapy and within 3 months after therapy completion should be considered in moderate-risk patients and in low-risk patients receiving a cumulative dose of ≥250 mg/m2 of doxorubicin or equivalent (Class IIa, Level C).',
      ),
      TherapyGuidelinesSection(
        header: 'Table 7 — Recommandations',
        assets: [
          'assets/images/anthracyclines/anthra_table7.1.png',
          'assets/images/anthracyclines/anthra_table7.2.png',
        ],
        caption:
        'cTn, cardiac troponin; NP, natriuretic peptides; TTE, transthoracic echocardiography. aClass of recommendation. bLevel of evidence. cIf echocardiography is unavailable or non-diagnostic, follow general cardiac imaging modalities recommendations (see Section 4.5).',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'BCR-ABL',
    title: 'BCR-ABL — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 15, Surveillance protocol',
        assets: ['assets/images/bcrabl/protocol.png'],
        caption:
        'Second- and third-generation breakpoint cluster region–Abelson oncogene locus tyrosine kinase inhibitors surveillance protocol. ABI, ankle–brachial index; BCR-ABL, breakpoint cluster region-Abelson oncogene locus; BP, blood pressure; CV, cardiovascular; ECG, electrocardiogram; HbA1c, glycated haemoglobin; M, months; TKI, tyrosine kinase inhibitors; TTE, transthoracic echocardiography. aCoronary artery calcium scoring can reclassify CV risk upwards and downwards in addition to conventional risk factors, and may be considered in men and women with calculated CV risk around decision thresholds. 19',
      ),
      TherapyGuidelinesSection(
        header: 'Figure 14, TKI-related cardiovascular toxicities',
        assets: ['assets/images/bcrabl/tox_matrix.png'],
        caption:
        'Breakpoint cluster region–Abelson oncogene locus tyrosine kinase inhibitor-related cardiovascular toxicities. AF, atrial fibrillation; BCR-ABL, breakpoint cluster region–Abelson oncogene locus; DL, dyslipidaemia; EMA, European Medicines Agency; FDA, Food and Drug Administration; HF, heart failure; HG, hyperglycaemia; HTN, hypertension; MedDRA, medical dictionary for regulatory activities; MI, myocardial infarction; PAD, peripheral artery disease; Peric-E, pericardial effusion; PH, pulmonary hypertension; Pleu-E, pleural effusion; ↑QTc, corrected QT interval prolongation; TKI, tyrosine kinase inhibitors; VascTox, vascular toxicity (stroke, MI, PAD). Adverse reactions reported in multiple clinical trials or during post-marketing use are listed by system organ class (in MedDRA) and frequency. If the frequency is unknown or cannot be estimated from the available data, a blank space has been left. 261 Figure developed from EMA prescribing information, 252 FDA prescribing information.253',
      ),
      TherapyGuidelinesSection(
        header: 'Recommendation Table 11',
        assets: [
          'assets/images/bcrabl/table11.1.png',
          'assets/images/bcrabl/table11.2.png',
        ],
        caption:
        'BCR-ABL, breakpoint cluster region–Abelson oncogene locus; BP, blood pressure; CV, cardiovascular; ECG, electrocardiogram; HbA1c, glycated haemoglobin; HFA, Heart Failure Association; ICOS, International Cardio-Oncology Society; QTc, corrected QT interval; QTcF, corrected QT interval using Fridericia correction; TKI, tyrosine kinase inhibitors. aClass of recommendation. bLevel of evidence. cPhysical examination, BP measurement, ECG, lipid profile, and HbA1c measurement. Coronary artery calcium scoring can reclassify CV disease risk upwards and downwards in addition to conventional risk factors, and may be considered at baseline in low- and modderate-risk patients as per HFA-ICOS risk assessment tools.19 dQTc interval using Fridericia correction (QTcF = QT/ 3√RR) is the preferred method.',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'Breast cancer endocrine therapy',
    title: 'Breast endocrine therapy — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Table 17 — Recommandations',
        assets: ['assets/images/breast_hormone/breast_hormone_table17.png'],
        caption:
        'BC, breast cancer; BP, blood pressure; CV, cardiovascular; CVD, cardiovascular disease; ECG, electrocardiogram; HbA1c, glycated haemoglobin; SCORE2, Systematic Coronary Risk Estimation 2; SCORE2-OP, Systematic Coronary Risk Estimation 2—Older persons. aClass of recommendation. bLevel of evidence. cBP, lipids, fasting glucose, HbA1c, ECG and patient education on healthy lifestyle and lifestyle risk factor control. dOr other validated CV risk scores. eSCORE2 (,70 years) or SCORE2-OP (≥70 years) CV risk stratification: ,50 years: low risk ,2.5%, moderate risk 2.5% to ,7.5%, high risk ≥7.5%; 50–69 years: low risk ,5%; moderate risk 5% to ,10%; high risk ≥10%; ≥70 years: low risk ,7.5%, moderate risk 7.5% to ,15%, high risk ≥15%. 19',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'BTK-i',
    title: 'Bruton tyrosine kinase inhibitors — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Table 12 — Recommandations',
        assets: [
          'assets/images/btki/btki_table12.1.png',
          'assets/images/btki/btki_table12.2.png',
        ],
        caption:
        'AF, atrial fibrillation; BP, blood pressure; BTK, Bruton tyrosine kinase; DM, diabetes mellitus; ECG, electrocardiogram; HF, heart failure; QTc, corrected QT interval; TTE, transthoracic echocardiography; VHD, valvular heart disease. aClass of recommendation. bLevel of evidence. cMale, age ≥ 65 years, previous history of hypertension, DM, QTc ≥ 480 ms, AF, HF, cardiomyopathy, or severe VHD. 263,274,275',
      ),
    ],
  ),

  TherapyGuidelineTabData.placeholder(
    tabLabel: 'Cisplatin',
    title: 'Cisplatin',
    placeholderSubtitle:
    'Risk of arterial spasm, veinous and arterial thrombosis. Increased risk of coronary artery disease. Platins salts need great amount of hydratation to protect kidneys',
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'CDK 4/6-i',
    title: 'CDK 4/6 inhibitors — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Table 18 — Recommandations',
        assets: ['assets/images/cdk46/cdk46_table18.png'],
        caption:
        'QTc, corrected QT interval; QTcF, corrected QT interval using Fridericia correction. aClass of recommendation. bLevel of evidence. cQT interval using Fridericia correction (QTcF = QT/3√RR) is the preferred method in patients with cancer. Upper 99% limit of normal for QTc values in the general population are 450 ms for men and 460 ms for women. 369 d ccording to the European Medicines Agency: (1) ribociclib should be interrupted when QTcF . 480 ms; (2) if QTcF prolongation resolves to ,481 ms, resume treatment at the same dose level; (3) if QTcF ≥ 481 ms recurs, interrupt dose until QTcF resolves to ,481 ms and then resume ribociclib at next lower dose level. eSee Section 6.4.2 and Table 8.',
      ),
    ],
  ),

  TherapyGuidelineTabData.placeholder(
    tabLabel: 'Cyclophosphamide',
    title: 'Cyclophosphamide',
    placeholderSubtitle:
    'Risk of ventricular dysfunction and heart failure. Above all if dose > 140mg/kg.\nRisk of pericarditis',
  ),

  TherapyGuidelineTabData.placeholder(
    tabLabel: 'FLT3-i',
    title: 'FLT3-i',
    placeholderSubtitle:
    '1st generation : MIDAUSTAURIN\n2nd generation : GILTERITINIB.\nCan increase QTc. GILTERITINIB-induced differenciation syndrom can cause pulmonary oedema, peripheric oedema, pericardial/pleural effusion',
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'Fluoropyrimidines',
    title: 'Fluopyrimidines — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Table 9 — Recommandations',
        assets: ['assets/images/5fu/5fu_table9.png'],
        caption:
        'BP, blood pressure; CAD, coronary artery disease; CV, cardiovascular; CVD, cardiovascular disease; ECG, electrocardiogram; HbA1c, glycated haemoglobin; SCORE2, Systematic Coronary Risk Estimation 2; SCORE2-OP, Systematic Coronary Risk Estimation 2—Older Persons. aclass of recommendation. bLevel of evidence. cSCORE2 (,70 years) or SCORE2-OP (≥70 years) CV risk stratiﬁcation: ,50 years: low risk ,2.5%, moderate risk 2.5% to ,7.5%, high risk ≥7.5%; 50–69 years: low risk <5%; moderate risk 5% to ,10%; high risk ≥10%; ≥70 years: low risk ,7.5%, moderate risk 7.5% to ,15%, high risk ≥15%. dAccording to pre-existing CVD and local protocols.234',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'HER2-i',
    title: 'HER2-i — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 11',
        assets: ['assets/images/her2/her2_figure11.png'],
        caption:
        'Figure 11 Cardiovascular toxicity monitoring in patients receiving human epidermal receptor 2-targeted therapies. cTn, cardiac troponin; CV,cardiovascular; EBC, early breast cancer; ECG, electrocardiogram; HER2, human epidermal receptor 2; M, months; NP, natriuretic peptides; TTE, transthoracic echocardiography; tx, treatment. This protocol refers to CV toxicity monitoring in patients receiving neoadjuvant or adjuvant anti-HER2 targeted therapies for non-metastatic disease or ﬁrst year in metastatic disease or ﬁrst year in metastatic disease. Biomarker assessment should ideally be performed before the corresponding trastuzumab cycle. TTE should be performed in week 2 or 3 of a 3-weekly trastuzumab cycle. aIn low-risk HER2+ EBC patients who are asymptomatic and with a normal assessment after 3 months, reducing TTE monitoring to every 4 months may be considered (Class IIb, Level C). In low- and moderate-risk metastatic HER2+ disease, TTE surveillance can be reduced to every 6 months after the ﬁrst year in asymptomatic patients with normal TTE assessment (Class I, Level C). bIn high- and very high-risk metastatic HER2+ disease, TTE monitoring every 2–3 cycles may be considered depending on the absolute risk and local availability. cCardiac magnetic resonance should be considered for the assessment of cardiac function when TTE is unavailable or not diagnostic. dMeasurement of NP and/or cTn is recommended in all patients with cancer if these biomarkers are going to be used during treatment monitoring. eBaseline cTn measurement should be considered in low- and moderate-risk patients after anthracycline chemotherapy but prior to starting anti-HER2 targeted therapies for CV toxicity risk prediction.',
      ),
      TherapyGuidelinesSection(
        header: 'Table 8 — Recommandations',
        assets: [
          'assets/images/her2/her2_table8.1.png',
          'assets/images/her2/her2_table8.2.png',
          'assets/images/her2/her2_table8.3.png',
        ],
        caption:
        'BC, breast cancer; cTn, cardiac troponin; CV, cardiovascular; EBC, early breast cancer; HER2, human epidermal receptor 2; NP, natriuretic peptides; TTE, transthoracic echocardiography. aClass of recommendation. bLevel of evidence. cIf echocardiography is unavailable or non-diagnostic, follow general cardiac imaging modalities recommendations (see Section 4.5). dThese recommendations are also applicable for HER2+ non-BC patients. eEvery 2–3 cycles depending on the absolute risk and local availability. fPatients at low and moderate risk.',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'Immune checkpoint-i',
    title: 'Immune checkpoint blockade — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 20',
        assets: ['assets/images/ici/ici_figure20.png'],
        caption:
        'Cardiovascular surveillance in patients treated with immune checkpoint inhibitors. BNP, B-type natriuretic peptide; BP, blood pressure; C, chemotherapy cycle; cTn, cardiac troponin; CV, cardiovascular; CVD, cardiovascular disease; CTRCD, cancer therapy-related cardiac dysfunction; ECG, electrocardiogram; HbA1c, glycated haemoglobin; ICI, immune checkpoint inhibitors; M, months; NP, natriuretic peptides (including BNP and NT-proBNP); NT-proBNP, N-terminal pro-B-type natriuretic peptide; TTE, transthoracic echocardiography. a Including physical examination, BP, lipid profile, and HbA1c. b Dual ICI, combination ICI-cardiotoxic therapy, ICI-related non-CV events, prior CTRCD or CVD. c Every three cycles until completion of therapy to detect subclinical ICI-related CV toxicity. d In patients who require long-term (.12 months) ICI treatment.',
      ),
      TherapyGuidelinesSection(
        header: 'Table 15 — Recommandations',
        assets: [
          'assets/images/ici/ici_table15.1.png',
          'assets/images/ici/ici_table15.2.png',
        ],
        caption:
        'BNP, B-type natriuretic peptide; BP, blood pressure; cTn, cardiac troponin; CTRCD, cancer therapy-related cardiac dysfunction; CV, cardiovascular; CVD, cardiovascular disease; ECG, electrocardiogram; HbA1c, glycated haemoglobin; ICI, immune checkpoint inhibitors; NP, natriuretic peptides; NT-proBNP, N-terminal pro-B-type natriuretic peptide. aClass of recommendation. bLevel of evidence. cDual ICI, combination ICI-cardiotoxic therapy; ICI-related non-CV events, prior CTRCD, or CVD. dPhysical examination, BP, NP (BNP or NT-proBNP), lipid profile, HbA1c, and ECG.',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'Proteasom-i',
    title: 'Proteasom-inhibitors — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 16',
        assets: ['assets/images/mm/mm_figure16.png'],
        caption:
        'Multiple myeloma drug-related cardiovascular toxicities. AF, atrial fibrillation; ATE, arterial thromboembolism; DM, diabetes mellitus; EMA, European Medicines Agency; FDA, Food and Drug Administration; HF, heart failure; HG, hyperglycaemia; HTN, hypertension; MedDRA, medical dictionary for regulatory activities; MI, myocardial infarction; PH, pulmonary hypertension; VTE, venous thromboembolism. Adverse reactions reported in multiple clinical trials or during post-marketing use are listed by system organ class (in MedDRA) and frequency. If the frequency is unknown or cannot be estimated from the available data, a blank space has been left. aIxazomib produces peripheral oedema in up to 18% of patients and hyperglycaemia in combination with lenalidomide or pomalidomide and dexamethasone. Figure developed from EMA prescribing information,252 FDA prescribing information.253',
      ),
      TherapyGuidelinesSection(
        header: 'Figure 17',
        assets: ['assets/images/mm/mm_figure17.png'],
        caption:
        'Cardiovascular monitoring in patients with multiple myeloma receiving proteasome inhibitors. BP, blood pressure; CMR, cardiac magnetic resonance; cTn, cardiac troponin; ECG, electrocardiogram; NP, natriuretic peptides; TTE, transthoracic echocardiography. aEvery 2 months for patients treated with ixazomib',
      ),
      TherapyGuidelinesSection(
        header: 'Table 13 — Recommandations',
        assets: [
          'assets/images/mm/mm_table13.1.png',
          'assets/images/mm/mm_table13.2.png',
          'assets/images/mm/mm_table13.3.png',
          'assets/images/mm/mm_table13.4.png',
        ],
        caption:
        'AL-CA, amyloid light-chain cardiac amyloidosis; BP, blood pressure; cTn, cardiac troponin; HF, heart failure; LMWH, low-molecular-weight heparins; MM, multiple myeloma; NP, natriuretic peptides; PI, proteasome inhibitors; TTE, transthoracic echocardiography; VTE, venous thromboembolism. aClass of recommendation. bLevel of evidence. cEvery 2 months for patients treated with oral ixazomib. dDepending on HF severity and treatment. eSee Figure 18. 295,296,299 fLow doses of apixaban (2.5 mg twice a day) or rivaroxaban (10 mg once a day).',
      ),
      TherapyGuidelinesSection(
        header: 'Figure 18',
        assets: ['assets/images/mm/mm_figure18.png'],
        caption:
        'Risk factors for venous thromboembolic events in patients with multiple myeloma. BMI, body mass index; CVD, cardiovascular disease; DM, diabetes mellitus; VTE, venous thromboembolism.',
      ),
    ],
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'RAF-MEK-i',
    title: 'RAF-MEK-i — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 19',
        assets: ['assets/images/rafmek/rafmek_figure19.png'],
        caption:
        'Rapidly accelerated fibrosarcoma and mitogen-activated extracellular signal-regulated kinase inhibitor-related cardiovascular toxicities. AF, atrial fibrillation; BLEED, increased bleeding risk; DM, diabetes mellitus; EMA, European Medicines Agency; FDA, Food and Drug Administration; HF, heart failure; HG, hyperglycaemia; HTN, hypertension; MedDRA, medical dictionary for regulatory activities; MEK, mitogen-activated extracellular signal-regulated kinase; PE, pulmonary embolism; ↑QTc, corrected QT interval prolongation; RAF, rapidly accelerated fibrosarcoma; SBr, sinus bradycardia; SVT, supraventricular tachycardia; VTE, venous thromboembolism. Adverse reactions reported in multiple clinical trials or during post-marketing use are listed by system organ class (in MedDRA) and frequency. If the frequency is unknown or cannot be estimated from the available data, a blank space has been left. aDabrafenib is related with SBr. Encorafenib is related with SVT. Vemurafenib rarely causes AF. Trametinib is related with bradycardia in some post-marketing reports. bPeripheral oedema is very common. Figure developed from EMA prescribing information,252 FDA prescribing information.253',
      ),
      TherapyGuidelinesSection(
        header: 'Table 14 — Recommandations',
        assets: ['assets/images/rafmek/rafmek_table14.png'],
        caption:
        'BP, blood pressure; ECG, electrocardiogram; MEK, mitogen-activated extracellular signal-regulated kinase; RAF, rapidly accelerated fibrosarcoma. aClass of recommendation. bLevel of evidence. cConsider an ECG and new monitoring in the case of any dose increase (see Section 6.4.2)',
      ),
    ],
  ),

  TherapyGuidelineTabData.placeholder(
    tabLabel: 'Taxane',
    title: 'Taxane',
    placeholderSubtitle:
    'Rarement responsable d`induffisance cardiaque. Pourrait favoriser toxicité des anthracyclines',
  ),

  TherapyGuidelineTabData.card(
    tabLabel: 'VEGF-i',
    title: 'VEGF-i — Extraits ESC',
    sections: [
      TherapyGuidelinesSection(
        header: 'Figure 12',
        assets: ['assets/images/vegfi/vegfi_figure12.png'],
        caption:
        'Vascular endothelial growth factor inhibitors-related cardiovascular toxicities. ATE, arterial thromboembolism; EMA, European Medicines Agency; FDA, Food and Drug Administration; HF, heart failure; HTN, hypertension; MedDRA, medical dictionary for regulatory activities; MI, myocardial infarction; ↑QTc, corrected QT interval prolongation; TKI, tyrosine kinase inhibitors; VEGF, vascular endothelial growth factor; VEGFi, vascular endothelial growth factor inhibitors; VTE, venous thromboembolism. Adverse reactions reported in multiple clinical trials or during post-marketing use are listed by system organ class (in MedDRA) and frequency. If the frequency is unknown or cannot be estimated from the available data, a blank space has been left. aBevacizumab: hypertension frequency 5–42% (EMA); 60–77% of the patients who received bevacizumab in combination with erlotinib. Pre-existing hypertension should be adequately controlled before starting treatment. Ramucirumab: hypertension frequency 16–26% (EMA/FDA); in combination with erlotinib, the incidence of hypertension was 24–45%. Patients with uncontrolled hypertension were excluded from the trials. Figure developed from EMA prescribing information,252 FDA prescribing information.253',
      ),
      TherapyGuidelinesSection(
        header: 'Figure 13',
        assets: ['assets/images/vegfi/vegfi_figure13.png'],
        caption:
        'Figure 13 Cardiovascular toxicity monitoring in patients receiving vascular endothelial growth factor inhibitors. ECG, electrocardiogram; M, months; NP, natriuretic peptides; QTc, corrected QT interval; TTE, transthoracic echocardiography; VEGFi, vascular endothelial growth factor inhibitors. aIn patients treated with VEGFi at moderate or high risk of QTc prolongation, ECG is recommended (Class I, Level C) monthly during the ﬁrst 3 months and every 3–6 months thereafter (Section 6.4). Consider an ECG 2 weeks after starting treatment in high-risk patients and new monitoring in the case of any dose increase (see Section 6.4.2). bCardiac magnetic resonance should be considered for the assessment of cardiac function when TTE is unavailable or not diagnostic. cMeasurement of NP is recommended in all patients with cancer if these biomarkers are going to be used during treatment monitoring. dTTE and NP should be considered at 4 weeks after starting treatment in very high-risk patients.',
      ),
      TherapyGuidelinesSection(
        header: 'Table 10 — Recommandations',
        assets: [
          'assets/images/vegfi/vegfi_table10.1.png',
          'assets/images/vegfi/vegfi_table10.2.png',
        ],
        caption:
        'BP, blood pressure; ECG, electrocardiogram; NP, natriuretic peptides; QTc, corrected QT interval; QTcF, corrected QT interval using Fridericia correction; VEGFi, vascular endothelial growth factor inhibitors. aClass of recommendation. bLevel of evidence. cQTc interval using Fridericia correction (QTcF = QT/3√RR) is the preferred method. dConsider an ECG 2 weeks after starting treatment in high-risk patients and new monitoring in the case of any dose increase (see Section 6.4.2). eAn additional echocardiography 4 weeks after starting treatment should be considered in selected high- and very high-risk patients according to local availability, especially if cardiac biomarker surveillance is not available.',
      ),
    ],
  ),
];

TherapyGuidelineTabData? guidelinesDataForTherapy(TherapyClass therapy) {
  final label = switch (therapy) {
    TherapyClass.anthracyclines => 'Anthracyclines',
    TherapyClass.her2 => 'HER2-i',
    TherapyClass.vegfi => 'VEGF-i',
    TherapyClass.bcrAbl => 'BCR-ABL',
    TherapyClass.proteasome => 'Proteasom-i',
    TherapyClass.rafMek => 'RAF-MEK-i',
  };

  for (final d in kTherapyGuidelinesData) {
    if (d.tabLabel == label) return d;
  }
  return null;
}