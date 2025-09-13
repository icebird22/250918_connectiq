// Type definitions for ConnectIQ Email Platform

export interface Bindings {
  DB: D1Database;
  MICROSOFT_TOKEN?: string;
  OPENAI_API_KEY?: string;
}

export interface Email {
  id: string;
  threadId?: string;
  folder: string;
  subject: string;
  bodyPreview: string;
  bodyText?: string;
  bodyHtml?: string;
  fromEmail: string;
  fromName?: string;
  toEmails: string[];
  ccEmails?: string[];
  importance: 'High' | 'Normal' | 'Low';
  hasAttachments: boolean;
  attachments?: Attachment[];
  isRead: boolean;
  isFlagged: boolean;
  isDraft: boolean;
  receivedDateTime: string;
  sentDateTime?: string;
  categories?: number[];
  typeId?: number;
  leadStatus?: string;
  requiresResponse?: boolean;
}

export interface Attachment {
  name: string;
  size: number;
  contentType: string;
  contentId?: string;
}

export interface Contact {
  id?: number;
  email: string;
  name?: string;
  organization?: string;
  emailCount: number;
  isInternal: boolean;
}

export interface ImportRequest {
  folder?: string;  // Kept for backward compatibility
  folders?: string[];  // New: array of folders for multi-select
  limit?: number;
  skipToken?: string;
  startDate?: string;
  endDate?: string;
}

export interface ImportStatus {
  id?: number;
  status: 'pending' | 'running' | 'completed' | 'failed';
  totalEmails: number;
  importedEmails: number;
  duplicates: number;
  errors: number;
  startedAt: string;
  completedAt?: string;
  errorLog?: any[];
}

export interface SearchRequest {
  query?: string;
  filters?: {
    folder?: string;
    fromEmail?: string;
    hasAttachments?: boolean;
    importance?: string;
    leadStatus?: string;
    requiresResponse?: boolean;
    startDate?: string;
    endDate?: string;
    category?: string;
    type?: string;
  };
  limit?: number;
  offset?: number;
  sortBy?: 'date' | 'relevance';
  sortOrder?: 'asc' | 'desc';
}

export interface AnalyticsData {
  totalEmails: number;
  emailsReceived: number;
  emailsSent: number;
  uniqueContacts: number;
  responseRequired: number;
  topSenders: { email: string; count: number }[];
  topCategories: { name: string; count: number }[];
  leadStats: { status: string; count: number }[];
}