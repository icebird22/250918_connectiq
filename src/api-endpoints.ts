// Email Search and Stats API Endpoints for ConnectIQ
import { Hono } from 'hono';
import type { D1Database } from '@cloudflare/workers-types';

type Bindings = {
  DB: D1Database;
};

export const emailApiRoutes = new Hono<{ Bindings: Bindings }>();

// Search emails endpoint
emailApiRoutes.get('/search', async (c) => {
  const { env } = c;
  
  try {
    // Get query parameters
    const q = c.req.query('q') || '';
    const from = c.req.query('from') || '';
    const to = c.req.query('to') || '';
    const subject = c.req.query('subject') || '';
    const startDate = c.req.query('start_date') || '';
    const endDate = c.req.query('end_date') || '';
    const hasAttachments = c.req.query('has_attachments') === 'true';
    const limit = parseInt(c.req.query('limit') || '50');
    const offset = parseInt(c.req.query('offset') || '0');

    // Build SQL query
    let sql = 'SELECT * FROM emails WHERE 1=1';
    const params: any[] = [];

    if (q) {
      sql += ' AND (subject LIKE ? OR body_preview LIKE ? OR body_text LIKE ?)';
      params.push(`%${q}%`, `%${q}%`, `%${q}%`);
    }

    if (from) {
      sql += ' AND (from_email LIKE ? OR from_name LIKE ?)';
      params.push(`%${from}%`, `%${from}%`);
    }

    if (to) {
      sql += ' AND to_emails LIKE ?';
      params.push(`%${to}%`);
    }

    if (subject) {
      sql += ' AND subject LIKE ?';
      params.push(`%${subject}%`);
    }

    if (startDate) {
      sql += ' AND received_datetime >= ?';
      params.push(startDate);
    }

    if (endDate) {
      sql += ' AND received_datetime <= ?';
      params.push(endDate);
    }

    if (hasAttachments) {
      sql += ' AND has_attachments = 1';
    }

    // Add ordering and pagination
    sql += ' ORDER BY received_datetime DESC LIMIT ? OFFSET ?';
    params.push(limit, offset);

    // Execute query
    const result = await env.DB.prepare(sql).bind(...params).all();

    // Get total count
    let countSql = 'SELECT COUNT(*) as total FROM emails WHERE 1=1';
    const countParams: any[] = [];

    if (q) {
      countSql += ' AND (subject LIKE ? OR body_preview LIKE ? OR body_text LIKE ?)';
      countParams.push(`%${q}%`, `%${q}%`, `%${q}%`);
    }

    if (from) {
      countSql += ' AND (from_email LIKE ? OR from_name LIKE ?)';
      countParams.push(`%${from}%`, `%${from}%`);
    }

    if (to) {
      countSql += ' AND to_emails LIKE ?';
      countParams.push(`%${to}%`);
    }

    if (subject) {
      countSql += ' AND subject LIKE ?';
      countParams.push(`%${subject}%`);
    }

    if (startDate) {
      countSql += ' AND received_datetime >= ?';
      countParams.push(startDate);
    }

    if (endDate) {
      countSql += ' AND received_datetime <= ?';
      countParams.push(endDate);
    }

    if (hasAttachments) {
      countSql += ' AND has_attachments = 1';
    }

    const countResult = await env.DB.prepare(countSql).bind(...countParams).first();
    const total = countResult?.total || 0;

    return c.json({
      emails: result.results,
      total,
      limit,
      offset
    });
  } catch (error) {
    console.error('Search error:', error);
    return c.json({ error: error.message }, 500);
  }
});

// Get email by ID
emailApiRoutes.get('/:id', async (c) => {
  const { env } = c;
  const id = c.req.param('id');
  
  try {
    const email = await env.DB.prepare('SELECT * FROM emails WHERE id = ?').bind(id).first();
    
    if (!email) {
      return c.json({ error: 'Email not found' }, 404);
    }
    
    return c.json(email);
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// Email statistics
emailApiRoutes.get('/stats', async (c) => {
  const { env } = c;
  const days = parseInt(c.req.query('days') || '30');
  
  try {
    const startDate = new Date();
    startDate.setDate(startDate.getDate() - days);
    
    // Get basic stats
    const stats = await env.DB.prepare(`
      SELECT 
        COUNT(*) as total_emails,
        SUM(CASE WHEN is_read = 0 THEN 1 ELSE 0 END) as unread_emails,
        SUM(CASE WHEN has_attachments = 1 THEN 1 ELSE 0 END) as emails_with_attachments
      FROM emails
      WHERE received_datetime >= ?
    `).bind(startDate.toISOString()).first();
    
    // Get top senders
    const topSenders = await env.DB.prepare(`
      SELECT 
        from_email as email,
        from_name as name,
        COUNT(*) as count
      FROM emails
      WHERE received_datetime >= ?
      GROUP BY from_email, from_name
      ORDER BY count DESC
      LIMIT 10
    `).bind(startDate.toISOString()).all();
    
    // Get emails by folder
    const byFolder = await env.DB.prepare(`
      SELECT 
        folder as folder_name,
        COUNT(*) as count
      FROM emails
      WHERE received_datetime >= ?
      GROUP BY folder
      ORDER BY count DESC
    `).bind(startDate.toISOString()).all();
    
    // Get emails by day
    const byDay = await env.DB.prepare(`
      SELECT 
        DATE(received_datetime) as date,
        COUNT(*) as count
      FROM emails
      WHERE received_datetime >= ?
      GROUP BY DATE(received_datetime)
      ORDER BY date DESC
      LIMIT 30
    `).bind(startDate.toISOString()).all();
    
    return c.json({
      total_emails: stats?.total_emails || 0,
      unread_emails: stats?.unread_emails || 0,
      emails_with_attachments: stats?.emails_with_attachments || 0,
      date_range: {
        start: startDate.toISOString().split('T')[0],
        end: new Date().toISOString().split('T')[0]
      },
      top_senders: topSenders.results,
      emails_by_folder: byFolder.results,
      emails_by_day: byDay.results
    });
  } catch (error) {
    console.error('Stats error:', error);
    return c.json({ error: error.message }, 500);
  }
});

// Aggregate by sender
emailApiRoutes.get('/aggregate/by-sender', async (c) => {
  const { env } = c;
  const days = parseInt(c.req.query('days') || '30');
  const limit = parseInt(c.req.query('limit') || '20');
  
  try {
    const startDate = new Date();
    startDate.setDate(startDate.getDate() - days);
    
    const result = await env.DB.prepare(`
      SELECT 
        from_email,
        from_name,
        COUNT(*) as email_count,
        MAX(received_datetime) as last_email_date
      FROM emails
      WHERE received_datetime >= ?
      GROUP BY from_email, from_name
      ORDER BY email_count DESC
      LIMIT ?
    `).bind(startDate.toISOString(), limit).all();
    
    return c.json({
      senders: result.results
    });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// Aggregate by date
emailApiRoutes.get('/aggregate/by-date', async (c) => {
  const { env } = c;
  const days = parseInt(c.req.query('days') || '30');
  
  try {
    const startDate = new Date();
    startDate.setDate(startDate.getDate() - days);
    
    const result = await env.DB.prepare(`
      SELECT 
        DATE(received_datetime) as date,
        COUNT(*) as email_count,
        SUM(CASE WHEN has_attachments = 1 THEN 1 ELSE 0 END) as with_attachments
      FROM emails
      WHERE received_datetime >= ?
      GROUP BY DATE(received_datetime)
      ORDER BY date DESC
    `).bind(startDate.toISOString()).all();
    
    return c.json({
      dates: result.results
    });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// Aggregate by domain
emailApiRoutes.get('/aggregate/by-domain', async (c) => {
  const { env } = c;
  const days = parseInt(c.req.query('days') || '30');
  const limit = parseInt(c.req.query('limit') || '20');
  
  try {
    const startDate = new Date();
    startDate.setDate(startDate.getDate() - days);
    
    const result = await env.DB.prepare(`
      SELECT 
        SUBSTR(from_email, INSTR(from_email, '@') + 1) as domain,
        COUNT(*) as email_count,
        COUNT(DISTINCT from_email) as unique_senders,
        MAX(received_datetime) as last_email_date
      FROM emails
      WHERE received_datetime >= ? AND from_email LIKE '%@%'
      GROUP BY domain
      ORDER BY email_count DESC
      LIMIT ?
    `).bind(startDate.toISOString(), limit).all();
    
    return c.json({
      domains: result.results
    });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});

// Get email thread
emailApiRoutes.get('/threads/:conversationId', async (c) => {
  const { env } = c;
  const conversationId = c.req.param('conversationId');
  
  try {
    const emails = await env.DB.prepare(`
      SELECT * FROM emails 
      WHERE thread_id = ?
      ORDER BY received_datetime ASC
    `).bind(conversationId).all();
    
    if (!emails.results || emails.results.length === 0) {
      return c.json({ error: 'Thread not found' }, 404);
    }
    
    const participantEmails = new Set();
    emails.results.forEach((email: any) => {
      if (email.from_email) participantEmails.add(email.from_email);
    });
    
    return c.json({
      conversation_id: conversationId,
      subject: emails.results[0].subject,
      participant_count: participantEmails.size,
      email_count: emails.results.length,
      emails: emails.results
    });
  } catch (error) {
    return c.json({ error: error.message }, 500);
  }
});