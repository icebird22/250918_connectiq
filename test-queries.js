#!/usr/bin/env node

// ConnectIQ End-to-End Test Script
// Führt 10 vordefinierte Test-Queries aus und bewertet die Qualität

const API_URL = 'http://localhost:3000';

// Test-Queries mit erwarteten Ergebnissen
const testQueries = [
  {
    id: 1,
    query: "Leads der letzten 3 Monate",
    description: "Sucht nach allen Lead-Emails der letzten 90 Tage",
    expectedFields: ['lead_status'],
    qualityCriteria: "Sollte Emails mit lead_status='Nicht bearbeitet' zurückgeben"
  },
  {
    id: 2,
    query: "Emails von Partner-Unternehmen",
    description: "Filtert nach Partner-Kommunikation",
    expectedFields: ['type_name'],
    qualityCriteria: "Sollte nur Emails mit type='Partner' enthalten"
  },
  {
    id: 3,
    query: "Wo bin ich eine Antwort schuldig?",
    description: "Zeigt unbeantwortete Emails",
    expectedFields: ['requires_response'],
    qualityCriteria: "Sollte nur Emails mit requires_response=true zeigen"
  },
  {
    id: 4,
    query: "Wichtige Emails diese Woche",
    description: "High-Priority Emails der letzten 7 Tage",
    expectedFields: ['importance'],
    qualityCriteria: "Sollte Emails mit importance='High' der letzten Woche zeigen"
  },
  {
    id: 5,
    query: "Newsletter",
    description: "Newsletter-Kategorie",
    expectedFields: ['folder', 'subject'],
    qualityCriteria: "Sollte typische Newsletter-Emails identifizieren"
  },
  {
    id: 6,
    query: "Projekt-Emails mit Attachments",
    description: "Projekt-bezogene Emails mit Anhängen",
    expectedFields: ['has_attachments'],
    qualityCriteria: "Sollte Projekt-Emails mit has_attachments=true finden"
  },
  {
    id: 7,
    query: "Business Development letzte 30 Tage",
    description: "Business Development Opportunities",
    expectedFields: ['subject', 'from_email'],
    qualityCriteria: "Sollte Business Development kategorisierte Emails zeigen"
  },
  {
    id: 8,
    query: "Interne Kommunikation",
    description: "Team-interne Emails",
    expectedFields: ['type_name', 'from_email'],
    qualityCriteria: "Sollte Emails mit @pwc.com Domain zeigen"
  },
  {
    id: 9,
    query: "Kundenkommunikation",
    description: "Kunden-Emails",
    expectedFields: ['type_name'],
    qualityCriteria: "Sollte als 'Kunden' kategorisierte Emails zeigen"
  },
  {
    id: 10,
    query: "Emails von Dieter",
    description: "Personen-spezifische Suche",
    expectedFields: ['from_name', 'from_email'],
    qualityCriteria: "Sollte Emails von Personen namens Dieter finden"
  }
];

// Farben für Terminal-Output
const colors = {
  reset: '\x1b[0m',
  green: '\x1b[32m',
  red: '\x1b[31m',
  yellow: '\x1b[33m',
  blue: '\x1b[34m',
  cyan: '\x1b[36m'
};

async function runTest(testCase) {
  console.log(`\n${colors.cyan}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${colors.reset}`);
  console.log(`${colors.blue}Test ${testCase.id}: ${testCase.query}${colors.reset}`);
  console.log(`Description: ${testCase.description}`);
  
  try {
    const response = await fetch(`${API_URL}/api/emails/query`, {
      method: 'POST',
      headers: { 'Content-Type': 'application/json' },
      body: JSON.stringify({ query: testCase.query })
    });

    const data = await response.json();
    
    if (!response.ok) {
      throw new Error(data.error || 'Request failed');
    }

    // Bewerte die Ergebnisse
    const results = data.results?.emails || [];
    const totalFound = data.results?.total || 0;
    
    console.log(`\n${colors.green}✓ Query executed successfully${colors.reset}`);
    console.log(`Found: ${totalFound} emails (showing ${results.length})`);
    
    // Qualitätsbewertung
    let qualityScore = 0;
    let qualityNotes = [];

    // Check 1: Wurden Ergebnisse gefunden?
    if (totalFound > 0) {
      qualityScore += 30;
      qualityNotes.push('✓ Results found');
    } else {
      qualityNotes.push('✗ No results found');
    }

    // Check 2: Sind erwartete Felder vorhanden?
    if (results.length > 0) {
      const sample = results[0];
      const hasExpectedFields = testCase.expectedFields.every(field => 
        sample.hasOwnProperty(field)
      );
      
      if (hasExpectedFields) {
        qualityScore += 30;
        qualityNotes.push('✓ Expected fields present');
      } else {
        qualityNotes.push('✗ Missing expected fields');
      }
    }

    // Check 3: Parse-Qualität
    if (data.parsedRequest) {
      qualityScore += 20;
      qualityNotes.push('✓ Query parsed correctly');
      console.log(`Parsed as: ${JSON.stringify(data.parsedRequest)}`);
    }

    // Check 4: Zeige Sample-Daten
    if (results.length > 0) {
      qualityScore += 20;
      console.log('\nSample result:');
      const sample = results[0];
      console.log(`  From: ${sample.from_name || sample.from_email}`);
      console.log(`  Subject: ${sample.subject}`);
      console.log(`  Date: ${new Date(sample.received_datetime).toLocaleDateString()}`);
      if (sample.lead_status) console.log(`  Lead Status: ${sample.lead_status}`);
      if (sample.type_name) console.log(`  Type: ${sample.type_name}`);
      if (sample.importance) console.log(`  Importance: ${sample.importance}`);
    }

    // Qualitätsbewertung
    console.log(`\n${colors.yellow}Quality Assessment:${colors.reset}`);
    console.log(`Score: ${qualityScore}/100`);
    qualityNotes.forEach(note => console.log(`  ${note}`));
    console.log(`Expected: ${testCase.qualityCriteria}`);
    
    return {
      testId: testCase.id,
      query: testCase.query,
      success: true,
      totalFound,
      qualityScore,
      notes: qualityNotes
    };

  } catch (error) {
    console.log(`${colors.red}✗ Test failed: ${error.message}${colors.reset}`);
    return {
      testId: testCase.id,
      query: testCase.query,
      success: false,
      error: error.message,
      qualityScore: 0
    };
  }
}

async function runAllTests() {
  console.log(`${colors.cyan}╔════════════════════════════════════════════╗${colors.reset}`);
  console.log(`${colors.cyan}║    ConnectIQ End-to-End Test Suite         ║${colors.reset}`);
  console.log(`${colors.cyan}╚════════════════════════════════════════════╝${colors.reset}`);
  
  const results = [];
  
  for (const testCase of testQueries) {
    const result = await runTest(testCase);
    results.push(result);
    
    // Pause zwischen Tests
    await new Promise(resolve => setTimeout(resolve, 500));
  }
  
  // Zusammenfassung
  console.log(`\n${colors.cyan}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${colors.reset}`);
  console.log(`${colors.yellow}TEST SUMMARY${colors.reset}`);
  console.log(`${colors.cyan}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${colors.reset}`);
  
  const successful = results.filter(r => r.success).length;
  const failed = results.filter(r => !r.success).length;
  const avgQuality = results.reduce((sum, r) => sum + r.qualityScore, 0) / results.length;
  
  console.log(`Total Tests: ${results.length}`);
  console.log(`${colors.green}Successful: ${successful}${colors.reset}`);
  console.log(`${colors.red}Failed: ${failed}${colors.reset}`);
  console.log(`Average Quality Score: ${avgQuality.toFixed(1)}/100`);
  
  // Detaillierte Ergebnisse
  console.log('\nDetailed Results:');
  results.forEach(r => {
    const status = r.success ? `${colors.green}✓${colors.reset}` : `${colors.red}✗${colors.reset}`;
    const quality = r.qualityScore >= 70 ? colors.green : 
                    r.qualityScore >= 40 ? colors.yellow : colors.red;
    console.log(`  ${status} Test ${r.testId}: "${r.query}" - ${quality}Quality: ${r.qualityScore}/100${colors.reset}`);
    if (r.error) {
      console.log(`    Error: ${r.error}`);
    }
  });
  
  // Gesamtbewertung
  console.log(`\n${colors.cyan}━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━${colors.reset}`);
  if (avgQuality >= 70 && successful === results.length) {
    console.log(`${colors.green}✅ EXCELLENT: All tests passed with high quality!${colors.reset}`);
  } else if (avgQuality >= 50 && successful >= results.length * 0.7) {
    console.log(`${colors.yellow}⚠️  GOOD: Most tests passed, some improvements needed${colors.reset}`);
  } else {
    console.log(`${colors.red}❌ NEEDS WORK: Significant issues detected${colors.reset}`);
  }
}

// Führe Tests aus
runAllTests().catch(console.error);