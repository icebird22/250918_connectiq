INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-51', 'conv-17', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 51', '<p>Content 51</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-04-24T05:12:46.560Z', '2025-04-24T05:12:46.560Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-52', 'conv-17', 'Projektupdate: Migration abgeschlossen',
      'Preview 52', '<p>Content 52</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-07T04:51:36.377Z', '2025-06-07T04:51:36.377Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-53', 'conv-17', 'Meeting-Einladung: Business Development',
      'Preview 53', '<p>Content 53</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-12T02:53:56.570Z', '2025-09-12T02:53:56.570Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-54', 'conv-18', 'Wichtig: Vertragsverlängerung',
      'Preview 54', '<p>Content 54</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-08-30T13:39:05.224Z', '2025-08-30T13:39:05.224Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-55', 'conv-18', 'Newsletter: Neue Features',
      'Preview 55', '<p>Content 55</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-04T03:56:48.135Z', '2025-08-04T03:56:48.135Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-56', 'conv-18', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 56', '<p>Content 56</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-07-25T11:33:59.612Z', '2025-07-25T11:33:59.612Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-57', 'conv-19', 'Projektupdate: Migration abgeschlossen',
      'Preview 57', '<p>Content 57</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-29T14:45:20.601Z', '2025-03-29T14:45:20.601Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-58', 'conv-19', 'Meeting-Einladung: Business Development',
      'Preview 58', '<p>Content 58</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-29T10:16:04.902Z', '2025-05-29T10:16:04.902Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-59', 'conv-19', 'Wichtig: Vertragsverlängerung',
      'Preview 59', '<p>Content 59</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-19T17:44:18.042Z', '2025-08-19T17:44:18.042Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-60', 'conv-20', 'Newsletter: Neue Features',
      'Preview 60', '<p>Content 60</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-03-18T15:13:45.886Z', '2025-03-18T15:13:45.886Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-61', 'conv-20', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 61', '<p>Content 61</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-09-09T12:20:27.480Z', '2025-09-09T12:20:27.480Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-62', 'conv-20', 'Projektupdate: Migration abgeschlossen',
      'Preview 62', '<p>Content 62</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-10T08:00:13.941Z', '2025-06-10T08:00:13.941Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-63', 'conv-21', 'Meeting-Einladung: Business Development',
      'Preview 63', '<p>Content 63</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-17T06:14:29.071Z', '2025-06-17T06:14:29.071Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-64', 'conv-21', 'Wichtig: Vertragsverlängerung',
      'Preview 64', '<p>Content 64</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-30T17:26:19.500Z', '2025-07-30T17:26:19.500Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-65', 'conv-21', 'Newsletter: Neue Features',
      'Preview 65', '<p>Content 65</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-08T11:21:38.122Z', '2025-06-08T11:21:38.122Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-66', 'conv-22', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 66', '<p>Content 66</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-03-22T01:14:35.499Z', '2025-03-22T01:14:35.499Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-67', 'conv-22', 'Projektupdate: Migration abgeschlossen',
      'Preview 67', '<p>Content 67</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-08-16T06:52:16.792Z', '2025-08-16T06:52:16.792Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-68', 'conv-22', 'Meeting-Einladung: Business Development',
      'Preview 68', '<p>Content 68</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-04T18:36:55.039Z', '2025-07-04T18:36:55.039Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-69', 'conv-23', 'Wichtig: Vertragsverlängerung',
      'Preview 69', '<p>Content 69</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-08-04T21:23:21.590Z', '2025-08-04T21:23:21.590Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-70', 'conv-23', 'Newsletter: Neue Features',
      'Preview 70', '<p>Content 70</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-05T17:26:06.665Z', '2025-08-05T17:26:06.665Z',
      2, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-71', 'conv-23', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 71', '<p>Content 71</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-06-26T01:16:22.114Z', '2025-06-26T01:16:22.114Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-72', 'conv-24', 'Projektupdate: Migration abgeschlossen',
      'Preview 72', '<p>Content 72</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-06T19:38:51.451Z', '2025-05-06T19:38:51.451Z',
      4, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-73', 'conv-24', 'Meeting-Einladung: Business Development',
      'Preview 73', '<p>Content 73</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-07T05:40:46.136Z', '2025-07-07T05:40:46.136Z',
      5, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-74', 'conv-24', 'Wichtig: Vertragsverlängerung',
      'Preview 74', '<p>Content 74</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-09-01T18:21:51.574Z', '2025-09-01T18:21:51.574Z',
      6, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-75', 'conv-25', 'Newsletter: Neue Features',
      'Preview 75', '<p>Content 75</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-03-29T20:49:13.873Z', '2025-03-29T20:49:13.873Z',
      1, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-76', 'conv-25', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 76', '<p>Content 76</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-08-17T22:13:47.584Z', '2025-08-17T22:13:47.584Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-77', 'conv-25', 'Projektupdate: Migration abgeschlossen',
      'Preview 77', '<p>Content 77</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-12T20:42:58.274Z', '2025-08-12T20:42:58.274Z',
      3, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-78', 'conv-26', 'Meeting-Einladung: Business Development',
      'Preview 78', '<p>Content 78</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-22T09:18:10.560Z', '2025-07-22T09:18:10.560Z',
      4, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-79', 'conv-26', 'Wichtig: Vertragsverlängerung',
      'Preview 79', '<p>Content 79</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-03T16:03:24.093Z', '2025-05-03T16:03:24.093Z',
      5, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-80', 'conv-26', 'Newsletter: Neue Features',
      'Preview 80', '<p>Content 80</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-08T21:57:47.457Z', '2025-09-08T21:57:47.457Z',
      6, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-81', 'conv-27', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 81', '<p>Content 81</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-02T09:06:21.459Z', '2025-05-02T09:06:21.459Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-82', 'conv-27', 'Projektupdate: Migration abgeschlossen',
      'Preview 82', '<p>Content 82</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-05T12:54:51.650Z', '2025-07-05T12:54:51.650Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-83', 'conv-27', 'Meeting-Einladung: Business Development',
      'Preview 83', '<p>Content 83</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-04-24T15:19:02.269Z', '2025-04-24T15:19:02.269Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-84', 'conv-28', 'Wichtig: Vertragsverlängerung',
      'Preview 84', '<p>Content 84</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-12T02:48:04.379Z', '2025-04-12T02:48:04.379Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-85', 'conv-28', 'Newsletter: Neue Features',
      'Preview 85', '<p>Content 85</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-03-22T05:11:26.509Z', '2025-03-22T05:11:26.509Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-86', 'conv-28', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 86', '<p>Content 86</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-06-16T05:10:41.293Z', '2025-06-16T05:10:41.293Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-87', 'conv-29', 'Projektupdate: Migration abgeschlossen',
      'Preview 87', '<p>Content 87</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-04T16:28:43.128Z', '2025-09-04T16:28:43.128Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-88', 'conv-29', 'Meeting-Einladung: Business Development',
      'Preview 88', '<p>Content 88</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-20T20:12:46.383Z', '2025-03-20T20:12:46.383Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-89', 'conv-29', 'Wichtig: Vertragsverlängerung',
      'Preview 89', '<p>Content 89</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-10T02:16:14.482Z', '2025-07-10T02:16:14.482Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-90', 'conv-30', 'Newsletter: Neue Features',
      'Preview 90', '<p>Content 90</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-08-03T09:38:42.648Z', '2025-08-03T09:38:42.648Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-91', 'conv-30', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 91', '<p>Content 91</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-07-06T09:30:09.508Z', '2025-07-06T09:30:09.508Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-92', 'conv-30', 'Projektupdate: Migration abgeschlossen',
      'Preview 92', '<p>Content 92</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-07-20T13:23:45.860Z', '2025-07-20T13:23:45.860Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-93', 'conv-31', 'Meeting-Einladung: Business Development',
      'Preview 93', '<p>Content 93</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-23T11:51:58.283Z', '2025-04-23T11:51:58.283Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-94', 'conv-31', 'Wichtig: Vertragsverlängerung',
      'Preview 94', '<p>Content 94</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-06-17T19:00:13.402Z', '2025-06-17T19:00:13.402Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-95', 'conv-31', 'Newsletter: Neue Features',
      'Preview 95', '<p>Content 95</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-01T18:08:54.532Z', '2025-08-01T18:08:54.532Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-96', 'conv-32', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 96', '<p>Content 96</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-04-11T17:17:28.631Z', '2025-04-11T17:17:28.631Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-97', 'conv-32', 'Projektupdate: Migration abgeschlossen',
      'Preview 97', '<p>Content 97</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-04T13:27:54.939Z', '2025-07-04T13:27:54.939Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-98', 'conv-32', 'Meeting-Einladung: Business Development',
      'Preview 98', '<p>Content 98</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-07-24T16:29:33.837Z', '2025-07-24T16:29:33.837Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-99', 'conv-33', 'Wichtig: Vertragsverlängerung',
      'Preview 99', '<p>Content 99</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-15T06:16:39.940Z', '2025-08-15T06:16:39.940Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-100', 'conv-33', 'Newsletter: Neue Features',
      'Preview 100', '<p>Content 100</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-06-29T06:54:18.164Z', '2025-06-29T06:54:18.164Z',
      2, 5,
      NULL, 0
    );
