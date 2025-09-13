// Natural Language Search Engine
import { SearchRequest } from '../types';

export class SearchEngine {
  private db: D1Database;

  constructor(db: D1Database) {
    this.db = db;
  }

  async search(request: SearchRequest): Promise<any> {
    const limit = Math.min(request.limit || 50, 100);
    const offset = request.offset || 0;

    // Build the base query
    let query = `
      SELECT 
        e.id, e.subject, e.body_preview, e.from_email, e.from_name,
        e.received_datetime, e.importance, e.has_attachments, e.folder,
        e.lead_status, e.requires_response, et.name as type_name
      FROM emails e
      LEFT JOIN email_types et ON e.type_id = et.id
    `;

    const conditions: string[] = [];
    const params: any[] = [];

    // Full-text search if query provided
    if (request.query) {
      // Use FTS5 for full-text search
      query = `
        SELECT 
          e.id, e.subject, e.body_preview, e.from_email, e.from_name,
          e.received_datetime, e.importance, e.has_attachments, e.folder,
          e.lead_status, e.requires_response, et.name as type_name
        FROM emails e
        LEFT JOIN email_types et ON e.type_id = et.id
        WHERE e.id IN (
          SELECT email_id FROM emails_fts 
          WHERE emails_fts MATCH ?
        )
      `;
      params.push(this.prepareFTSQuery(request.query));
    }

    // Apply filters
    if (request.filters) {
      if (request.filters.folder) {
        conditions.push('e.folder = ?');
        params.push(request.filters.folder);
      }

      if (request.filters.fromEmail) {
        conditions.push('e.from_email LIKE ?');
        params.push(`%${request.filters.fromEmail}%`);
      }

      if (request.filters.hasAttachments !== undefined) {
        conditions.push('e.has_attachments = ?');
        params.push(request.filters.hasAttachments ? 1 : 0);
      }

      if (request.filters.importance) {
        conditions.push('e.importance = ?');
        params.push(request.filters.importance);
      }

      if (request.filters.leadStatus) {
        conditions.push('e.lead_status = ?');
        params.push(request.filters.leadStatus);
      }

      if (request.filters.requiresResponse !== undefined) {
        conditions.push('e.requires_response = ?');
        params.push(request.filters.requiresResponse ? 1 : 0);
      }

      if (request.filters.startDate) {
        conditions.push('e.received_datetime >= ?');
        params.push(request.filters.startDate);
      }

      if (request.filters.endDate) {
        conditions.push('e.received_datetime <= ?');
        params.push(request.filters.endDate);
      }

      if (request.filters.type) {
        conditions.push('et.name = ?');
        params.push(request.filters.type);
      }
    }

    // Add WHERE clause if conditions exist
    if (conditions.length > 0 && !request.query) {
      query += ' WHERE ' + conditions.join(' AND ');
    } else if (conditions.length > 0) {
      query += ' AND ' + conditions.join(' AND ');
    }

    // Add sorting
    const sortBy = request.sortBy || 'date';
    const sortOrder = request.sortOrder || 'desc';
    
    if (sortBy === 'date') {
      query += ' ORDER BY e.received_datetime ' + sortOrder.toUpperCase();
    } else if (sortBy === 'relevance' && request.query) {
      // FTS5 provides relevance ranking by default
      query += ' ORDER BY rank';
    }

    // Add pagination
    query += ' LIMIT ? OFFSET ?';
    params.push(limit, offset);

    // Execute query
    const stmt = this.db.prepare(query);
    const results = await stmt.bind(...params).all();

    // Get total count for pagination
    let countQuery = '';
    let countParams: any[] = [];
    
    if (request.query) {
      // Count with FTS
      countQuery = `
        SELECT COUNT(*) as total 
        FROM emails e 
        LEFT JOIN email_types et ON e.type_id = et.id
        WHERE e.id IN (
          SELECT email_id FROM emails_fts 
          WHERE emails_fts MATCH ?
        )
      `;
      countParams.push(this.prepareFTSQuery(request.query));
      
      if (conditions.length > 0) {
        countQuery += ' AND ' + conditions.join(' AND ');
        // Add filter params - they start after the FTS param
        // params structure when FTS: [fts_query, ...filter_params, limit, offset]
        const filterParamsCount = conditions.length;
        if (filterParamsCount > 0) {
          countParams.push(...params.slice(1, 1 + filterParamsCount));
        }
      }
    } else {
      // Count without FTS
      countQuery = 'SELECT COUNT(*) as total FROM emails e LEFT JOIN email_types et ON e.type_id = et.id';
      if (conditions.length > 0) {
        countQuery += ' WHERE ' + conditions.join(' AND ');
      }
      countParams = params.slice(0, -2); // Remove limit and offset
    }
    
    const countStmt = this.db.prepare(countQuery);
    const countResult = await countStmt.bind(...countParams).first() as any;

    return {
      emails: results.results || [],
      total: countResult?.total || 0,
      page: Math.floor(offset / limit) + 1,
      pageSize: limit,
      totalPages: Math.ceil((countResult?.total || 0) / limit)
    };
  }

  private prepareFTSQuery(query: string): string {
    // Prepare query for FTS5
    // Remove special characters and add wildcards
    const cleaned = query.replace(/[^\w\s]/g, ' ').trim();
    const words = cleaned.split(/\s+/);
    
    // Create FTS5 query with OR logic for each word
    return words.map(word => `"${word}"*`).join(' OR ');
  }

  async parseNaturalQuery(nlQuery: string): Promise<SearchRequest> {
    const query = nlQuery.toLowerCase();
    const request: SearchRequest = {};

    // Parse time ranges
    if (query.includes('letzten 3 monate') || query.includes('last 3 months')) {
      const threeMonthsAgo = new Date();
      threeMonthsAgo.setMonth(threeMonthsAgo.getMonth() - 3);
      request.filters = {
        startDate: threeMonthsAgo.toISOString()
      };
    }

    // Parse person names
    const nameMatch = query.match(/von\s+(\w+)|from\s+(\w+)/i);
    if (nameMatch) {
      const name = nameMatch[1] || nameMatch[2];
      request.filters = { ...request.filters, fromEmail: name };
    }

    // Parse lead queries
    if (query.includes('lead') || query.includes('leads')) {
      request.filters = { ...request.filters, leadStatus: 'Nicht bearbeitet' };
    }

    // Parse response required
    if (query.includes('antwort schuldig') || query.includes('response required')) {
      request.filters = { ...request.filters, requiresResponse: true };
    }

    // Extract any remaining search terms
    const searchTerms = query
      .replace(/letzten \d+ monate?|last \d+ months?|von \w+|from \w+|leads?|antwort schuldig|response required/gi, '')
      .trim();
    
    if (searchTerms) {
      request.query = searchTerms;
    }

    return request;
  }
}