INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-451', 'conv-150', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 451', '<p>Content 451</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-05-18T18:44:12.416Z', '2025-05-18T18:44:12.416Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-452', 'conv-150', 'Projektupdate: Migration abgeschlossen',
      'Preview 452', '<p>Content 452</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-05-06T03:09:07.440Z', '2025-05-06T03:09:07.440Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-453', 'conv-151', 'Meeting-Einladung: Business Development',
      'Preview 453', '<p>Content 453</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-09-09T20:38:59.395Z', '2025-09-09T20:38:59.395Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-454', 'conv-151', 'Wichtig: Vertragsverlängerung',
      'Preview 454', '<p>Content 454</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-04T00:59:41.592Z', '2025-08-04T00:59:41.592Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-455', 'conv-151', 'Newsletter: Neue Features',
      'Preview 455', '<p>Content 455</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-15T15:34:04.771Z', '2025-06-15T15:34:04.771Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-456', 'conv-152', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 456', '<p>Content 456</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      0, 1,
      '2025-06-05T09:37:17.751Z', '2025-06-05T09:37:17.751Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-457', 'conv-152', 'Projektupdate: Migration abgeschlossen',
      'Preview 457', '<p>Content 457</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-16T21:14:06.386Z', '2025-06-16T21:14:06.386Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-458', 'conv-152', 'Meeting-Einladung: Business Development',
      'Preview 458', '<p>Content 458</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-20T06:18:14.611Z', '2025-06-20T06:18:14.611Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-459', 'conv-153', 'Wichtig: Vertragsverlängerung',
      'Preview 459', '<p>Content 459</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-04T00:37:02.795Z', '2025-08-04T00:37:02.795Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-460', 'conv-153', 'Newsletter: Neue Features',
      'Preview 460', '<p>Content 460</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-25T07:28:17.284Z', '2025-07-25T07:28:17.284Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-461', 'conv-153', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 461', '<p>Content 461</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-04-06T11:02:26.767Z', '2025-04-06T11:02:26.767Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-462', 'conv-154', 'Projektupdate: Migration abgeschlossen',
      'Preview 462', '<p>Content 462</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-29T00:04:50.692Z', '2025-03-29T00:04:50.692Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-463', 'conv-154', 'Meeting-Einladung: Business Development',
      'Preview 463', '<p>Content 463</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-07-30T07:18:01.991Z', '2025-07-30T07:18:01.991Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-464', 'conv-154', 'Wichtig: Vertragsverlängerung',
      'Preview 464', '<p>Content 464</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-25T07:59:58.381Z', '2025-08-25T07:59:58.381Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-465', 'conv-155', 'Newsletter: Neue Features',
      'Preview 465', '<p>Content 465</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-05-18T17:38:10.194Z', '2025-05-18T17:38:10.194Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-466', 'conv-155', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 466', '<p>Content 466</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      0, 1,
      '2025-05-06T05:06:54.032Z', '2025-05-06T05:06:54.032Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-467', 'conv-155', 'Projektupdate: Migration abgeschlossen',
      'Preview 467', '<p>Content 467</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-03T09:39:59.887Z', '2025-06-03T09:39:59.887Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-468', 'conv-156', 'Meeting-Einladung: Business Development',
      'Preview 468', '<p>Content 468</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-15T13:25:42.892Z', '2025-05-15T13:25:42.892Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-469', 'conv-156', 'Wichtig: Vertragsverlängerung',
      'Preview 469', '<p>Content 469</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-09-05T18:44:06.033Z', '2025-09-05T18:44:06.033Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-470', 'conv-156', 'Newsletter: Neue Features',
      'Preview 470', '<p>Content 470</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-01T06:52:51.372Z', '2025-06-01T06:52:51.372Z',
      2, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-471', 'conv-157', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 471', '<p>Content 471</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-06-10T20:31:28.066Z', '2025-06-10T20:31:28.066Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-472', 'conv-157', 'Projektupdate: Migration abgeschlossen',
      'Preview 472', '<p>Content 472</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-25T12:57:52.478Z', '2025-08-25T12:57:52.478Z',
      4, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-473', 'conv-157', 'Meeting-Einladung: Business Development',
      'Preview 473', '<p>Content 473</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-03T06:51:30.705Z', '2025-05-03T06:51:30.705Z',
      5, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-474', 'conv-158', 'Wichtig: Vertragsverlängerung',
      'Preview 474', '<p>Content 474</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-22T14:28:06.662Z', '2025-08-22T14:28:06.662Z',
      6, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-475', 'conv-158', 'Newsletter: Neue Features',
      'Preview 475', '<p>Content 475</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-24T12:50:29.382Z', '2025-04-24T12:50:29.382Z',
      1, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-476', 'conv-158', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 476', '<p>Content 476</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-05-30T06:11:24.791Z', '2025-05-30T06:11:24.791Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-477', 'conv-159', 'Projektupdate: Migration abgeschlossen',
      'Preview 477', '<p>Content 477</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-08T07:49:00.351Z', '2025-04-08T07:49:00.351Z',
      3, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-478', 'conv-159', 'Meeting-Einladung: Business Development',
      'Preview 478', '<p>Content 478</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-28T00:26:05.319Z', '2025-04-28T00:26:05.319Z',
      4, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-479', 'conv-159', 'Wichtig: Vertragsverlängerung',
      'Preview 479', '<p>Content 479</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-09T03:41:10.865Z', '2025-05-09T03:41:10.865Z',
      5, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-480', 'conv-160', 'Newsletter: Neue Features',
      'Preview 480', '<p>Content 480</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-19T18:09:16.889Z', '2025-06-19T18:09:16.889Z',
      6, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-481', 'conv-160', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 481', '<p>Content 481</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-25T06:28:51.822Z', '2025-05-25T06:28:51.822Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-482', 'conv-160', 'Projektupdate: Migration abgeschlossen',
      'Preview 482', '<p>Content 482</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-07T07:34:08.364Z', '2025-06-07T07:34:08.364Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-483', 'conv-161', 'Meeting-Einladung: Business Development',
      'Preview 483', '<p>Content 483</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-04-28T03:24:45.683Z', '2025-04-28T03:24:45.683Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-484', 'conv-161', 'Wichtig: Vertragsverlängerung',
      'Preview 484', '<p>Content 484</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-07-02T22:01:55.614Z', '2025-07-02T22:01:55.614Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-485', 'conv-161', 'Newsletter: Neue Features',
      'Preview 485', '<p>Content 485</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-09-10T18:00:28.399Z', '2025-09-10T18:00:28.399Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-486', 'conv-162', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 486', '<p>Content 486</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-08-03T07:34:19.322Z', '2025-08-03T07:34:19.322Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-487', 'conv-162', 'Projektupdate: Migration abgeschlossen',
      'Preview 487', '<p>Content 487</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-11T20:06:32.603Z', '2025-07-11T20:06:32.603Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-488', 'conv-162', 'Meeting-Einladung: Business Development',
      'Preview 488', '<p>Content 488</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-29T02:45:16.733Z', '2025-04-29T02:45:16.733Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-489', 'conv-163', 'Wichtig: Vertragsverlängerung',
      'Preview 489', '<p>Content 489</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-31T20:30:56.873Z', '2025-07-31T20:30:56.873Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-490', 'conv-163', 'Newsletter: Neue Features',
      'Preview 490', '<p>Content 490</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-12T11:49:29.379Z', '2025-04-12T11:49:29.379Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-491', 'conv-163', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 491', '<p>Content 491</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-07-08T02:11:21.976Z', '2025-07-08T02:11:21.976Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-492', 'conv-164', 'Projektupdate: Migration abgeschlossen',
      'Preview 492', '<p>Content 492</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-01T16:27:46.258Z', '2025-06-01T16:27:46.258Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-493', 'conv-164', 'Meeting-Einladung: Business Development',
      'Preview 493', '<p>Content 493</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-04-04T19:06:23.632Z', '2025-04-04T19:06:23.632Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-494', 'conv-164', 'Wichtig: Vertragsverlängerung',
      'Preview 494', '<p>Content 494</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-08T07:57:14.987Z', '2025-07-08T07:57:14.987Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-495', 'conv-165', 'Newsletter: Neue Features',
      'Preview 495', '<p>Content 495</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-28T17:19:06.966Z', '2025-05-28T17:19:06.966Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-496', 'conv-165', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 496', '<p>Content 496</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-08-18T03:49:33.018Z', '2025-08-18T03:49:33.018Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-497', 'conv-165', 'Projektupdate: Migration abgeschlossen',
      'Preview 497', '<p>Content 497</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-12T09:42:16.400Z', '2025-08-12T09:42:16.400Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-498', 'conv-166', 'Meeting-Einladung: Business Development',
      'Preview 498', '<p>Content 498</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-08T14:42:35.004Z', '2025-08-08T14:42:35.004Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-499', 'conv-166', 'Wichtig: Vertragsverlängerung',
      'Preview 499', '<p>Content 499</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-18T05:16:37.881Z', '2025-05-18T05:16:37.881Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-500', 'conv-166', 'Newsletter: Neue Features',
      'Preview 500', '<p>Content 500</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-12T09:54:51.308Z', '2025-07-12T09:54:51.308Z',
      2, 5,
      NULL, 0
    );
