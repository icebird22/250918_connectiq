INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-101', 'conv-33', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 101', '<p>Content 101</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-05-24T02:15:57.782Z', '2025-05-24T02:15:57.782Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-102', 'conv-34', 'Projektupdate: Migration abgeschlossen',
      'Preview 102', '<p>Content 102</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-16T02:15:16.664Z', '2025-06-16T02:15:16.664Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-103', 'conv-34', 'Meeting-Einladung: Business Development',
      'Preview 103', '<p>Content 103</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-19T17:17:00.437Z', '2025-05-19T17:17:00.437Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-104', 'conv-34', 'Wichtig: Vertragsverlängerung',
      'Preview 104', '<p>Content 104</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-16T11:11:04.342Z', '2025-05-16T11:11:04.342Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-105', 'conv-35', 'Newsletter: Neue Features',
      'Preview 105', '<p>Content 105</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-10T13:00:07.370Z', '2025-07-10T13:00:07.370Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-106', 'conv-35', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 106', '<p>Content 106</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      1, 1,
      '2025-04-29T12:52:53.512Z', '2025-04-29T12:52:53.512Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-107', 'conv-35', 'Projektupdate: Migration abgeschlossen',
      'Preview 107', '<p>Content 107</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-07T13:28:27.468Z', '2025-05-07T13:28:27.468Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-108', 'conv-36', 'Meeting-Einladung: Business Development',
      'Preview 108', '<p>Content 108</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-30T18:54:21.231Z', '2025-05-30T18:54:21.231Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-109', 'conv-36', 'Wichtig: Vertragsverlängerung',
      'Preview 109', '<p>Content 109</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-23T11:51:53.427Z', '2025-03-23T11:51:53.427Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-110', 'conv-36', 'Newsletter: Neue Features',
      'Preview 110', '<p>Content 110</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-18T22:23:12.299Z', '2025-08-18T22:23:12.299Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-111', 'conv-37', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 111', '<p>Content 111</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-08-14T12:35:39.509Z', '2025-08-14T12:35:39.509Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-112', 'conv-37', 'Projektupdate: Migration abgeschlossen',
      'Preview 112', '<p>Content 112</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-13T10:41:38.827Z', '2025-05-13T10:41:38.827Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-113', 'conv-37', 'Meeting-Einladung: Business Development',
      'Preview 113', '<p>Content 113</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-04-03T02:15:11.361Z', '2025-04-03T02:15:11.361Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-114', 'conv-38', 'Wichtig: Vertragsverlängerung',
      'Preview 114', '<p>Content 114</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-02T04:39:32.274Z', '2025-06-02T04:39:32.274Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-115', 'conv-38', 'Newsletter: Neue Features',
      'Preview 115', '<p>Content 115</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-09-05T00:06:33.148Z', '2025-09-05T00:06:33.148Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-116', 'conv-38', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 116', '<p>Content 116</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-05-04T05:18:23.043Z', '2025-05-04T05:18:23.043Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-117', 'conv-39', 'Projektupdate: Migration abgeschlossen',
      'Preview 117', '<p>Content 117</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-05T08:48:23.372Z', '2025-09-05T08:48:23.372Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-118', 'conv-39', 'Meeting-Einladung: Business Development',
      'Preview 118', '<p>Content 118</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-17T23:05:50.275Z', '2025-05-17T23:05:50.275Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-119', 'conv-39', 'Wichtig: Vertragsverlängerung',
      'Preview 119', '<p>Content 119</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-08-07T16:57:31.905Z', '2025-08-07T16:57:31.905Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-120', 'conv-40', 'Newsletter: Neue Features',
      'Preview 120', '<p>Content 120</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-29T00:11:53.668Z', '2025-04-29T00:11:53.668Z',
      2, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-121', 'conv-40', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 121', '<p>Content 121</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      0, 1,
      '2025-04-20T08:13:22.325Z', '2025-04-20T08:13:22.325Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-122', 'conv-40', 'Projektupdate: Migration abgeschlossen',
      'Preview 122', '<p>Content 122</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-26T00:15:51.890Z', '2025-06-26T00:15:51.890Z',
      4, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-123', 'conv-41', 'Meeting-Einladung: Business Development',
      'Preview 123', '<p>Content 123</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-09-05T02:24:11.084Z', '2025-09-05T02:24:11.084Z',
      5, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-124', 'conv-41', 'Wichtig: Vertragsverlängerung',
      'Preview 124', '<p>Content 124</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-07-10T15:01:48.959Z', '2025-07-10T15:01:48.959Z',
      6, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-125', 'conv-41', 'Newsletter: Neue Features',
      'Preview 125', '<p>Content 125</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-08-25T10:46:06.290Z', '2025-08-25T10:46:06.290Z',
      1, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-126', 'conv-42', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 126', '<p>Content 126</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-06-24T08:05:38.056Z', '2025-06-24T08:05:38.056Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-127', 'conv-42', 'Projektupdate: Migration abgeschlossen',
      'Preview 127', '<p>Content 127</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-06-25T02:52:30.721Z', '2025-06-25T02:52:30.721Z',
      3, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-128', 'conv-42', 'Meeting-Einladung: Business Development',
      'Preview 128', '<p>Content 128</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-22T05:50:29.588Z', '2025-05-22T05:50:29.588Z',
      4, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-129', 'conv-43', 'Wichtig: Vertragsverlängerung',
      'Preview 129', '<p>Content 129</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-01T22:08:02.875Z', '2025-04-01T22:08:02.875Z',
      5, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-130', 'conv-43', 'Newsletter: Neue Features',
      'Preview 130', '<p>Content 130</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-04-16T22:59:58.137Z', '2025-04-16T22:59:58.137Z',
      6, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-131', 'conv-43', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 131', '<p>Content 131</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-05-23T20:35:08.301Z', '2025-05-23T20:35:08.301Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-132', 'conv-44', 'Projektupdate: Migration abgeschlossen',
      'Preview 132', '<p>Content 132</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-17T19:59:33.979Z', '2025-05-17T19:59:33.979Z',
      2, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-133', 'conv-44', 'Meeting-Einladung: Business Development',
      'Preview 133', '<p>Content 133</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      0, 0,
      '2025-05-11T09:14:45.401Z', '2025-05-11T09:14:45.401Z',
      3, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-134', 'conv-44', 'Wichtig: Vertragsverlängerung',
      'Preview 134', '<p>Content 134</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-03-26T05:54:58.100Z', '2025-03-26T05:54:58.100Z',
      4, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-135', 'conv-45', 'Newsletter: Neue Features',
      'Preview 135', '<p>Content 135</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-08T14:12:05.991Z', '2025-05-08T14:12:05.991Z',
      5, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-136', 'conv-45', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 136', '<p>Content 136</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 1,
      0, 1,
      '2025-07-10T19:19:57.576Z', '2025-07-10T19:19:57.576Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-137', 'conv-45', 'Projektupdate: Migration abgeschlossen',
      'Preview 137', '<p>Content 137</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-09-06T04:54:56.774Z', '2025-09-06T04:54:56.774Z',
      1, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-138', 'conv-46', 'Meeting-Einladung: Business Development',
      'Preview 138', '<p>Content 138</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-04-26T23:25:05.260Z', '2025-04-26T23:25:05.260Z',
      2, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-139', 'conv-46', 'Wichtig: Vertragsverlängerung',
      'Preview 139', '<p>Content 139</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-05-25T15:23:22.156Z', '2025-05-25T15:23:22.156Z',
      3, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-140', 'conv-46', 'Newsletter: Neue Features',
      'Preview 140', '<p>Content 140</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-27T08:34:42.515Z', '2025-03-27T08:34:42.515Z',
      4, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-141', 'conv-47', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 141', '<p>Content 141</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      0, 1,
      '2025-07-01T09:17:13.669Z', '2025-07-01T09:17:13.669Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-142', 'conv-47', 'Projektupdate: Migration abgeschlossen',
      'Preview 142', '<p>Content 142</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      0, 0,
      '2025-05-27T19:46:20.578Z', '2025-05-27T19:46:20.578Z',
      6, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-143', 'conv-47', 'Meeting-Einladung: Business Development',
      'Preview 143', '<p>Content 143</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-16T10:37:43.589Z', '2025-05-16T10:37:43.589Z',
      1, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-144', 'conv-48', 'Wichtig: Vertragsverlängerung',
      'Preview 144', '<p>Content 144</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-06-26T19:14:12.840Z', '2025-06-26T19:14:12.840Z',
      2, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-145', 'conv-48', 'Newsletter: Neue Features',
      'Preview 145', '<p>Content 145</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-27T01:36:17.375Z', '2025-03-27T01:36:17.375Z',
      3, 5,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-146', 'conv-48', 'Neue Lead-Opportunity für Q1 2025',
      'Preview 146', '<p>Content 146</p>',
      'john.doe@customer.com', 'John Doe', '[{"emailAddress":{"address":"test@example.com"}}]',
      'high', 0,
      1, 1,
      '2025-08-12T10:34:47.976Z', '2025-08-12T10:34:47.976Z',
      2, 1,
      'Nicht bearbeitet', 1
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-147', 'conv-49', 'Projektupdate: Migration abgeschlossen',
      'Preview 147', '<p>Content 147</p>',
      'anna.schmidt@partner.de', 'Anna Schmidt', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-25T04:27:35.434Z', '2025-03-25T04:27:35.434Z',
      5, 2,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-148', 'conv-49', 'Meeting-Einladung: Business Development',
      'Preview 148', '<p>Content 148</p>',
      'max.mueller@internal.com', 'Max Müller', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-05-31T00:18:36.495Z', '2025-05-31T00:18:36.495Z',
      6, 3,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-149', 'conv-49', 'Wichtig: Vertragsverlängerung',
      'Preview 149', '<p>Content 149</p>',
      'sarah.jones@lead.com', 'Sarah Jones', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 0,
      1, 0,
      '2025-03-18T05:46:59.622Z', '2025-03-18T05:46:59.622Z',
      1, 4,
      NULL, 0
    );
INSERT OR IGNORE INTO emails (
      external_id, conversation_id, subject, body_preview, body_html,
      from_email, from_name, to_recipients, importance, has_attachments,
      is_read, is_flagged, received_date, sent_date,
      category_id, email_type_id, lead_status, response_required
    ) VALUES (
      'mock-150', 'conv-50', 'Newsletter: Neue Features',
      'Preview 150', '<p>Content 150</p>',
      'newsletter@service.com', 'Newsletter Service', '[{"emailAddress":{"address":"test@example.com"}}]',
      'normal', 1,
      1, 0,
      '2025-08-22T14:37:09.685Z', '2025-08-22T14:37:09.685Z',
      2, 5,
      NULL, 0
    );
