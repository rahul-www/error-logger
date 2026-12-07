CREATE TABLE IF NOT EXISTS project (

    project_id TEXT PRIMARY KEY, -- PRIMARY KEY ID FOR THE PROJECT(USES UUID)
    project_name  TEXT NOT NULL,
    project_path TEXT NOT NULL, 
    created_at TEXT NOT NULL,    
    updated_at TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS app_file (

    files_id TEXT PRIMARY KEY, -- PRIMARY ID FOR THE FILE CREATED IN THE APP
    project_id TEXT NOT NULL, -- PARENT ID 
    files_name TEXT NOT NULL,
    created_at TEXT NOT NULL CURRENT_TIMESTAMP,

    FOREIGN KEY (project_id) REFERENCES project(project_id),

    UNIQUE (project_id, files_name), --PREVENTS FROM CREATING TWO FILES WITH THE SAME NAME IN A PROJECT

    UNIQUE (project_id,files_id) -- ENFORCES CORRECT PROJECT/FILE RELATIONSHIP
);

CREATE TABLE IF NOT EXISTS error (

    errors_id TEXT PRIMARY KEY,
    project_id TEXT NOT NULL,
    files_id TEXT NOT NULL,

    errors_message TEXT NOT NULL,
    traceback_message TEXT,
    error_type TEXT NOT NULL,
    command TEXT, -- Records the command responsible for the error
    exit_code INTEGER, 
    status TEXT NOT NULL DEFAULT 'open', -- Status of the error open, investigating, resolved
    detection_time TEXT,
    resolution_time TEXT, 

    FOREIGN KEY (project_id, files_id) REFERENCES app_file(project_id,files_id), -- Foreign key to make sure error is captured in the correct file in the respective project

    CHECK (status IN ('open','investigating','resolved')) -- Checks the status of the Error life cycle

);