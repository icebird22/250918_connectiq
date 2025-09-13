// Email Processing and Analytics Service
import { Email, AnalyticsData } from '../types';

export class EmailProcessor {
  private db: D1Database;

  constructor(db: D1Database) {
    this.db = db;
  }

  async saveEmails(emails: Email[]): Promise<{ saved: number, duplicates: number }> {
    let saved = 0;
    let duplicates = 0;

    for (const email of emails) {
      try {
        // Check for duplicate
        const existing = await this.db.prepare(
          'SELECT id FROM emails WHERE email_hash = ?'
        ).bind(email.emailHash).first();

        if (existing) {
          duplicates++;
          continue;
        }

        // Insert email
        await this.db.prepare(`
          INSERT INTO emails (
            id, thread_id, folder, subject, body_preview, body_text, body_html,
            from_email, from_name, to_emails, cc_emails, importance,
            has_attachments, attachments, is_read, is_flagged, is_draft,
            received_datetime, sent_datetime, email_hash, categories_json
          ) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)
        `).bind(
          email.id,
          email.threadId || null,
          email.folder,
          email.subject,
          email.bodyPreview,
          email.bodyText,
          email.bodyHtml || null,
          email.fromEmail,
          email.fromName || null,
          JSON.stringify(email.toEmails),
          JSON.stringify(email.ccEmails || []),
          email.importance,
          email.hasAttachments ? 1 : 0,
          JSON.stringify(email.attachments || []),
          email.isRead ? 1 : 0,
          email.isFlagged ? 1 : 0,
          email.isDraft ? 1 : 0,
          email.receivedDateTime,
          email.sentDateTime || null,
          email.emailHash,
          JSON.stringify(email.categories || [])
        ).run();

        saved++;

        // Auto-categorize email
        await this.categorizeEmail(email);
        
        // Check if response is required
        await this.checkResponseRequired(email);

      } catch (error) {
        console.error(`Error saving email ${email.id}:`, error);
      }
    }

    return { saved, duplicates };
  }

  private async categorizeEmail(email: Email) {
    // Simple rule-based categorization
    let categoryId = 6; // Default: Sonstiges
    let typeId = 5; // Default: Tools
    let leadStatus = null;

    const subject = email.subject.toLowerCase();
    const body = (email.bodyText || '').toLowerCase();
    const fromDomain = email.fromEmail.split('@')[1]?.toLowerCase();

    // Categorization rules
    if (subject.includes('lead') || body.includes('opportunity') || body.includes('interesse')) {
      categoryId = 2; // Lead
      leadStatus = 'Nicht bearbeitet';
    } else if (subject.includes('projekt') || subject.includes('project')) {
      categoryId = 3; // Projekt
    } else if (subject.includes('newsletter') || fromDomain?.includes('mailchimp')) {
      categoryId = 5; // Newsletter
    } else if (subject.includes('meeting') || subject.includes('termin')) {
      categoryId = 4; // Admin
    }

    // Type detection
    if (fromDomain === 'pwc.com') {
      typeId = 3; // Intern
    } else if (email.fromEmail.includes('noreply') || email.fromEmail.includes('no-reply')) {
      typeId = 5; // Tools
    } else if (fromDomain?.includes('partner')) {
      typeId = 2; // Partner
    } else {
      typeId = 1; // Kunden
    }

    // Update email with categorization
    await this.db.prepare(`
      UPDATE emails 
      SET type_id = ?, lead_status = ?
      WHERE id = ?
    `).bind(typeId, leadStatus, email.id).run();
  }

  private async checkResponseRequired(email: Email) {
    // Check if email requires response
    let requiresResponse = false;

    // Check if user is directly addressed in To field
    const userEmail = 'martin.x.schmid@pwc.com'; // This should come from config
    if (email.toEmails.includes(userEmail)) {
      // Check for question marks or action words
      const body = (email.bodyText || '').toLowerCase();
      const questionWords = ['?', 'please', 'bitte', 'could you', 'können sie', 'would you'];
      
      requiresResponse = questionWords.some(word => body.includes(word));
    }

    if (requiresResponse) {
      await this.db.prepare(`
        UPDATE emails SET requires_response = 1 WHERE id = ?
      `).bind(email.id).run();
    }
  }

  async getAnalytics(dateRange?: { start: string, end: string }): Promise<AnalyticsData> {
    // Get basic counts
    const totalEmails = await this.db.prepare(
      'SELECT COUNT(*) as count FROM emails'
    ).first() as any;

    const uniqueContacts = await this.db.prepare(
      'SELECT COUNT(DISTINCT from_email) as count FROM emails'
    ).first() as any;

    const responseRequired = await this.db.prepare(
      'SELECT COUNT(*) as count FROM emails WHERE requires_response = 1'
    ).first() as any;

    // Get top senders
    const topSenders = await this.db.prepare(`
      SELECT from_email as email, from_name as name, COUNT(*) as count
      FROM emails
      GROUP BY from_email
      ORDER BY count DESC
      LIMIT 10
    `).all() as any;

    // Get category distribution
    const categoryStats = await this.db.prepare(`
      SELECT et.name, COUNT(e.id) as count
      FROM emails e
      LEFT JOIN email_types et ON e.type_id = et.id
      GROUP BY e.type_id, et.name
      ORDER BY count DESC
    `).all() as any;

    // Get lead status distribution
    const leadStats = await this.db.prepare(`
      SELECT lead_status as status, COUNT(*) as count
      FROM emails
      WHERE lead_status IS NOT NULL
      GROUP BY lead_status
      ORDER BY count DESC
    `).all() as any;

    return {
      totalEmails: totalEmails?.count || 0,
      emailsReceived: totalEmails?.count || 0, // Simplified for now
      emailsSent: 0, // Would need sent folder data
      uniqueContacts: uniqueContacts?.count || 0,
      responseRequired: responseRequired?.count || 0,
      topSenders: topSenders?.results || [],
      topCategories: categoryStats?.results?.map((c: any) => ({ 
        name: c.name || 'Unknown', 
        count: c.count 
      })) || [],
      leadStats: leadStats?.results || []
    };
  }
}