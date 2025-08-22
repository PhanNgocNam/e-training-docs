-- DROP SCHEMA dbo;

CREATE SCHEMA dbo;
-- CP_E_Training.dbo.tbl_permissions definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_permissions;

CREATE TABLE CP_E_Training.dbo.tbl_permissions (
	id int IDENTITY(1,1) NOT NULL,
	name nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	resource nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	[action] nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	description nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_perm__3213E83F29AF03EC PRIMARY KEY (id),
	CONSTRAINT UQ__tbl_perm__72E12F1B6C68808B UNIQUE (name)
);
 CREATE NONCLUSTERED INDEX IX_tbl_permissions_resource_action ON CP_E_Training.dbo.tbl_permissions (  resource ASC  , action ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- CP_E_Training.dbo.tbl_roles definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_roles;

CREATE TABLE CP_E_Training.dbo.tbl_roles (
	id int IDENTITY(1,1) NOT NULL,
	name nvarchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	display_name nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	description nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	is_active bit DEFAULT 1 NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_role__3213E83FA3AF6F94 PRIMARY KEY (id),
	CONSTRAINT UQ__tbl_role__72E12F1B0CC0F98D UNIQUE (name)
);


-- CP_E_Training.dbo.tbl_topics definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_topics;

CREATE TABLE CP_E_Training.dbo.tbl_topics (
	id int IDENTITY(1,1) NOT NULL,
	name nvarchar(100) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	description nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	icon nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	is_active bit DEFAULT 1 NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_topi__3213E83F7369C419 PRIMARY KEY (id)
);
 CREATE NONCLUSTERED INDEX IX_tbl_topics_active ON CP_E_Training.dbo.tbl_topics (  is_active ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- CP_E_Training.dbo.tbl_courses definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_courses;

CREATE TABLE CP_E_Training.dbo.tbl_courses (
	id bigint IDENTITY(1,1) NOT NULL,
	title nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	description nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	topic_id int NOT NULL,
	content nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	thumbnail nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	duration_minutes int DEFAULT 0 NULL,
	difficulty_level nvarchar(20) COLLATE SQL_Latin1_General_CP1_CI_AS DEFAULT 'beginner' NULL,
	is_active bit DEFAULT 1 NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_cour__3213E83F5CE4A96D PRIMARY KEY (id),
	CONSTRAINT FK_courses_topic FOREIGN KEY (topic_id) REFERENCES CP_E_Training.dbo.tbl_topics(id)
);
 CREATE NONCLUSTERED INDEX IX_tbl_courses_active ON CP_E_Training.dbo.tbl_courses (  is_active ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_courses_difficulty ON CP_E_Training.dbo.tbl_courses (  difficulty_level ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_courses_topic ON CP_E_Training.dbo.tbl_courses (  topic_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
ALTER TABLE CP_E_Training.dbo.tbl_courses WITH NOCHECK ADD CONSTRAINT CK__tbl_cours__diffi__5CD6CB2B CHECK (([difficulty_level]='advanced' OR [difficulty_level]='intermediate' OR [difficulty_level]='beginner'));


-- CP_E_Training.dbo.tbl_role_permissions definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_role_permissions;

CREATE TABLE CP_E_Training.dbo.tbl_role_permissions (
	role_id int NOT NULL,
	permission_id int NOT NULL,
	granted_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK_role_permissions PRIMARY KEY (role_id,permission_id),
	CONSTRAINT FK_role_permissions_permission FOREIGN KEY (permission_id) REFERENCES CP_E_Training.dbo.tbl_permissions(id) ON DELETE CASCADE,
	CONSTRAINT FK_role_permissions_role FOREIGN KEY (role_id) REFERENCES CP_E_Training.dbo.tbl_roles(id) ON DELETE CASCADE
);


-- CP_E_Training.dbo.tbl_users definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_users;

CREATE TABLE CP_E_Training.dbo.tbl_users (
	id bigint IDENTITY(1,1) NOT NULL,
	email nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	password_hash nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	role_id int NOT NULL,
	first_login bit DEFAULT 1 NULL,
	survey_completed bit DEFAULT 0 NULL,
	is_active bit DEFAULT 1 NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	username varchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	account_type varchar(50) COLLATE SQL_Latin1_General_CP1_CI_AS DEFAULT 'customer' NULL,
	refresh_token varchar(512) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	CONSTRAINT PK__tbl_user__3213E83F5F840E8D PRIMARY KEY (id),
	CONSTRAINT UQ__tbl_user__AB6E61649D9B2A49 UNIQUE (email),
	CONSTRAINT FK_users_role FOREIGN KEY (role_id) REFERENCES CP_E_Training.dbo.tbl_roles(id)
);
 CREATE NONCLUSTERED INDEX IX_tbl_users_email ON CP_E_Training.dbo.tbl_users (  email ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_users_role ON CP_E_Training.dbo.tbl_users (  role_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
ALTER TABLE CP_E_Training.dbo.tbl_users WITH NOCHECK ADD CONSTRAINT CK__tbl_users__accou__236943A5 CHECK (([account_type]='customer' OR [account_type]='domain'));


-- CP_E_Training.dbo.tbl_course_access definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_course_access;

CREATE TABLE CP_E_Training.dbo.tbl_course_access (
	id bigint IDENTITY(1,1) NOT NULL,
	course_id bigint NOT NULL,
	user_id bigint NULL,
	role_id int NULL,
	access_type nvarchar(10) COLLATE SQL_Latin1_General_CP1_CI_AS DEFAULT 'granted' NULL,
	granted_by bigint NULL,
	granted_at datetime2 DEFAULT getdate() NULL,
	expires_at datetime2 NULL,
	CONSTRAINT PK__tbl_cour__3213E83FB1356914 PRIMARY KEY (id),
	CONSTRAINT UK_course_access_course_user UNIQUE (course_id,user_id),
	CONSTRAINT FK_course_access_course FOREIGN KEY (course_id) REFERENCES CP_E_Training.dbo.tbl_courses(id) ON DELETE CASCADE,
	CONSTRAINT FK_course_access_granted_by FOREIGN KEY (granted_by) REFERENCES CP_E_Training.dbo.tbl_users(id),
	CONSTRAINT FK_course_access_role FOREIGN KEY (role_id) REFERENCES CP_E_Training.dbo.tbl_roles(id) ON DELETE CASCADE,
	CONSTRAINT FK_course_access_user FOREIGN KEY (user_id) REFERENCES CP_E_Training.dbo.tbl_users(id) ON DELETE CASCADE
);
 CREATE NONCLUSTERED INDEX IX_tbl_course_access_course_role ON CP_E_Training.dbo.tbl_course_access (  course_id ASC  , role_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_course_access_course_user ON CP_E_Training.dbo.tbl_course_access (  course_id ASC  , user_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_course_access_expires ON CP_E_Training.dbo.tbl_course_access (  expires_at ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
ALTER TABLE CP_E_Training.dbo.tbl_course_access WITH NOCHECK ADD CONSTRAINT CK__tbl_cours__acces__6EF57B66 CHECK (([access_type]='denied' OR [access_type]='granted'));
ALTER TABLE CP_E_Training.dbo.tbl_course_access WITH NOCHECK ADD CONSTRAINT CHK_course_access_user_or_role CHECK (([user_id] IS NOT NULL AND [role_id] IS NULL OR [user_id] IS NULL AND [role_id] IS NOT NULL));


-- CP_E_Training.dbo.tbl_course_feedback definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_course_feedback;

CREATE TABLE CP_E_Training.dbo.tbl_course_feedback (
	id bigint IDENTITY(1,1) NOT NULL,
	user_id bigint NOT NULL,
	course_id bigint NOT NULL,
	rating tinyint NOT NULL,
	comment nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	is_anonymous bit DEFAULT 0 NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_cour__3213E83F1AE3E551 PRIMARY KEY (id),
	CONSTRAINT UK_course_feedback_user_course UNIQUE (user_id,course_id),
	CONSTRAINT FK_course_feedback_course FOREIGN KEY (course_id) REFERENCES CP_E_Training.dbo.tbl_courses(id) ON DELETE CASCADE,
	CONSTRAINT FK_course_feedback_user FOREIGN KEY (user_id) REFERENCES CP_E_Training.dbo.tbl_users(id) ON DELETE CASCADE
);
 CREATE NONCLUSTERED INDEX IX_tbl_course_feedback_course_rating ON CP_E_Training.dbo.tbl_course_feedback (  course_id ASC  , rating ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_course_feedback_created ON CP_E_Training.dbo.tbl_course_feedback (  created_at ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
ALTER TABLE CP_E_Training.dbo.tbl_course_feedback WITH NOCHECK ADD CONSTRAINT CHK_rating CHECK (([rating]>=(1) AND [rating]<=(5)));


-- CP_E_Training.dbo.tbl_course_sections definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_course_sections;

CREATE TABLE CP_E_Training.dbo.tbl_course_sections (
	id bigint IDENTITY(1,1) NOT NULL,
	course_id bigint NOT NULL,
	title nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	content nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	video_url nvarchar(500) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	order_index int DEFAULT 0 NOT NULL,
	duration_minutes int DEFAULT 0 NULL,
	is_active bit DEFAULT 1 NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_cour__3213E83F79BA7030 PRIMARY KEY (id),
	CONSTRAINT FK_course_sections_course FOREIGN KEY (course_id) REFERENCES CP_E_Training.dbo.tbl_courses(id) ON DELETE CASCADE
);
 CREATE NONCLUSTERED INDEX IX_tbl_course_sections_active ON CP_E_Training.dbo.tbl_course_sections (  is_active ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_course_sections_course_order ON CP_E_Training.dbo.tbl_course_sections (  course_id ASC  , order_index ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;


-- CP_E_Training.dbo.tbl_support_requests definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_support_requests;

CREATE TABLE CP_E_Training.dbo.tbl_support_requests (
	id bigint IDENTITY(1,1) NOT NULL,
	user_id bigint NOT NULL,
	course_id bigint NULL,
	subject nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	description nvarchar(MAX) COLLATE SQL_Latin1_General_CP1_CI_AS NOT NULL,
	status nvarchar(20) COLLATE SQL_Latin1_General_CP1_CI_AS DEFAULT 'open' NULL,
	priority nvarchar(10) COLLATE SQL_Latin1_General_CP1_CI_AS DEFAULT 'medium' NULL,
	support_email nvarchar(255) COLLATE SQL_Latin1_General_CP1_CI_AS NULL,
	assigned_to bigint NULL,
	created_at datetime2 DEFAULT getdate() NULL,
	updated_at datetime2 DEFAULT getdate() NULL,
	resolved_at datetime2 NULL,
	CONSTRAINT PK__tbl_supp__3213E83F2A5FDB91 PRIMARY KEY (id),
	CONSTRAINT FK_support_requests_assigned FOREIGN KEY (assigned_to) REFERENCES CP_E_Training.dbo.tbl_users(id),
	CONSTRAINT FK_support_requests_course FOREIGN KEY (course_id) REFERENCES CP_E_Training.dbo.tbl_courses(id),
	CONSTRAINT FK_support_requests_user FOREIGN KEY (user_id) REFERENCES CP_E_Training.dbo.tbl_users(id) ON DELETE CASCADE
);
 CREATE NONCLUSTERED INDEX IX_tbl_support_requests_assigned ON CP_E_Training.dbo.tbl_support_requests (  assigned_to ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_support_requests_created ON CP_E_Training.dbo.tbl_support_requests (  created_at ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_support_requests_priority ON CP_E_Training.dbo.tbl_support_requests (  priority ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_support_requests_status ON CP_E_Training.dbo.tbl_support_requests (  status ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_support_requests_status_priority ON CP_E_Training.dbo.tbl_support_requests (  status ASC  , priority ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_support_requests_user ON CP_E_Training.dbo.tbl_support_requests (  user_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
ALTER TABLE CP_E_Training.dbo.tbl_support_requests WITH NOCHECK ADD CONSTRAINT CK__tbl_suppo__statu__14270015 CHECK (([status]='closed' OR [status]='resolved' OR [status]='in_progress' OR [status]='open'));
ALTER TABLE CP_E_Training.dbo.tbl_support_requests WITH NOCHECK ADD CONSTRAINT CK__tbl_suppo__prior__160F4887 CHECK (([priority]='urgent' OR [priority]='high' OR [priority]='medium' OR [priority]='low'));


-- CP_E_Training.dbo.tbl_user_course_progress definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_user_course_progress;

CREATE TABLE CP_E_Training.dbo.tbl_user_course_progress (
	id bigint IDENTITY(1,1) NOT NULL,
	user_id bigint NOT NULL,
	course_id bigint NOT NULL,
	current_section_id bigint NULL,
	completion_percentage decimal(5,2) DEFAULT 0.00 NULL,
	time_spent_minutes int DEFAULT 0 NULL,
	last_accessed_at datetime2 DEFAULT getdate() NULL,
	started_at datetime2 DEFAULT getdate() NULL,
	completed_at datetime2 NULL,
	is_completed bit DEFAULT 0 NULL,
	CONSTRAINT PK__tbl_user__3213E83F3396B147 PRIMARY KEY (id),
	CONSTRAINT UK_user_course_progress_user_course UNIQUE (user_id,course_id),
	CONSTRAINT FK_user_course_progress_course FOREIGN KEY (course_id) REFERENCES CP_E_Training.dbo.tbl_courses(id) ON DELETE CASCADE,
	CONSTRAINT FK_user_course_progress_section FOREIGN KEY (current_section_id) REFERENCES CP_E_Training.dbo.tbl_course_sections(id),
	CONSTRAINT FK_user_course_progress_user FOREIGN KEY (user_id) REFERENCES CP_E_Training.dbo.tbl_users(id) ON DELETE CASCADE
);
 CREATE NONCLUSTERED INDEX IX_tbl_user_course_progress_completed ON CP_E_Training.dbo.tbl_user_course_progress (  is_completed ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_user_course_progress_completion ON CP_E_Training.dbo.tbl_user_course_progress (  completion_percentage ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_user_course_progress_course ON CP_E_Training.dbo.tbl_user_course_progress (  course_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_user_course_progress_last_accessed ON CP_E_Training.dbo.tbl_user_course_progress (  last_accessed_at ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
 CREATE NONCLUSTERED INDEX IX_tbl_user_course_progress_user ON CP_E_Training.dbo.tbl_user_course_progress (  user_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;
ALTER TABLE CP_E_Training.dbo.tbl_user_course_progress WITH NOCHECK ADD CONSTRAINT CHK_completion_percentage CHECK (([completion_percentage]>=(0.00) AND [completion_percentage]<=(100.00)));


-- CP_E_Training.dbo.tbl_user_interests definition

-- Drop table

-- DROP TABLE CP_E_Training.dbo.tbl_user_interests;

CREATE TABLE CP_E_Training.dbo.tbl_user_interests (
	id bigint IDENTITY(1,1) NOT NULL,
	user_id bigint NOT NULL,
	topic_id int NOT NULL,
	selected_at datetime2 DEFAULT getdate() NULL,
	CONSTRAINT PK__tbl_user__3213E83F1D90952E PRIMARY KEY (id),
	CONSTRAINT UK_user_interests_user_topic UNIQUE (user_id,topic_id),
	CONSTRAINT FK_user_interests_topic FOREIGN KEY (topic_id) REFERENCES CP_E_Training.dbo.tbl_topics(id) ON DELETE CASCADE,
	CONSTRAINT FK_user_interests_user FOREIGN KEY (user_id) REFERENCES CP_E_Training.dbo.tbl_users(id) ON DELETE CASCADE
);
 CREATE NONCLUSTERED INDEX IX_tbl_user_interests_user ON CP_E_Training.dbo.tbl_user_interests (  user_id ASC  )  
	 WITH (  PAD_INDEX = OFF ,FILLFACTOR = 100  ,SORT_IN_TEMPDB = OFF , IGNORE_DUP_KEY = OFF , STATISTICS_NORECOMPUTE = OFF , ONLINE = OFF , ALLOW_ROW_LOCKS = ON , ALLOW_PAGE_LOCKS = ON  )
	 ON [PRIMARY ] ;