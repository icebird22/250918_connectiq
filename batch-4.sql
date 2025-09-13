INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-201', 'conv-67', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 201', '<p>Content 201</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-08-07T05:40:46.428Z', '2025-08-07T05:40:46.428Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-202', 'conv-67', 'Projektupdate: Migration abgeschlossen',
      'Preview 202', '<p>Content 202</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-10T12:22:51.476Z', '2025-06-10T12:22:51.476Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-203', 'conv-67', 'Meeting-Einladung: Business Development',
      'Preview 203', '<p>Content 203</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-12T12:59:37.416Z', '2025-05-12T12:59:37.416Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-204', 'conv-68', 'Wichtig: Vertragsverlängerung',
      'Preview 204', '<p>Content 204</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-19T07:06:36.938Z', '2025-05-19T07:06:36.938Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-205', 'conv-68', 'Newsletter: Neue Features',
      'Preview 205', '<p>Content 205</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-18T00:28:55.137Z', '2025-06-18T00:28:55.137Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-206', 'conv-68', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 206', '<p>Content 206</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-05-17T04:41:13.310Z', '2025-05-17T04:41:13.310Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-207', 'conv-69', 'Projektupdate: Migration abgeschlossen',
      'Preview 207', '<p>Content 207</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-04T05:54:36.779Z', '2025-05-04T05:54:36.779Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-208', 'conv-69', 'Meeting-Einladung: Business Development',
      'Preview 208', '<p>Content 208</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-13T08:42:47.836Z', '2025-06-13T08:42:47.836Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-209', 'conv-69', 'Wichtig: Vertragsverlängerung',
      'Preview 209', '<p>Content 209</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-14T16:39:32.017Z', '2025-05-14T16:39:32.017Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-210', 'conv-70', 'Newsletter: Neue Features',
      'Preview 210', '<p>Content 210</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-05-20T06:58:37.647Z', '2025-05-20T06:58:37.647Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-211', 'conv-70', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 211', '<p>Content 211</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-08-18T01:15:17.942Z', '2025-08-18T01:15:17.942Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-212', 'conv-70', 'Projektupdate: Migration abgeschlossen',
      'Preview 212', '<p>Content 212</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-13T11:58:55.354Z', '2025-08-13T11:58:55.354Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-213', 'conv-71', 'Meeting-Einladung: Business Development',
      'Preview 213', '<p>Content 213</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-24T14:34:21.430Z', '2025-03-24T14:34:21.430Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-214', 'conv-71', 'Wichtig: Vertragsverlängerung',
      'Preview 214', '<p>Content 214</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-25T22:56:26.773Z', '2025-04-25T22:56:26.773Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-215', 'conv-71', 'Newsletter: Neue Features',
      'Preview 215', '<p>Content 215</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-18T13:20:36.429Z', '2025-06-18T13:20:36.429Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-216', 'conv-72', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 216', '<p>Content 216</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      0, 1,
      '2025-05-16T15:13:04.644Z', '2025-05-16T15:13:04.644Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-217', 'conv-72', 'Projektupdate: Migration abgeschlossen',
      'Preview 217', '<p>Content 217</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-04T07:48:56.553Z', '2025-07-04T07:48:56.553Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-218', 'conv-72', 'Meeting-Einladung: Business Development',
      'Preview 218', '<p>Content 218</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-05-23T04:49:29.791Z', '2025-05-23T04:49:29.791Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-219', 'conv-73', 'Wichtig: Vertragsverlängerung',
      'Preview 219', '<p>Content 219</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-08-20T16:45:23.332Z', '2025-08-20T16:45:23.332Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-220', 'conv-73', 'Newsletter: Neue Features',
      'Preview 220', '<p>Content 220</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-27T16:38:43.376Z', '2025-06-27T16:38:43.376Z',
      2, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-221', 'conv-73', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 221', '<p>Content 221</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-03-25T01:40:21.123Z', '2025-03-25T01:40:21.123Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-222', 'conv-74', 'Projektupdate: Migration abgeschlossen',
      'Preview 222', '<p>Content 222</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-08-14T01:30:44.029Z', '2025-08-14T01:30:44.029Z',
      4, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-223', 'conv-74', 'Meeting-Einladung: Business Development',
      'Preview 223', '<p>Content 223</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-28T10:00:53.642Z', '2025-08-28T10:00:53.642Z',
      5, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-224', 'conv-74', 'Wichtig: Vertragsverlängerung',
      'Preview 224', '<p>Content 224</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-03-28T09:09:19.461Z', '2025-03-28T09:09:19.461Z',
      6, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-225', 'conv-75', 'Newsletter: Neue Features',
      'Preview 225', '<p>Content 225</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-29T13:56:10.672Z', '2025-05-29T13:56:10.672Z',
      1, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-226', 'conv-75', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 226', '<p>Content 226</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-10T04:44:29.547Z', '2025-05-10T04:44:29.547Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-227', 'conv-75', 'Projektupdate: Migration abgeschlossen',
      'Preview 227', '<p>Content 227</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-08-04T10:59:38.097Z', '2025-08-04T10:59:38.097Z',
      3, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-228', 'conv-76', 'Meeting-Einladung: Business Development',
      'Preview 228', '<p>Content 228</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-04T03:02:49.398Z', '2025-08-04T03:02:49.398Z',
      4, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-229', 'conv-76', 'Wichtig: Vertragsverlängerung',
      'Preview 229', '<p>Content 229</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-25T09:00:25.968Z', '2025-06-25T09:00:25.968Z',
      5, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-230', 'conv-76', 'Newsletter: Neue Features',
      'Preview 230', '<p>Content 230</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-20T02:52:48.963Z', '2025-04-20T02:52:48.963Z',
      6, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-231', 'conv-77', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 231', '<p>Content 231</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-13T10:24:09.731Z', '2025-05-13T10:24:09.731Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-232', 'conv-77', 'Projektupdate: Migration abgeschlossen',
      'Preview 232', '<p>Content 232</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-22T05:44:26.924Z', '2025-06-22T05:44:26.924Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-233', 'conv-77', 'Meeting-Einladung: Business Development',
      'Preview 233', '<p>Content 233</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-19T13:59:51.976Z', '2025-05-19T13:59:51.976Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-234', 'conv-78', 'Wichtig: Vertragsverlängerung',
      'Preview 234', '<p>Content 234</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-10T08:39:59.108Z', '2025-04-10T08:39:59.108Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-235', 'conv-78', 'Newsletter: Neue Features',
      'Preview 235', '<p>Content 235</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-06-16T23:08:22.548Z', '2025-06-16T23:08:22.548Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-236', 'conv-78', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 236', '<p>Content 236</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-07-17T03:04:07.240Z', '2025-07-17T03:04:07.240Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-237', 'conv-79', 'Projektupdate: Migration abgeschlossen',
      'Preview 237', '<p>Content 237</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-20T09:41:05.354Z', '2025-03-20T09:41:05.354Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-238', 'conv-79', 'Meeting-Einladung: Business Development',
      'Preview 238', '<p>Content 238</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-05T12:27:00.820Z', '2025-05-05T12:27:00.820Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-239', 'conv-79', 'Wichtig: Vertragsverlängerung',
      'Preview 239', '<p>Content 239</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-28T11:32:16.638Z', '2025-06-28T11:32:16.638Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-240', 'conv-80', 'Newsletter: Neue Features',
      'Preview 240', '<p>Content 240</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-08T14:21:26.680Z', '2025-07-08T14:21:26.680Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-241', 'conv-80', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 241', '<p>Content 241</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-14T21:19:13.750Z', '2025-05-14T21:19:13.750Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-242', 'conv-80', 'Projektupdate: Migration abgeschlossen',
      'Preview 242', '<p>Content 242</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-06-20T21:11:50.294Z', '2025-06-20T21:11:50.294Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-243', 'conv-81', 'Meeting-Einladung: Business Development',
      'Preview 243', '<p>Content 243</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-25T11:50:33.607Z', '2025-06-25T11:50:33.607Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-244', 'conv-81', 'Wichtig: Vertragsverlängerung',
      'Preview 244', '<p>Content 244</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-09-03T03:36:36.964Z', '2025-09-03T03:36:36.964Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-245', 'conv-81', 'Newsletter: Neue Features',
      'Preview 245', '<p>Content 245</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-01T22:55:50.556Z', '2025-09-01T22:55:50.556Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-246', 'conv-82', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 246', '<p>Content 246</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-08-22T22:31:33.500Z', '2025-08-22T22:31:33.500Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-247', 'conv-82', 'Projektupdate: Migration abgeschlossen',
      'Preview 247', '<p>Content 247</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-29T17:23:40.357Z', '2025-05-29T17:23:40.357Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-248', 'conv-82', 'Meeting-Einladung: Business Development',
      'Preview 248', '<p>Content 248</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-13T09:03:23.497Z', '2025-05-13T09:03:23.497Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-249', 'conv-83', 'Wichtig: Vertragsverlängerung',
      'Preview 249', '<p>Content 249</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-03-17T21:27:57.468Z', '2025-03-17T21:27:57.468Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-250', 'conv-83', 'Newsletter: Neue Features',
      'Preview 250', '<p>Content 250</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-09T20:06:57.888Z', '2025-08-09T20:06:57.888Z',
      2, 5,
      NULL, 0
    );
