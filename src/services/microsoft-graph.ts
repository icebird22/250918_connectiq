// Microsoft Graph API Service for Email Import
import { Email, ImportRequest, Attachment } from '../types';
import crypto from 'crypto';

export class MicrosoftGraphService {
  private token: string;
  private baseUrl = 'https://graph.microsoft.com/v1.0';

  constructor(token: string) {
    this.token = token;
  }

  async validateToken(): Promise<boolean> {
    try {
      const response = await fetch(`${this.baseUrl}/me`, {
        headers: {
          'Authorization': `Bearer ${this.token}`
        }
      });
      return response.ok;
    } catch {
      return false;
    }
  }

  async getUserInfo() {
    const response = await fetch(`${this.baseUrl}/me`, {
      headers: {
        'Authorization': `Bearer ${this.token}`
      }
    });

    if (!response.ok) {
      throw new Error(`Failed to get user info: ${response.statusText}`);
    }

    return response.json();
  }

  async getMailFolders() {
    const response = await fetch(`${this.baseUrl}/me/mailFolders`, {
      headers: {
        'Authorization': `Bearer ${this.token}`
      }
    });

    if (!response.ok) {
      throw new Error(`Failed to get mail folders: ${response.statusText}`);
    }

    return response.json();
  }

  async importEmails(request: ImportRequest): Promise<{ emails: Email[], nextLink?: string }> {
    const folder = request.folder || 'Inbox';
    const limit = Math.min(request.limit || 50, 50); // Max 50 per request for Workers
    
    // Build query parameters
    const params = new URLSearchParams({
      '$top': limit.toString(),
      '$select': 'id,conversationId,subject,bodyPreview,body,from,toRecipients,ccRecipients,importance,hasAttachments,isRead,flag,isDraft,receivedDateTime,sentDateTime,replyTo,categories',
      '$orderby': 'receivedDateTime desc',
      '$expand': 'attachments($select=name,size,contentType)'
    });

    // Add date filters if provided
    const filters: string[] = [];
    if (request.startDate) {
      filters.push(`receivedDateTime ge ${request.startDate}`);
    }
    if (request.endDate) {
      filters.push(`receivedDateTime le ${request.endDate}`);
    }
    if (filters.length > 0) {
      params.append('$filter', filters.join(' and '));
    }

    // Use skipToken for pagination if provided
    let url = `${this.baseUrl}/me/mailFolders/${folder}/messages?${params.toString()}`;
    if (request.skipToken) {
      url = request.skipToken; // Use the full nextLink URL
    }

    const response = await fetch(url, {
      headers: {
        'Authorization': `Bearer ${this.token}`,
        'Prefer': 'outlook.body-content-type="text"' // Get plain text body
      }
    });

    if (!response.ok) {
      const error = await response.text();
      throw new Error(`Failed to import emails: ${response.status} - ${error}`);
    }

    const data = await response.json();
    
    // Transform Microsoft Graph emails to our format
    const emails: Email[] = data.value.map((email: any) => this.transformEmail(email, folder));

    return {
      emails,
      nextLink: data['@odata.nextLink']
    };
  }

  private transformEmail(graphEmail: any, folder: string): Email {
    // Generate hash for duplicate detection
    const hashContent = `${graphEmail.id}-${graphEmail.receivedDateTime}`;
    const emailHash = crypto.createHash('sha256').update(hashContent).digest('hex');

    // Transform attachments
    const attachments: Attachment[] = graphEmail.attachments?.map((att: any) => ({
      name: att.name,
      size: att.size,
      contentType: att.contentType,
      contentId: att.id // Use id instead of contentId
    })) || [];

    return {
      id: graphEmail.id,
      threadId: graphEmail.conversationId,
      folder,
      subject: graphEmail.subject || '(No Subject)',
      bodyPreview: graphEmail.bodyPreview || '',
      bodyText: graphEmail.body?.content || graphEmail.bodyPreview || '',
      bodyHtml: graphEmail.body?.contentType === 'html' ? graphEmail.body.content : undefined,
      fromEmail: graphEmail.from?.emailAddress?.address || 'unknown@unknown.com',
      fromName: graphEmail.from?.emailAddress?.name,
      toEmails: graphEmail.toRecipients?.map((r: any) => r.emailAddress?.address).filter(Boolean) || [],
      ccEmails: graphEmail.ccRecipients?.map((r: any) => r.emailAddress?.address).filter(Boolean) || [],
      importance: graphEmail.importance || 'Normal',
      hasAttachments: graphEmail.hasAttachments || false,
      attachments,
      isRead: graphEmail.isRead || false,
      isFlagged: graphEmail.flag?.flagStatus === 'flagged' || false,
      isDraft: graphEmail.isDraft || false,
      receivedDateTime: graphEmail.receivedDateTime,
      sentDateTime: graphEmail.sentDateTime,
      categories: graphEmail.categories || [],
      emailHash
    } as any;
  }

  async getEmailDetails(emailId: string): Promise<Email> {
    const response = await fetch(`${this.baseUrl}/me/messages/${emailId}?$expand=attachments`, {
      headers: {
        'Authorization': `Bearer ${this.token}`,
        'Prefer': 'outlook.body-content-type="text"'
      }
    });

    if (!response.ok) {
      throw new Error(`Failed to get email details: ${response.statusText}`);
    }

    const email = await response.json();
    return this.transformEmail(email, 'Unknown');
  }
}