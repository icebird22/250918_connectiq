INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-251', 'conv-83', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 251', '<p>Content 251</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      0, 1,
      '2025-04-05T11:17:46.685Z', '2025-04-05T11:17:46.685Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-252', 'conv-84', 'Projektupdate: Migration abgeschlossen',
      'Preview 252', '<p>Content 252</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-03T13:43:16.812Z', '2025-08-03T13:43:16.812Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-253', 'conv-84', 'Meeting-Einladung: Business Development',
      'Preview 253', '<p>Content 253</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-26T22:15:56.596Z', '2025-04-26T22:15:56.596Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-254', 'conv-84', 'Wichtig: Vertragsverlängerung',
      'Preview 254', '<p>Content 254</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-07T16:07:40.574Z', '2025-05-07T16:07:40.574Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-255', 'conv-85', 'Newsletter: Neue Features',
      'Preview 255', '<p>Content 255</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-06T04:42:31.641Z', '2025-08-06T04:42:31.641Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-256', 'conv-85', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 256', '<p>Content 256</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-07T06:53:33.497Z', '2025-05-07T06:53:33.497Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-257', 'conv-85', 'Projektupdate: Migration abgeschlossen',
      'Preview 257', '<p>Content 257</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-09T13:13:09.467Z', '2025-06-09T13:13:09.467Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-258', 'conv-86', 'Meeting-Einladung: Business Development',
      'Preview 258', '<p>Content 258</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-24T04:09:46.037Z', '2025-07-24T04:09:46.037Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-259', 'conv-86', 'Wichtig: Vertragsverlängerung',
      'Preview 259', '<p>Content 259</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-08-25T19:45:46.337Z', '2025-08-25T19:45:46.337Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-260', 'conv-86', 'Newsletter: Neue Features',
      'Preview 260', '<p>Content 260</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-22T05:40:56.128Z', '2025-07-22T05:40:56.128Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-261', 'conv-87', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 261', '<p>Content 261</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-05-02T21:55:28.307Z', '2025-05-02T21:55:28.307Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-262', 'conv-87', 'Projektupdate: Migration abgeschlossen',
      'Preview 262', '<p>Content 262</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-25T20:38:24.648Z', '2025-04-25T20:38:24.648Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-263', 'conv-87', 'Meeting-Einladung: Business Development',
      'Preview 263', '<p>Content 263</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-08-21T12:43:27.444Z', '2025-08-21T12:43:27.444Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-264', 'conv-88', 'Wichtig: Vertragsverlängerung',
      'Preview 264', '<p>Content 264</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-14T23:18:08.160Z', '2025-05-14T23:18:08.160Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-265', 'conv-88', 'Newsletter: Neue Features',
      'Preview 265', '<p>Content 265</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-28T08:33:20.027Z', '2025-07-28T08:33:20.027Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-266', 'conv-88', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 266', '<p>Content 266</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-04-04T04:31:45.162Z', '2025-04-04T04:31:45.162Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-267', 'conv-89', 'Projektupdate: Migration abgeschlossen',
      'Preview 267', '<p>Content 267</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-07-11T02:18:09.053Z', '2025-07-11T02:18:09.053Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-268', 'conv-89', 'Meeting-Einladung: Business Development',
      'Preview 268', '<p>Content 268</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-10T20:49:11.778Z', '2025-04-10T20:49:11.778Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-269', 'conv-89', 'Wichtig: Vertragsverlängerung',
      'Preview 269', '<p>Content 269</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-06-27T04:34:09.977Z', '2025-06-27T04:34:09.977Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-270', 'conv-90', 'Newsletter: Neue Features',
      'Preview 270', '<p>Content 270</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-31T22:50:20.048Z', '2025-08-31T22:50:20.048Z',
      2, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-271', 'conv-90', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 271', '<p>Content 271</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-08-30T14:25:25.323Z', '2025-08-30T14:25:25.323Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-272', 'conv-90', 'Projektupdate: Migration abgeschlossen',
      'Preview 272', '<p>Content 272</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-08T20:45:44.654Z', '2025-05-08T20:45:44.654Z',
      4, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-273', 'conv-91', 'Meeting-Einladung: Business Development',
      'Preview 273', '<p>Content 273</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-15T17:52:17.852Z', '2025-04-15T17:52:17.852Z',
      5, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-274', 'conv-91', 'Wichtig: Vertragsverlängerung',
      'Preview 274', '<p>Content 274</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-14T16:42:42.645Z', '2025-05-14T16:42:42.645Z',
      6, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-275', 'conv-91', 'Newsletter: Neue Features',
      'Preview 275', '<p>Content 275</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-21T07:15:01.247Z', '2025-08-21T07:15:01.247Z',
      1, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-276', 'conv-92', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 276', '<p>Content 276</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-07-06T05:55:07.746Z', '2025-07-06T05:55:07.746Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-277', 'conv-92', 'Projektupdate: Migration abgeschlossen',
      'Preview 277', '<p>Content 277</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-29T22:18:06.548Z', '2025-06-29T22:18:06.548Z',
      3, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-278', 'conv-92', 'Meeting-Einladung: Business Development',
      'Preview 278', '<p>Content 278</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-04-22T21:27:34.377Z', '2025-04-22T21:27:34.377Z',
      4, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-279', 'conv-93', 'Wichtig: Vertragsverlängerung',
      'Preview 279', '<p>Content 279</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-04-08T06:19:45.162Z', '2025-04-08T06:19:45.162Z',
      5, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-280', 'conv-93', 'Newsletter: Neue Features',
      'Preview 280', '<p>Content 280</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-06-24T13:21:49.198Z', '2025-06-24T13:21:49.198Z',
      6, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-281', 'conv-93', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 281', '<p>Content 281</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-08-08T06:48:27.482Z', '2025-08-08T06:48:27.482Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-282', 'conv-94', 'Projektupdate: Migration abgeschlossen',
      'Preview 282', '<p>Content 282</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-09-10T16:51:11.379Z', '2025-09-10T16:51:11.379Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-283', 'conv-94', 'Meeting-Einladung: Business Development',
      'Preview 283', '<p>Content 283</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-07-29T07:46:22.323Z', '2025-07-29T07:46:22.323Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-284', 'conv-94', 'Wichtig: Vertragsverlängerung',
      'Preview 284', '<p>Content 284</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-08-09T10:42:31.215Z', '2025-08-09T10:42:31.215Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-285', 'conv-95', 'Newsletter: Neue Features',
      'Preview 285', '<p>Content 285</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-10T03:58:05.331Z', '2025-06-10T03:58:05.331Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-286', 'conv-95', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 286', '<p>Content 286</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-09-05T16:05:07.100Z', '2025-09-05T16:05:07.100Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-287', 'conv-95', 'Projektupdate: Migration abgeschlossen',
      'Preview 287', '<p>Content 287</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-04T10:14:25.034Z', '2025-09-04T10:14:25.034Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-288', 'conv-96', 'Meeting-Einladung: Business Development',
      'Preview 288', '<p>Content 288</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-21T08:46:29.034Z', '2025-03-21T08:46:29.034Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-289', 'conv-96', 'Wichtig: Vertragsverlängerung',
      'Preview 289', '<p>Content 289</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-05-20T03:23:36.557Z', '2025-05-20T03:23:36.557Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-290', 'conv-96', 'Newsletter: Neue Features',
      'Preview 290', '<p>Content 290</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-31T18:08:27.022Z', '2025-03-31T18:08:27.022Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-291', 'conv-97', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 291', '<p>Content 291</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-03-21T22:24:30.939Z', '2025-03-21T22:24:30.939Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-292', 'conv-97', 'Projektupdate: Migration abgeschlossen',
      'Preview 292', '<p>Content 292</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-21T20:43:27.268Z', '2025-05-21T20:43:27.268Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-293', 'conv-97', 'Meeting-Einladung: Business Development',
      'Preview 293', '<p>Content 293</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-30T05:01:08.997Z', '2025-03-30T05:01:08.997Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-294', 'conv-98', 'Wichtig: Vertragsverlängerung',
      'Preview 294', '<p>Content 294</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-04T16:18:05.750Z', '2025-04-04T16:18:05.750Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-295', 'conv-98', 'Newsletter: Neue Features',
      'Preview 295', '<p>Content 295</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-08T08:05:27.751Z', '2025-06-08T08:05:27.751Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-296', 'conv-98', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 296', '<p>Content 296</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-07-22T08:10:43.401Z', '2025-07-22T08:10:43.401Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-297', 'conv-99', 'Projektupdate: Migration abgeschlossen',
      'Preview 297', '<p>Content 297</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-07-24T22:07:04.162Z', '2025-07-24T22:07:04.162Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-298', 'conv-99', 'Meeting-Einladung: Business Development',
      'Preview 298', '<p>Content 298</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-21T05:46:55.115Z', '2025-06-21T05:46:55.115Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-299', 'conv-99', 'Wichtig: Vertragsverlängerung',
      'Preview 299', '<p>Content 299</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-07T20:16:07.303Z', '2025-04-07T20:16:07.303Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-300', 'conv-100', 'Newsletter: Neue Features',
      'Preview 300', '<p>Content 300</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-07-11T09:16:49.140Z', '2025-07-11T09:16:49.140Z',
      2, 5,
      NULL, 0
    );
